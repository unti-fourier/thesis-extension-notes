# When rational LP data force irrational knot values

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The results on rationality and minimality have not been verified in Lean. Priority is unconfirmed.*

Suppose a linear program with rational data admits a continuous correction that is affine on each cell of a fixed rational grid. Must some such correction have rational values at all knots? The answer is no. An example with three cells and two nonnegative decision variables forces irrational values at both interior knots. Both the number of cells and the number of variables are minimal. The obstruction comes from sharing each knot value between two adjacent segments.

## 1. The fixed grid and the question

Fix a rational matrix $A$ of arbitrary rank and a polyhedral norm $N$ given by the maximum of finitely many rational linear forms. On a compact interval, write

$$
P_t=\{p\ge0:Ap=b(t)\},\qquad
Q_t=\{p\in P_t:N(p-z(t))\le R(t)\}.
$$

Write $c(t)p$ for the objective and $\mathcal V(t)$ for its minimum on $P_t$. An allowed decision lies in

$$
D_t=\{p\in Q_t:c(t)p\le\mathcal V(t)+s(t)\}.
$$

Assume $R,s\ge0$, a finite attained minimum on $P_t$, and $D_t\ne\varnothing$ at every time, including the knots. The five functions $b,c,z,R,s$ have rational affine formulas on each open cell. Their actual values at the knots are rational and may differ from the incident limits.

Fix a finite grid of rational knots such that both the full problem on $P_t$ and the restricted problem on $Q_t$ admit affine minimizers on each open cell. This is the setting of §4 of *From one-sided limits to piecewise affine LP corrections*. We give the details needed here.

A correction is a continuous map $p(t)\in D_t$. We require it to be affine on each **entire closed cell** of the fixed grid. The knot values, also called anchors, are free to choose. Each interior knot has one decision vector shared by both adjacent cells. A rational correction in this note means one with rational anchors.

**Result.** A real correction on this grid need not admit a rational replacement on the same grid. The example below has three cells, two variables and a constant positive radius. With at most two cells in any dimension, or with a single decision variable on any finite grid, real feasibility implies rational feasibility.

The example uses jumps at knots. We do not decide whether irrational anchors can be forced when all five data functions are continuous. In the example, a single additional rational breakpoint suffices to restore rational feasibility.

## 2. A two-variable linear program

Take the grid $0,1,2,3$ on $[0,3]$. Let $p=(U,V)\ge0$, $A=(0,0)$ and $b(t)=0$. The full feasible set is the nonnegative quadrant. Define

$$
L(p)=U+2V,\qquad M(p)=2U+V,\qquad C(p)=2U+2V.
$$

The matrix with rows $L,M$ has determinant $-3$, so $N(p)=\max(\lvert L(p)\rvert,\lvert M(p)\rvert)$ is a norm. Set $R(t)=15$ everywhere. An allowed decision must satisfy

$$
p\ge0,\qquad N(p-z(t))\le15,\qquad c(t)p\le\mathcal V(t)+s(t).
$$

On $(i,i+1)$ use local time $u=t-i$.

| Open cell | Centre $z$ | Objective $c(t)p$ | Allowance $s$ |
| --- | --- | --- | --- |
| $(0,1)$ | $(0,0)$ | $2(1-u)V$ | $11-10u$ |
| $(1,2)$ | $(0,0)$ | $(1-u)M(p)+uL(p)$ | $9+6u$ |
| $(2,3)$ | $(0,0)$ | $2uU$ | $1+10u$ |

The actual data at the knots are as follows.

| Knot | Centre $z$ | Objective $c(t)p$ | Allowance $s$ |
| --- | --- | --- | --- |
| $0$ | $(0,12)$ | $C(p)$ | $9$ |
| $1$ | $(0,15)$ | $L(p)$ | $15$ |
| $2$ | $(15,0)$ | $M(p)$ | $15$ |
| $3$ | $(12,0)$ | $C(p)$ | $9$ |

All objective coefficients are nonnegative, so the origin attains $\mathcal V(t)=0$ throughout. On each open cell it also belongs to the ball and minimizes the restricted problem. Thus both problems have the zero vector as an affine minimizer on each open cell. The allowance has positive limits at both ends of every cell. In particular, the one-sided test for vanishing limiting slack never arises here.

**Actual knots.** At time zero, the ball gives $L(p)\ge9$ and the budget gives $C(p)=L(p)+U\le9$. These force $p_0=(0,9/2)$, which also satisfies the other ball inequality. By symmetry $p_3=(9/2,0)$. At time one the ball gives $L(p)\ge15$ and the budget gives $L(p)\le15$. At time two the same reasoning gives $M(p)=15$. Hence the interior anchors have the form

