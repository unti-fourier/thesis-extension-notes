# Coordinatewise clipping of half-differences in the plane and the three-dimensional ball

*Research note · Work in progress · 17 December 2026*

**Abstract.** Given a centre and two prescribed tip values, consider all half-differences that realize the centre within a fixed error. In the plane, the values closest to zero in the two coordinate projections always occur together in a single feasible half-difference. This holds for every nonempty compact convex target when errors are measured in the maximum norm. In the three-dimensional Euclidean ball the rule fails, even for interior rational data and a box of positive side lengths. We realize the failure at the exact minimum uniform tip error on a convergent sequence with its limit.

**Status.** The mathematical statements and the numerical values in the example have received an independent written check. This note has not been peer reviewed or verified in Lean. Priority is unresolved.

## 1. The clipping rule

Let $K\subseteq\mathbb R^d$ be nonempty, compact and convex. Write $B_\infty^d=[-1,1]^d$. Fix a required centre $z\in K$, two prescribed labels $p^+,p^-\in K$ and an error allowance $r\ge0$. We seek realized tips $a^+,a^-\in K$ satisfying

$$
 \frac{a^++a^-}{2}=z,\qquad
 \|a^+-p^+\|_\infty\le r,\qquad
 \|a^--p^-\|_\infty\le r.
$$

Write $a^\pm=z\pm h$. The feasible half-differences form the set $H$ defined by

$$
 \begin{aligned}
 J&=(p^+-z+rB_\infty^d)\cap(z-p^-+rB_\infty^d),\\
 C&=(K-z)\cap(z-K),\\
 H&=J\cap C .
 \end{aligned}
 \tag{1}
$$

The label constraints give the axis-parallel box $J$, whose sides may be degenerate. The two target constraints give $C$. In particular, $0\in C$ and $C$ is convex, even when $K$ has no symmetry.

Assume $H\ne\varnothing$. Each coordinate projection $\pi_iH$ is a compact interval, possibly a singleton. Define

$$
 \widehat h_i=\operatorname{clip}_{\pi_i H}(0),\qquad
 \operatorname{clip}_{[l,u]}(t)=\min\{u,\max\{l,t\}\}.
 \tag{2}
$$

The projections in (2) include all the constraints in (1). We always have $\widehat h\in J$ since each coordinate belongs to the corresponding interval of the box. The question is whether $\widehat h\in C$.

### Relation to the centre and realization problems

The published note [*Lipschitz selection of critical centres over compact metrizable bases*](01-lipschitz-critical-centres-over-compact-metrizable-bases.md), Theorem 1 and §5, treats the choice of a centre for disc-valued prescriptions and its realization on the fully split state space. Here the centre is given in advance. The companion manuscript *Hölder realization of prescribed critical centres on fully split Stacey spaces*, §2, Lemma 2, equations (4)–(5), uses (2) for the Euclidean disc. We isolate the feasibility step of that argument. The proofs below include the state-space construction needed for the three-dimensional example.

## 2. The planar convex case

**Proposition 1.** If $d=2$, then $\widehat h\in H$. In particular, a single feasible vector simultaneously minimizes the absolute values of both coordinates and hence minimizes $\|h\|_\infty$ over $H$. The conclusion includes lower-dimensional compact convex targets and degenerate boxes.

*Proof.* Suppose $\widehat h\notin C$. Choose a Euclidean nearest point $q\in C$ to $\widehat h$ and set $\lambda=\widehat h-q$. For every $u\in C$, minimality at $q$ along the segment from $q$ to $u$ gives $\lambda\cdot(u-q)\le0$. Consequently

$$
 \lambda\cdot\widehat h
 =\lambda\cdot q+\|\lambda\|_2^2
 >\sup_{u\in C}\lambda\cdot u
 =\lambda\cdot q\ge0,
 \tag{3}
$$

where the last inequality uses $0\in C$.

Choose $i$ with $\lambda_i\widehat h_i>0$. Then $\pi_iH$ excludes zero. Every coordinate $u_i$ of a point $u\in H$ has the sign of $\widehat h_i$ and magnitude at least $|\widehat h_i|$. It follows that

$$
 \lambda_i u_i\ge\lambda_i\widehat h_i
 \qquad(u\in H).
$$

There is just one remaining coordinate $j$. Since $\widehat h_j\in\pi_jH$, choose $u\in H$ with $u_j=\widehat h_j$. We obtain $\lambda\cdot u\ge\lambda\cdot\widehat h$, contradicting (3) because $H\subseteq C$.

