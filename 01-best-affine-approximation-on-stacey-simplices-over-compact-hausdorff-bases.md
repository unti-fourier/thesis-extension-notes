# Best uniform affine approximation on Stacey simplices over compact Hausdorff bases

**Work in progress · 12 December 2026.** The compact metric case and the three-dimensional example have received independent written checks. This version incorporates a written argument for arbitrary compact Hausdorff bases. It has not been peer reviewed or verified in Lean. Priority remains unverified, in particular for the extension to nonmetrizable bases.

## 1. Result

Let $L$ be a nonempty compact Hausdorff space and let $A\subseteq L$ be any set. Write $X=X_{L,A}$ for the Stacey simplex obtained by splitting each point of $A$ into two extreme points. Let $P$ be a nonempty norm-compact convex subset of a real normed space. Assume $m=\dim_{\mathbb R}\operatorname{aff}P$ is finite. For $p:\operatorname{ext}X\to P$ continuous in the relative topology, consider
$$
 \rho(p)=\inf_{F\in\operatorname{Aff}_c(X,P)}
              \sup_{\xi\in\operatorname{ext}X}\|F(\xi)-p(\xi)\|.
$$
Each competitor is continuous and affine on the whole simplex.

**Theorem.** For $m\le 2$ and any norm, $\rho(p)$ is attained. For $m\le2$ and every radius $r\ge0$, a competitor of error at most $r$ exists exactly when the local sets $K_r(x)$ in (5) are nonempty for all $x\in L$. In this dimension the criterion also holds for arbitrary $P$-valued boundary data. In dimension three a norm and relatively continuous cube-valued data on a fully split countable compact metric base give $\rho(p)=1$ without attainment. Thus the least possible real affine dimension of the target for nonattainment is three.

The compact Hausdorff construction and its scalar continuity criterion are classical. The approximation problem adds two linked requirements. A continuous choice of midpoints must meet the constraints from nearby fibres, and the approximating tips must realize those midpoints with half-differences vanishing off finite sets at every positive threshold. For $m\le2$, we prove both requirements at the critical radius. The ordinal interval in Section 4 explains why the cluster sets must use all neighbourhoods.

Choose a point of $P$ as origin and work in $V=\operatorname{span}_{\mathbb R}(P-P)$ with its inherited norm and closed unit ball $B$. Throughout, $A$ may fail to be closed or even Borel.

## 2. The state space and the boundary

### The porcupine topology

On $Y=(L\times\{0\})\cup(A\times\{+,-\})$ let $\pi$ be the projection onto $L$. The tips $(a,\pm)$ are isolated. Basic neighbourhoods of $(x,0)$ are
$$
 W(x,U)=\{(x,0)\}\cup\pi^{-1}(U\setminus\{x\}),\qquad U\ni x\text{ open in }L.
 \tag{1}
$$
They contain every point over the punctured neighbourhood and omit the tips over $x$ itself. The central copy is homeomorphic to $L$. A finite family of basic neighbourhoods covering that copy misses at most the tips above its finitely many centres. This proves compactness by refining any open cover. The Hausdorff property follows by separating distinct base points in $L$ and using (1) within one fibre.

Let $E$ be the real continuous functions on $Y$ whose central value at each split point equals the average of the two tip values. Such a function has central values $g(x)$ and tip values $g(a)\pm k(a)$ with
$$
 g\in C(L,\mathbb R),\qquad k\in c_0(A_{\mathrm d},\mathbb R).
$$
Here $A_{\mathrm d}$ is the discrete set and $c_0$ means that every positive norm superlevel is finite. Indeed, choose $U_x$ so that the function on $W(x,U_x)$ differs by less than $\varepsilon$ from its value at $(x,0)$. Then $|k(a)|<\varepsilon$ on $A\cap(U_x\setminus\{x\})$. A finite subcover of $L$ leaves only its finitely many centres as possible exceptions. Conversely one can remove the finitely many exceptions other than $x$ from a neighbourhood of $x$ and use continuity of $g$. The same argument works with norm-valued differences.

### Radon measures and split atoms