$$
p_1(x)=(3-2x,6+x),\qquad p_2(y)=(6+y,3-2y).
$$

The actual knot constraints alone give $x,y\in[-6,3/2]$. The other ball inequalities hold since $12-3x$ and $12-3y$ both lie in $[0,30]$. At each knot the restricted minimum equals the actual allowance, so all four actual budgets are feasible.

**One-sided limits.** In the nonnegative quadrant the ball from any open cell imposes $L,M\le15$, hence $x,y\ge-1$. The limiting budgets from the middle cell require $12-3x\le9$ and $12-3y\le15$. At each interior knot the objective from the adjacent outer cell tends to zero. The two outer endpoints satisfy $9\le11$. Thus the actual and one-sided tests together give exactly

$$
1\le x\le3/2,\qquad -1\le y\le3/2.
$$

This rectangle contains many rational pairs. On each cell both endpoint vectors belong to the same limiting geometric constraint set, so the segment between them satisfies the geometric constraints throughout.

## 3. The three chord budgets

For a cell with anchors $p,q$, use the limits $c_0,c_1,s_0,s_1$ from within that cell. Here $\mathcal V$ vanishes. Subtracting the cost of $(1-u)p+uq$ from the allowance gives the slack

$$
a(1-u)^2+2b u(1-u)+du^2,\qquad
a=s_0-c_0p,\quad 2b=s_0+s_1-c_0q-c_1p,\quad d=s_1-c_1q.
$$

Here $b$ denotes the mixed coefficient of the slack polynomial. Substitution of the LP data gives

| Cell | $a$ | $b$ | $d$ |
| --- | --- | --- | --- |
| Left | $2$ | $-x$ | $1$ |
| Middle | $3(x-1)$ | $-3$ | $3(y+1)$ |
| Right | $1$ | $-y$ | $2$ |

In particular, $M(p_2)=L(p_1)=15$ gives $2b=9+15-15-15=-6$ in the middle. The outer mixed terms use $2(6+x)$ and $2(6+y)$.

For $a,d\ge0$ the slack is nonnegative throughout the open cell exactly when $b\ge-\sqrt{ad}$. Indeed, it equals

$$
\bigl(\sqrt a(1-u)-\sqrt d\,u\bigr)^2+2(b+\sqrt{ad})u(1-u).
$$

If $a,d>0$, the square vanishes at an interior point. If either coefficient vanishes, a negative $b$ violates the inequality near the corresponding endpoint.

Put $\alpha=\sqrt2$. The three budgets now require

$$
x\le\alpha,\qquad (x-1)(y+1)\ge1,\qquad y\le\alpha .
$$

Both factors in the middle inequality are nonnegative. Their product is at most $(\alpha-1)(\alpha+1)=1$, with equality only for $x=y=\alpha$. This pair lies in the rectangle from §2 and satisfies all three chord budgets. The real correction is unique on the given grid, and both interior anchors are irrational. No irrational value was prescribed.

## 4. Sampling and adding a breakpoint

**Any finite set of rational times.** At the real solution the three slacks, in order, are

$$
[\alpha(1-u)-u]^2,\qquad
\frac{3}{\alpha-1}[(\alpha-1)(1-u)-u]^2,\qquad
[(1-u)-\alpha u]^2.
$$

Their unique zeros on the respective open cells occur at the local times

$$
u_L=2-\alpha,\qquad u_M=1-\alpha/2,\qquad u_R=\alpha-1 .
$$

All three are irrational. At any finite set of rational times in the open cells the slacks are therefore strictly positive. Taking rational $x,y$ sufficiently close to $\alpha$ preserves these finitely many inequalities as well as all actual knot and one-sided tests. The pair can depend on the sample. Requiring one pair to work at **all** rational times enforces the full budgets by density and continuity on each open cell.

**Three irrational sample times.** With the actual knots and side tests in place, it suffices in this example to test the three global times $u_L,1+u_M,2+u_R$. The outer slacks there are $2u_L(1-u_L)(\alpha-x)$ and $2u_R(1-u_R)(\alpha-y)$. The middle slack is

$$
3(1-u_M)^2(x-\alpha)+3u_M^2(y-\alpha).
$$

The first two bounds give $x,y\le\alpha$, and the last forces equality in both. This explains how a finite algebraic test can detect an obstruction that every finite rational sample misses.