Thus $\widehat h\in J\cap C$. The coordinate minima follow directly from (2). $\square$

The dimension enters when we choose a witness for the remaining coordinate. In three dimensions, separate witnesses for the other two coordinates may fail to give a common one.

## 3. A rational counterexample in the three-dimensional ball

**Proposition 2.** For $K=\{x\in\mathbb R^3:\|x\|_2\le1\}$ the vector in (2) can lie outside $H$, even when the centre and both labels are interior points of $K$ and all three sides of $J$ have positive length.

*Proof.* Take

$$
 z=\tfrac18(4,4,4),\qquad
 p^+=\tfrac18(6,3,3),\qquad
 p^-=\tfrac18(1,5,5),\qquad r=\tfrac18 .
 \tag{4}
$$

Their squared Euclidean norms are

$$
 \|z\|_2^2=\tfrac34,\qquad
 \|p^+\|_2^2=\tfrac{27}{32},\qquad
 \|p^-\|_2^2=\tfrac{51}{64}.
$$

The two label constraints in (1) give

$$
 \begin{aligned}
 8(p^+-z+rB_\infty^3)&=[1,3]\times[-2,0]^2,\\
 8(z-p^-+rB_\infty^3)&=[2,4]\times[-2,0]^2,\\
 8J&=[2,3]\times[-2,0]^2 .
 \end{aligned}
 \tag{5}
$$

All three witnesses in the table lie in $J$. The vector columns are scaled by eight. The last column gives the squared Euclidean norm of each unscaled tip.

| Witness | $8h$ | $8(z+h)$ | $8(z-h)$ | Squared norm of each tip |
|---|---|---|---|---|
| $u$ | $(2,-2,0)$ | $(6,2,4)$ | $(2,6,4)$ | $7/8$ |
| $v$ | $(2,0,-2)$ | $(6,4,2)$ | $(2,4,6)$ | $7/8$ |
| $w$ | $(3,-1,-2)$ | $(7,3,2)$ | $(1,5,6)$ | $31/32$ |

For each row both maximum-norm label errors equal $1/8$. Thus $u,v,w\in H$. Their average has scaled coordinates $(7/3,-1,-4/3)$, strictly inside $8J$. Both tips of the average lie in the open ball by convexity, so $H$ itself has nonempty interior. The three witnesses attain both ends of every coordinate interval of $J$.

| Projection | Exact interval | Lower witness | Upper witness |
|---|---|---|---|
| $\pi_1H$ | $[1/4,3/8]$ | $u$ | $w$ |
| $\pi_2H$ | $[-1/4,0]$ | $u$ | $v$ |
| $\pi_3H$ | $[-1/4,0]$ | $v$ | $u$ |

Since $H\subseteq J$, these witnesses prove all three interval equalities. Formula (2) now gives

$$
 \widehat h=(1/4,0,0),\qquad
 z+\widehat h=\tfrac18(6,4,4),\qquad
 z-\widehat h=\tfrac18(2,4,4).
$$

Both label constraints hold. However,

$$
 \|z+\widehat h\|_2^2=\tfrac{17}{16}>1,\qquad
 \|z-\widehat h\|_2^2=\tfrac9{16}.
 \tag{6}
$$

Hence $\widehat h\notin H$. $\square$

The minimum of $\|h\|_\infty$ on $H$ is still $1/4$. The first projection gives the lower bound, and both $u$ and $v$ attain it. It is the simultaneous attainment of the three coordinate minima that fails.

## 4. Failure at the true critical radius

We place (4) over one isolated point of an explicit compact metrizable base. The remaining fibres force the radius $1/8$ even when the approximant may choose its centre freely.

### The base and the split state space

Let

$$
 X=\{0\}\cup\{1/n:n=1,2,\ldots\}\subset[0,1],\qquad x_\ast=1 .
$$

In $\widehat X=X\times\{0,+1,-1\}$ every tip $(x,\pm1)$ is isolated. A basic neighbourhood of $(x,0)$ is

$$
 \{(x,0)\}\cup\bigl((U\setminus\{x\})\times\{0,+1,-1\}\bigr)
 \qquad(U\text{ open in }X,\ x\in U).
$$

This is compact Hausdorff. The base separates distinct fibres, and the indicated neighbourhood excludes the two tips over its own centre. The central layer is homeomorphic to $X$. A finite subcover of it by basic neighbourhoods leaves at most the tips over their finitely many centres uncovered.