A pair $(g,k)$ is positive in $E$ exactly when $g\ge|\widetilde k|$, where $\widetilde k$ is the zero extension of $k$. Its norm is equivalent to the maximum of the two component norms. Thus a continuous real linear functional is represented by a finite signed Radon measure $\mu$ on $L$ and $w\in\ell^1(A)$, acting by
$$
 (g,k)\longmapsto\int_L g\,d\mu+\sum_{a\in A}w_a k(a).
$$
For positivity one needs $\mu\ge0$. Fix $a\in A$ and an open $U\ni a$. Normality gives $0\le g\le1$ continuous, equal to one at $a$ and zero off $U$. Testing the two positive elements $(g,\pm e_a)$ gives $|w_a|\le\mu(U)$. Outer regularity gives $|w_a|\le\mu(\{a\})$ without any countable neighbourhood basis at $a$.

For a signed measure write $m_a=\mu(\{a\})$. Every finite sum of $|m_a|$ is bounded by $\|\mu\|_{\mathrm{TV}}$. Thus $D_A(\mu)=\{a\in A:m_a\ne0\}$ is countable and Borel, and the decomposition
$$
 \mu=\nu+\sum_{a\in D_A(\mu)}m_a\delta_a,\qquad
 \nu(\{a\})=0\quad(a\in A)
 \tag{2}
$$
converges in total variation. For positive $\mu$ the residual measure is positive. It retains any point masses outside $A$ as well as the diffuse part. For completeness, the restriction $\lambda$ of a finite positive Radon measure to a Borel atom of positive mass is concentrated at a single point. Any compact set outside its support has a finite cover by $\lambda$-null open sets. Inner regularity gives full mass to the support. Two distinct support points would have disjoint open neighbourhoods of positive mass, contradicting atomicity.

The order on the dual is now explicit. Map $(\mu,w)$ to $\nu$ and the two weights $\lambda_a^\pm=(m_a\pm w_a)/2$ at each $a$. The inverse recovers $m_a$ by addition and $w_a$ by subtraction. Nonnegative residual measure and nonnegative weights give a positive functional by integration against $g$ and summation against $g(a)\pm k(a)$. This proves the converse above and identifies the ordered dual with
$$
 \{\nu\in M(L):|\nu|(\{a\})=0\text{ for every }a\in A\}
 \ \oplus\ \ell^1(A\times\{+,-\}).
$$
The first summand is a lattice ideal in the signed Radon measures, since domination in total variation preserves vanishing on the indicated singletons. The state space is therefore a base of a lattice cone, hence a Choquet simplex. No step evaluates $\mu(A)$.

Explicitly, the states form
$$
 X=\{(\mu,w)\in\mathcal P(L)\times[-1,1]^A: |w_a|\le\mu(\{a\})\text{ for every }a\in A\}.
$$
Here $\mathcal P(L)$ denotes the Radon probabilities and carries the weak-star topology and $w$ the product topology. The inequalities define a closed set since singleton mass is upper semicontinuous by the continuous tests above. These topologies give precisely the state space topology. The individual coordinates are evaluations, and the bound $\sum_a |w_a|\le1$ gives uniform approximation of every evaluation by finite truncations in $k$.

### Extreme points and affine extensions

Write $j(x)=(\delta_x,0)$ and $j_\pm(a)=(\delta_a,\pm e_a)$ for $a\in A$. Set $j_+(x)=j_-(x)=j(x)$ off $A$. The evaluation map from $Y$ into $X$ is a continuous injection and thus a homeomorphism onto its image. A non-Dirac probability admits a Borel partition into two sets of positive mass. Restrict the measure and the corresponding coordinates of $w$ to each part and divide by its mass to get a proper convex decomposition. The fibre over a Dirac probability is a face, either a point or a segment. Its endpoints give exactly the labelled extreme points.

For $P$-valued labels $q_x^\pm$ equal off $A$, the exact extension criterion is
$$
 f(x)=\tfrac12(q_x^++q_x^-)\ \text{continuous on }L,\qquad
 h=\big(\tfrac12(q_a^+-q_a^-)\big)_{a\in A}\in c_0(A_{\mathrm d},V).