**One additional rational breakpoint.** Set $x=y=1$ and insert the zero vector at $t=3/2$. The outer chords pass the test in §3. In the middle cell, use $(1-2u)p_1(1)$ up to $u=1/2$ and $(2u-1)p_2(1)$ thereafter. The cost of $p_1(1)=(1,7)$ is $9+6u$. The cost of $p_2(1)=(7,1)$ is $15-6u\le9+6u$ on the second half. The multipliers lie in $[0,1]$, and both segments stay in the ball and the nonnegative quadrant. The refined grid thus admits a rational correction.

## 5. Rationality with at most two cells

### 5.1. Separating the endpoint variables

Return to the general setting of §1. On each open cell an affine full optimizer paired with the affine objective gives a polynomial $\mathcal V$ of degree at most two. At three distinct rational interior times its values are finite optima of rational linear programs and hence rational. Interpolation gives rational coefficients. The actual full values at the knots are rational for the same LP reason. This argument requires no rationality assumption on the chosen optimizer branches.

At each knot $j$, let $K_j$ impose actual membership in $D_t$, the limiting geometric constraints from every incident cell and the limiting budget inequalities from those cells. These are rational polytopes, bounded by the actual balls. We can omit any separate first-order side test at this stage. Every valid correction satisfies the listed conditions. Conversely, the geometric constraints hold along a chord by affine interpolation, and we will impose the exact budget on the whole open cell. Thus any chords that pass the tests already give an allowed continuous path, including at the actual knots.

For adjacent anchors $p,q$, the slack has the quadratic form in §3. Its endpoint coefficients $a(p),d(q)$ are nonnegative rational affine functions on the respective polytopes. Its mixed coefficient splits as $f(p)+g(q)$ with $f,g$ rational affine. Indeed, the polynomial $\mathcal V+s$ has rational coefficients and the mixed cost term is $(c_0q+c_1p)/2$. Consequently the only remaining condition on the pair is

$$
f(p)+g(q)+\sqrt{a(p)d(q)}\ge0. \tag{1}
$$

Additional rational linear constraints imposed separately at each knot can be included in the $K_j$.

### 5.2. Eliminating an outer anchor

For two cells let $z$ denote the shared anchor in this proof. For one cell retain one endpoint as $z$. Reverse a cell if necessary so that $p$ is its outer anchor. Write $D(z)=d(z)$. For fixed $z$, an outer anchor satisfying (1) exists exactly when

$$
g(z)+\max_{(u,v)\in B}\{v+\sqrt{uD(z)}\}\ge0,\qquad
B=\{(a(p),f(p)):p\in K_{\rm out}\},\quad D(z)\ge0.
$$

We start with a feasible real family, so $B$ is a nonempty compact rational polygon in $u\ge0$, possibly a segment or a point. The maximum is attained.

**Vertex case.** At a vertex $(u_0,v_0)$ the condition becomes $g(z)+v_0+\sqrt{u_0D(z)}\ge0$. The vertex has a rational preimage because its preimage is a nonempty rational polytope. If $D(z)=0$, linear maximization suffices. On a vertical edge take the upper endpoint. On the face $u=0$, if present, take a vertex maximizing $v$.

**Edge case.** A two-dimensional interior point cannot maximize the expression since one can increase $v$. The remaining possibility is the relative interior of a nonvertical edge $v=\eta+\beta u$ with $u,D(z)>0$. The same calculation applies to a segment. Differentiation gives

$$
\beta<0,\qquad u=\frac{D(z)}{4\beta^2},\qquad
v+\sqrt{uD(z)}=\eta-\frac{D(z)}{4\beta}.
$$

Requiring this $u$ to lie in the closed range of the edge and imposing the budget give rational linear inequalities. The formula still gives a valid candidate at $D(z)=0$ if the edge contains $u=0$. For rational $z$ the resulting $u,v$ are rational and again admit a rational preimage.

Every candidate gives a genuine point of $B$, so it suffices to find a candidate meeting the budget. There is no need to compare it with the other edges. Conversely, a maximizer supplies one of the listed candidates whenever a solution exists.

Choose a case on each side. For a vertex, split according to the sign of $g(z)+v_0$. The nonnegative case is automatic. In the nonpositive case, keep that sign constraint and square the inequality. Thus, in each case, at most two inequalities of the form

$$
F_i(z)=L_i(z)^2-M_i(z)\le0 \tag{2}
$$

remain in addition to rational linear constraints. Here $L_i,M_i$ are rational affine functions.

### 5.3. A rational point lemma