Use the real function system and its weak-star state space

$$
 \begin{aligned}
 \mathcal V&=\{g\in C(\widehat X,\mathbb R):
      2g(x,0)=g(x,+1)+g(x,-1)\text{ for all }x\in X\},\\
 \mathcal S&=\{\omega\in\mathcal V^\ast:\omega\ge0,\ \omega(1)=1\}.
 \end{aligned}
$$

Write $j_0(x),j_+(x),j_-(x)$ for the evaluation states. Their identity $2j_0=j_++j_-$ makes $A\circ j_0$ the centre of a continuous affine map $A:\mathcal S\to K$.

### Labels and the global lower bound

Keep $K$ and $r$ as in §3, let $e_1=(1,0,0)$ and prescribe

$$
 p_x^\pm=
 \begin{cases}
 p^\pm\text{ from (4)},&x=x_\ast,\\
 \pm r e_1,&x\ne x_\ast.
 \end{cases}
$$

For any continuous affine $A:\mathcal S\to K$, put

$$
 t=\mathcal E_p(A)=\sup_{x\in X,\,\sigma=\pm}
       \|A(j_\sigma(x))-p_x^\sigma\|_\infty .
$$

For $n\ge2$, the two sequences of tip evaluations $j_\pm(1/n)$ tend to the same state $j_0(0)$ by the split topology. The corresponding labels are $r e_1$ and $-r e_1$. Continuity therefore gives

$$
 \|A(j_0(0))-r e_1\|_\infty\le t,\qquad
 \|A(j_0(0))+r e_1\|_\infty\le t .
$$

The triangle inequality implies $2r\le2t$. This lower bound uses no prescribed centre.

### A finite-support upper bound with the required centre

Use the witness $u=(2,-2,0)/8$ from §3. Define on $X$

$$
 f(x)=\mathbf 1_{\{x_\ast\}}(x)\,z,\qquad
 h(x)=\mathbf 1_{\{x_\ast\}}(x)\,u .
 \tag{7}
$$

The singleton $\{x_\ast\}$ is clopen. Thus $f$ is continuous, and the half-difference $h$ has finite support. Define $F:\widehat X\to K$ by

$$
 F(x,0)=f(x),\qquad F(x,\pm1)=f(x)\pm h(x).
$$

The three points of the exceptional fibre are isolated and form a clopen set. The function $F$ vanishes off that fibre, so it is continuous. Its values lie in $K$ by the row for $u$ in the first table. Its coordinates $F_1,F_2,F_3$ satisfy the midpoint identity and belong to $\mathcal V$.

Set

$$
 A(\omega)=(\omega(F_1),\omega(F_2),\omega(F_3)).
$$

This map is continuous affine. For each Euclidean unit vector $\theta\in\mathbb R^3$, the pointwise inequality $\sum_i\theta_i F_i\le1$ passes to every positive unital state. Hence $\theta\cdot A(\omega)\le1$ for every such $\theta$, which gives $A(\omega)\in K$.

We have $A\circ j_0=f$. At $x_\ast$ both tip errors equal $r$ by the table. Elsewhere both realized tips are zero and each error again equals $r$. Together with the lower bound this proves

$$
 \min_{A:\mathcal S\to K\ \mathrm{continuous\ affine}}\mathcal E_p(A)
 =
 \min_{\substack{A:\mathcal S\to K\ \mathrm{continuous\ affine}\\ A\circ j_0=f}}
 \mathcal E_p(A)
 =\tfrac18.
 \tag{8}
$$

The punctured cluster constraints give the same radius directly. At $0$ the two cluster values are exactly $\pm r e_1$, and all other base points are isolated. The centre in (7) satisfies the two cluster constraints at $0$ and is the midpoint of feasible pairs everywhere. At $x_\ast$, the local data at this very radius are precisely (4). Equation (6) therefore exhibits a failure of the clipping rule at an admissible centre of a best affine approximant.

## 5. Scope

Proposition 1 proves simultaneous feasibility of the coordinate minima in the plane. It gives no general Hölder estimate for varying feasible sets or for realizations with arbitrary convex targets. Proposition 2 disproves the particular rule (2) for the three-dimensional Euclidean ball. The explicit minimizers in §3 and the affine map in §4 show that feasible realizations exist in this example. The argument leaves open the stability of other selection methods in three dimensions.