$$
Necessity follows from affinity at $j(a)$ and the finite-cover argument for (1). For sufficiency set
$$
 F(\mu,w)=\int_L f\,d\mu+\sum_{a\in A}w_a h(a).
 \tag{3}
$$
The integral is continuous coordinatewise in finite dimension. The tail after any finite set $J$ is bounded by $\sup_{a\notin J}\|h(a)\|$, interpreted as zero for an empty tail. Thus $F$ is continuous and affine. By (2) it equals $\int f\,d\nu+\sum_{a,\sigma}\lambda_a^\sigma q_a^\sigma$, with nonnegative weights and total mass one including $\nu(L)$. Closed convexity puts the value in $P$. Uniqueness follows from the closed convex hull of the extreme points.

Relative continuity of the input $p$ alone imposes no such finite-exception bound at split points. On an infinite fully split base, assigning $1$ at every plus tip and $0$ at every minus tip is relatively continuous and has constant half-difference $1/2$.

## 3. Local radii from punctured neighbourhoods

Put $p_x^\sigma=p(j_\sigma(x))$. For $x\in L$ let
$$
 C(x)=\bigcap_{U\ni x}
 \overline{\{p_t^\sigma:t\in U\setminus\{x\},\ \sigma=\pm\}}^{\,P},
 \tag{4}
$$
where $U$ ranges over all open neighbourhoods. For a relatively continuous input and $x\notin A$, (1) gives $C(x)\subseteq\{p(j(x))\}$.

**Closed graph of the cluster sets.** Let $\Gamma=\{(t,p_t^\sigma):t\in L,\ \sigma=\pm\}$. In the product topology on $L\times P$, $\operatorname{graph}C$ is the derived set $\Gamma'$. Indeed, (4) supplies a different graph point in every neighbourhood of $(x,b)$ when $b\in C(x)$. Conversely, a neighbourhood of $b$ can be shrunk to exclude the finitely many labels over $x$ distinct from $b$. A different graph point in such a product neighbourhood must lie over $t\ne x$. The derived set is closed in a $T_1$ space, so this graph is compact. The argument allows a discontinuous input.

For $r\ge0$ put
$$
 E_\sigma^r(x)=P\cap(p_x^\sigma+rB),\qquad
 K_r(x)=\tfrac12\big(E_+^r(x)+E_-^r(x)\big)
         \cap\bigcap_{b\in C(x)}(b+rB).
 \tag{5}
$$
An empty cluster set contributes no constraints. Each $K_r(x)$ is compact convex, possibly empty. If $F$ has error at most $r$, its midpoint $f(x)=F(j(x))$ belongs to the first set by affinity. Given $\varepsilon>0$, continuity at $j(x)$ puts both approximating tips above $U\setminus\{x\}$ within $\varepsilon$ of $f(x)$ for some $U$. Their prescribed values are within $r+\varepsilon$ of $f(x)$. Taking closures and letting $\varepsilon$ decrease to zero gives the other constraints.

The local radius is a genuine minimum. For $u^\pm\in P$ put $z=(u^++u^-)/2$ and define
$$
 r(x)=\min_{(u^+,u^-)\in P^2}
 \max\left\{\|u^+-p_x^+\|,\ \|u^--p_x^-\|,\
                 \sup_{b\in C(x)}\|z-b\|\right\}.
 \tag{6}
$$
Use zero for the last term if $C(x)$ is empty. Otherwise it is $1$-Lipschitz in $z$. Compactness yields the minimum. When the labels agree, replacing the pair by $(z,z)$ preserves feasibility by convexity. We have
$$
 K_r(x)\ne\varnothing\ \Longleftrightarrow\ r\ge r(x),\qquad
 r_*=\sup_{x\in L} r(x)\le\rho(p)\le\operatorname{diam}P.
$$
In particular all $K_{r_*}(x)$ are nonempty. For $m\le2$, Section 5 constructs a single competitor at that radius.

## 4. Why sequences miss a constraint

Take $L=[0,\omega_1]$ in its order topology, with $\omega_1$ the first uncountable ordinal. Split all points and take $P=[0,1]$. Both labels are zero below $\omega_1$ and one at $\omega_1$. Every tip is relatively isolated, so the input is continuous on $\operatorname{ext}X$.