**Lemma.** If a rational polyhedron and at most two inequalities of the form (2) have a common real point, they have a common rational point.

**Proof.** Fix a feasible point $z_*$. Turn every tight linear inequality there into an equality. For each tight inequality (2) with rational $L_i(z_*)$, impose the two rational equations $L_i=L_i(z_*)$ and $M_i=L_i(z_*)^2$ and discard that inequality. Work in rational affine coordinates on the resulting affine space. All originally strict inequalities persist in a neighborhood of $z_*$.

For every remaining tight constraint, $L_i(z_*)$ is irrational and the gradient of $F_i$ is nonzero. In fact, if $2L_i(z_*)\nabla L_i=\nabla M_i$ and $\nabla L_i\ne0$, then $L_i(z_*)$ is rational. If $\nabla L_i=0$, the affine function $L_i$ is a rational constant in these coordinates.

If no tight constraint remains, use density of rational points. If there is one, or if there are two whose gradients do not point in opposite directions, move a small distance in the direction of the negative sum of the unit gradients. Each tight constraint becomes strict. A nearby rational point then works.

It remains to rule out two tight constraints with

$$
\nabla F_1(z_*)+\lambda\nabla F_2(z_*)=0,\qquad \lambda>0. \tag{3}
$$

**Rational multiplier.** For rational $\lambda$, equation (3) is a consistent rational linear system in the unknown point. It has a rational solution $z'$. Subtract the equations at $z'$ and $z_*$ and take the inner product with $z'-z_*$. This gives

$$
2(L_1(z')-L_1(z_*))^2+2\lambda(L_2(z')-L_2(z_*))^2=0.
$$

Both values at $z_*$ would be rational. This contradiction uses only the linear system at $z'$, regardless of whether $z'$ is feasible.

**Irrational multiplier.** Pass to the quotient by the span of $\nabla L_1,\nabla L_2$. In rational coordinates on this quotient, (3) gives

$$
\overline{\nabla M_1}+\lambda\overline{\nabla M_2}=0.
$$

Both vectors have rational coordinates, so each vanishes. Thus $M_1,M_2$ are rational linear combinations of $L_1,L_2$ and the constant function.

If the two gradients $\nabla L_i$ are dependent, then both $F_i$ are rational quadratics in $x=L_1$. Each leading coefficient is positive because both gradients $\nabla L_i$ are nonzero. They share an irrational root, so they are positive multiples of the same monic minimal polynomial. Their nonzero gradients cannot point in opposite directions.

If the gradients are independent, use $x=L_1$ and $y=L_2$ as coordinates. For rational coefficients write

$$
F_1=x^2-a x-b y-c,\qquad F_2=y^2-p x-q y-r .
$$

If $p=0$, equation (3) gives $2x=a$. If $b=0$, it gives $2y=q$. Both cases contradict irrationality, so $bp\ne0$. Put $X=x-a/2$ and $C_0=c+a^2/4$. On $F_1=0$ substitute $y=(X^2-C_0)/b$ into $b^2F_2$ to get

$$
Q(X)=(X^2-C_0)^2-bq(X^2-C_0)-b^2p(X+a/2)-b^2r .
$$

At the common point, $Q=Q'=0$. Indeed, the tangent vector $(1,2X/b)$ to the substitution curve is orthogonal to $\nabla F_1$ and hence, by (3), to $\nabla F_2$. The irrational value of $X$ would be a repeated root of a monic rational quartic. In characteristic zero the square of its minimal polynomial must then divide $Q$. Since an irrational root has degree at least two, $Q$ must be the square of a monic rational quadratic. The zero cubic coefficient forces the linear coefficient of that quadratic to vanish. The linear coefficient of $Q$ must therefore vanish too, contradicting $-b^2p\ne0$. This proves the lemma.

Apply the lemma to a case from §5.2 containing a real solution. Recover a rational outer anchor separately on each incident cell from the rational $z$. This proves rational feasibility for one or two cells. For a grid consisting of a single point, only a rational polytope feasibility test remains.

## 6. Rationality with one decision variable

If $A$ has a nonzero row, the equality at each knot determines the single variable uniquely and rationally. If $A=0$, feasibility and a finite full minimum force the cost coefficient to be nonnegative at every time. Choose the least element of each $K_j$ from §5.1. These values are rational. Their interpolant is pointwise no larger than the given real correction, so its cost cannot increase. The geometric constraints hold by interpolation.

This proves the separate lower bound on the number of decision variables. Together with §5, it shows that the three cells and two variables of §2 are both necessary for a counterexample in the stated class.