At $x<\omega_1$ there is a neighbourhood missing $\omega_1$ and $r(x)=0$. The supremum of countably many countable ordinals is countable. Thus every sequence in $[0,\omega_1)$ misses a final neighbourhood of $\omega_1$, and a test using only punctured sequential limits would also assign radius zero at $\omega_1$.

Every open neighbourhood of $\omega_1$ contains smaller ordinals, so (4) gives $C(\omega_1)=\{0\}$. A feasible mean there must be at least $1-r$ by the two prescribed tip values, and at most $r$ by the cluster constraint. Hence $r\ge 1/2$. The constant affine map $1/2$ has error $1/2$ on every tip. The neighbourhood test therefore gives the sharp value.

## 5. Attainment in real affine dimension at most two

Assume $m\le2$ and fix $r$ with every $K_r(x)$ nonempty. Write $E_\sigma=E_\sigma^r$.

### A common displacement

For any convex $D\subseteq V$ and $a,b\in D$ there is an open neighbourhood $W$ of $a$ such that
$$
 (W\cap D)+(b-a)/2\subseteq D.
 \tag{7}
$$
The case $a=b$ is immediate. Otherwise use planar affine coordinates with $a=(0,0)$ and $b=(1,0)$, embedding a line in the plane if necessary. On each side of the axis met by $D$, choose one point $(s_*,t_*)$ of $D$ on that side. At a sufficiently small height $t$ of that sign, the horizontal section of the triangle with vertices $a,b,(s_*,t_*)$ contains the interval $[1/4,3/4]$ in its first coordinate. Indeed, its endpoints are $\lambda s_*$ and $1-\lambda+\lambda s_*$, where $\lambda=t/t_*$. The axis itself contains $[a,b]$. Thus $|s|<1/4$ and $|t|$ sufficiently small give the claim for every $(s,t)\in D$. This also covers a singleton ball when $r=0$.

### Lower semicontinuity of the constrained centres

If lower semicontinuity fails at $x$, there are $c\in K_r(x)$ and $\eta>0$ with
$$
 S=\{y:\operatorname{dist}(c,K_r(y))\ge\eta\},\qquad x\in\overline S\setminus S.
$$
For each $y\in S$ choose a closest $z_y\in K_r(y)$ to $c$ and a representation $z_y=(u_y^++u_y^-)/2$ with $u_y^\sigma\in E_\sigma(y)$. The closure of the tuples
$$
 \xi_y=(y,p_y^+,p_y^-,u_y^+,u_y^-)\in L\times P^4
$$
has closed projection onto $L$ by compactness. It contains a tuple $\xi=(x,b_+,b_-,u^+,u^-)$ over $x$. Since $x\notin S$, both $b_\sigma$ lie in $C(x)$. Closedness gives $u^\sigma-b_\sigma\in rB$ and $\|z-c\|\ge\eta$ for $z=(u^++u^-)/2$.

For each sign use (7) in $P$ from $u^\sigma$ toward $c$, and in $rB$ from $u^\sigma-b_\sigma$ toward $c-b_\sigma$. The latter target is admissible by (5). The two displacements coincide. For every $\xi_y$ in some neighbourhood of $\xi$ we therefore have
$$
 u_y^\sigma+\delta_\sigma\in E_\sigma(y),\qquad
 \delta_\sigma=(c-u^\sigma)/2,\qquad
 \delta=(\delta_++\delta_-)/2=(c-z)/2 .
$$

We must keep **all** cluster constraints for the shifted mean $z_y+\delta$. Record possible violations by
$$
 \mathcal W=\{(\xi_y,b'):y\in S,\ b'\in C(y),\ z_y+\delta-b'\notin rB\}.
$$
The projection of $\overline{\mathcal W}$ onto $L\times P^4$ is closed. If it contained $\xi$, then $(\xi,b)$ would belong to this closure for some $b\in P$. The closed graph from Section 3 gives $b\in C(x)$. The original constraints give $z-b\in rB$, and $c-b\in rB$ follows from $c\in K_r(x)$. By (7), every sufficiently close difference $z_y-b'\in rB$ remains in $rB$ after adding $\delta$. This contradicts membership in the closure of the witnesses.

Consequently $z_y+\delta\in K_r(y)$ for all tuples sufficiently close to $\xi$. At $\xi$ the shifted distance is $\|z-c\|/2<\|z-c\|$. The strict inequality persists on a neighbourhood containing some $\xi_y$, contradicting the choice of $z_y$. This proves lower semicontinuity.

### A continuous choice

The base is paracompact Hausdorff, $V$ is Banach and the values are nonempty, closed and convex. These are the hypotheses of Michael's convex selection theorem. We include the short compact Hausdorff argument.

Put $\epsilon_n=2^{-n}$. A constant chosen in $K_r(x)$ has distance less than $\epsilon_0$ from nearby sets by lower semicontinuity. Average such constants with a partition of unity subordinate to a finite subcover to obtain a continuous $f_0$ within $\epsilon_0$ of the sets. Given $f_n$ with error less than $\epsilon_n$, choose $v_x\in K_r(x)$ within $\epsilon_n$ of $f_n(x)$. On a neighbourhood of $x$ both
$$
 \|v_x-f_n(y)\|<\epsilon_n,\qquad
 \operatorname{dist}(v_x,K_r(y))<\epsilon_{n+1}
$$
hold. A finite partition of unity preserves both bounds by convexity and gives $f_{n+1}$. Summability of the increments and closedness of the values give a continuous selection $f$ by uniform convergence. The countable index here measures approximation error in $V$.

### Half-differences with the chosen mean

Keep $f$ fixed. For each $a\in A$ pick a minimum-norm element $h_a$ of
$$
 H(a)=\{v\in V:f(a)+v\in E_+(a),\ f(a)-v\in E_-(a)\}.
$$
This is a nonempty compact subset of $(P-P)/2$. Suppose that $\|h_a\|\ge\varepsilon$ for infinitely many $a$ and some $\varepsilon>0$. The corresponding tuples
$$
 (a,h_a,p_a^+,p_a^-)\in L\times((P-P)/2)\times P^2
$$
have an accumulation point $(x,h_*,b_+,b_-)$ by compactness. Indeed, otherwise a finite subcover by open sets meeting this family in at most one point would make it finite. There is only one tuple over any given $a$, so every neighbourhood of the accumulation point contains a tuple over $a\ne x$. It follows that $b_\pm\in C(x)$ and $\|h_*\|\ge\varepsilon$.

Let $c=f(x)$. By continuity and closedness, $c\pm h_*\in P$ and $c\pm h_*-b_\pm\in rB$. We also have $c-b_\pm\in rB$. Apply (7) in $P$ from $c\pm h_*$ toward $c$, and in $rB$ from $c\pm h_*-b_\pm$ toward $c-b_\pm$. At the plus tip the shift is $-h_*/2$, and at the minus tip it is $+h_*/2$. Their average vanishes. Thus for nearby tuples $h_a-h_*/2$ belongs to $H(a)$ with exactly the same mean $f(a)$. The inequality $\|h_a-h_*/2\|<\|h_a\|$ holds near $h_*$ because it is strict there. This contradicts minimality and proves $h\in c_0(A_{\mathrm d},V)$.

Off $A$ we use the diagonal pair $(f(x),f(x))$. Formula (3) now produces a competitor of error at most $r$. By (6), every $K_{r_*}(x)$ is nonempty. Combining the construction with the lower bound gives
$$
 \min_{F\in\operatorname{Aff}_c(X,P)}
 \sup_{\xi\in\operatorname{ext}X}\|F(\xi)-p(\xi)\|
   = r_*=\sup_{x\in L}r(x).
 \tag{8}
$$
Both the centre selection and the half-difference argument apply at radius zero.

## 6. Nonattainment in dimension three

Let $P=[-1,1]^3$, let $D$ be the Euclidean unit disc in the horizontal plane, and use the norm with ball
$$
 B=\operatorname{conv}\big(D\cup\{\sigma e_1+\tau e_3:\sigma,\tau\in\{-1,1\}\}\big).
$$
This symmetric convex body contains the coordinate cross-polytope. Its horizontal projection and horizontal section are $D$. The fibre over a unit circle point $d$ is a singleton except at $\pm e_1$, where it is $d+[-1,1]e_3$, by extremality in the projected disc. If $a+v$ lies in both unit balls about $a\pm d$, then $d\pm v\in B$ and their projections have midpoint $d$. Hence
$$
 (a+d+B)\cap(a-d+B)=
 \begin{cases}
 \{a\} & d\ne\pm e_1,\\
 a+[-1,1]e_3 & d=\pm e_1.
 \end{cases}
$$
In particular $d_n=(\cos(1/n),\sin(1/n),0)\to e_1$ and $e_1+e_3\in B$, yet $d_n+e_3/2\notin B$. This shows exactly how (7) can fail.

For $n,k\ge1$ take
$$
 o=(0,0),\quad x_n=(1/n,0),\quad y_{n,k}=(1/n,1/(nk)),\quad
 R_n=\{x_n\}\cup\{y_{n,k}:k\ge1\}.
$$
In the subspace topology of the plane each row is a compact convergent sequence with its limit. Each row is clopen in $L=\{o\}\cup\bigcup_n R_n$, and any neighbourhood of $o$ contains all but finitely many rows. Thus $L$ is compact. Split every point. With $a_n=(-1)^n e_3/2$, prescribe
$$
 p_{y_{n,k}}^\pm=a_n\pm d_n,\qquad p_{x_n}^\pm=p_o^\pm=0.
$$
These are cube-valued data. Each tip is isolated in the relative extreme boundary by $\pm w_x>1/2$, so $p$ is continuous there.

At a leaf the local radius is zero. At $x_n$ the two cluster values are distance two apart and force $K_1(x_n)=\{a_n\}$. The equal zero labels allow that mean. At $o$ the cluster values are zero and the four vectors $\pm e_1\pm e_3/2$, with independent signs. Intersecting the two vertical segments and the local constraint gives $K_1(o)=[-1/2,1/2]e_3$. Thus $r_*=1$, but the alternating forced means have no continuous extension to $o$.

Finally $F_N(\mu,w)=\sum_{n\le N}a_n\mu(R_n)$ is continuous affine and cube-valued. Its error is at most one on the first $N$ rows and at all tips over $x_n$ and $o$. On later leaves the error is bounded by
$$
 \|a_n\pm e_1\|+\|d_n-e_1\|\le 1+1/(N+1).
$$
Here $a_n\pm e_1\in B$ and the horizontal norm is Euclidean, so $\|d_n-e_1\|=2\sin(1/(2n))\le 1/n$. Thus the infimum is one, while attainment would give the impossible continuous choice of row centres.

**The topology of the data matters.** Each labelled function $x\mapsto p_x^\pm$ is discontinuous at every $x_n$ in $L$. More generally, when both labelled maps are continuous on the base, put $g=(p^++p^-)/2$ and $k=(p^+-p^-)/2$. Whenever all $K_r(x)$ are nonempty, $\|k(x)\|\le r$ at each nonisolated point because both labels belong to $C(x)$. Set $h=(1-r/\|k\|)_+k$ where $k\ne0$ and zero elsewhere. This continuous function vanishes at all nonisolated points, so each positive norm superlevel is compact and discrete, hence finite. The values $g\pm h$ stay on the prescribed segment with error at most $r$. Thus (3) works at $r_*$ in every finite dimension under this stronger continuity assumption. The general extension criterion requires only a continuous mean and a $c_0$ half-difference.

## 7. Relation to the literature

**The compact Hausdorff model.** E. Bishop and K. de Leeuw (1959), [Section VII, pp. 327–328](https://www.numdam.org/item/AIF_1959__9__305_0.pdf#page=24), introduce the porcupine topology and compute the boundary in (7.1). Their subsequent example uses one-point and three-point fibres over an arbitrary compact Hausdorff base. In their notation the set $K$ of parameters with one-point fibres is our $L\setminus A$.

O. F. K. Kalenda, J. Rondoš and J. Spurný, [author version (2023), Section 2.5](https://arxiv.org/pdf/2305.16920v2#page=12) and [Sections 14.1–14.2, pp. 98–99](https://arxiv.org/pdf/2305.16920v2#page=98), explicitly allow arbitrary $A\subseteq L$ for compact Hausdorff $L$. They identify the state space and midpoint system. Proposition 14.1(a) gives the scalar finite-exception test. Its proof refers to the proof of Theorem 3 of P. J. Stacey, [*Choquet simplices with prescribed extreme and Šilov boundaries* (1979)](https://doi.org/10.1093/qmath/30.4.469), also cited there for simplexhood. Section 2 above gives the measure coordinates and lattice argument directly. The passage to a general compact Hausdorff base in this note concerns the **best approximation problem** on that established model.

**Planar centres.** L. Veselý, *Generalized centers of finite sets in Banach spaces* (1997), [Theorem 5.10(c) and Remark 5.11(a), p. 107](https://www.iam.fmph.uniba.sk/amuc/_vol-66/_no_1/_vesely/vesely.pdf#page=25), proves lower semicontinuity for the nonempty intersections of finitely many fixed-radius balls with varying centres in a normed plane. The consequence for bounded continuous functions already allows arbitrary topological domains. His [planar proof, pp. 110–111](https://www.iam.fmph.uniba.sk/amuc/_vol-66/_no_1/_vesely/vesely.pdf#page=28), reduces to two balls and uses Helly's theorem. In (5) the tips are constrained to $P$, their mean is prescribed by a selection, and a changing family of cluster balls can be infinite. Section 5 handles these constraints by (7) and compact projections, then controls both tips at the selected mean.

**Three-dimensional precedents.** Veselý's [Remark 5.14, p. 111](https://www.iam.fmph.uniba.sk/amuc/_vol-66/_no_1/_vesely/vesely.pdf#page=29) already uses extreme points converging to a nonextreme point to exhibit failure of lower semicontinuity for two balls. Such failure alone need not rule out a continuous selection. In Section 6 the two parities force incompatible centres and row truncation proves sharpness. The particular ball appears up to a coordinate permutation in [copper.hat's 2021 answer](https://math.stackexchange.com/questions/3970669/set-of-unit-ball-s-extreme-points-is-not-always-closed). We verified its sections directly.

Veselý's [Example 5.6, pp. 104–105](https://www.iam.fmph.uniba.sk/amuc/_vol-66/_no_1/_vesely/vesely.pdf#page=22) credits J. Kolář and a simplification by P. Holický and J. Kolář. Three continuous functions into a three-dimensional space have no Chebyshev centre in the continuous function space. To see the connection, sample his parameter at $1/2+(-1)^n/(4n)$. Use the two nonzero centres as leaf labels and the zero centre as both labels at $x_n$. Scaling his ball and the data by $1/2$ puts the data and forced centres in the cube. His three-ball intersection then gives the jump in the local midpoint constraints.

**Selection and verification limits.** E. Michael, *Continuous selections. I*, Ann. of Math. (2) **63** (1956), 361–382, is cited here through Y. Sato, *Non commutative continuous selection theorem and Borsuk-Pixley’s example*, Theorem 1.1 and reference [5]. Section 5 includes the needed proof. Michael's original theorem text was not available for direct verification. The references to Bishop and de Leeuw, Veselý and the Kalenda–Rondoš–Spurný author version were checked against the passages linked above. The Stacey DOI and the [journal link for Kalenda–Rondoš–Spurný](https://doi.org/10.1007/s12215-025-01249-x) were inaccessible during this check. The attribution to Stacey is indirect. All references to sections and propositions of Kalenda, Rondoš and Spurný use the numbering in the 2023 author version.

**Search limits.** The earlier repository and index searches concerned the fully split three-dimensional example. Their coverage of GitHub, Hexagon and Zenodo was partial. Direct results from the Hexagon and Zenodo search interfaces were unavailable. The present check focused on the cited mathematics and selection results. It establishes no priority for the dimension threshold or for the extension of the attainment argument to nonmetrizable bases.
