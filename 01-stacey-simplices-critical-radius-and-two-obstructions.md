# The critical radius and two obstructions to attainment on Stacey simplices

**Work in progress · 15 December 2026.** The finite-cover proof and both examples have received independent written checks. The results here are proved on paper. The note has not been peer reviewed or verified as a whole in Lean. Priority remains unverified.

A local test at a split point asks for two approximating values. They must fit the data at the point itself, and their midpoint must fit every limiting value from nearby fibres. We prove that the supremum of these local radii gives the **infimum of the uniform error** in every finite target dimension. For every strictly larger radius there is a continuous affine approximant that gives equal values to the two tips of all but finitely many fibres.

At the critical radius two questions remain. Can the midpoints be chosen continuously? For one such choice, can the two approximating values be made close to each other outside finite sets? Two prescriptions on the same fully split interval separate these questions. Both have infimum one, with the same compact convex target in a particular three-dimensional norm.

The earlier note [Best uniform affine approximation on Stacey simplices over compact Hausdorff bases](01-best-affine-approximation-on-stacey-simplices-over-compact-hausdorff-bases.md) (12 December 2026), §§2–3, gives the state coordinates, the extension criterion and the local lower bound. Its §5 proves attainment in affine dimension at most two. Here we give the matching upper bound in all finite dimensions and analyse the two obstructions at equality. Section 6 below describes the relation to prior work.

## 1. States, tips and the error

Let $L$ be a nonempty compact Hausdorff space and $A\subseteq L$ any set. Use the following model of the Stacey simplex, with the weak-star topology on Radon probabilities and the product topology on the other coordinates.

$$
 X=X_{L,A}=\left\{(\mu,w)\in\mathcal P_{\mathrm{Rad}}(L)\times[-1,1]^A
       \ \middle|\ |w_a|\le\mu(\{a\})\ \text{for every }a\in A\right\}.
$$

Write $j(x)=(\delta_x,0)$ and $j_\pm(a)=(\delta_a,\pm e_a)$ for $a\in A$, where $e_a$ is the unit coordinate at $a$. Off $A$ put $j_+(x)=j_-(x)=j(x)$. The extreme points of $X$ are precisely these $j_\pm(x)$. A Radon probability has full mass on its support, since every compact subset of the complement has a finite cover by open null sets. For a non-Dirac probability two distinct support points have disjoint open neighbourhoods of positive mass. Take one such neighbourhood and its complement. Restricting both the measure and the corresponding coordinates to each piece, then dividing by its mass, gives a proper convex decomposition. The fibre over a Dirac mass is a face, either a singleton or a segment.

To identify the model, use the real midpoint function system on the space with one centre over every $x$ and two additional isolated tips over each $a\in A$. A basic neighbourhood of the centre over $x$ consists of that centre and all fibres over $U\setminus\{x\}$ for an open neighbourhood $U$ of $x$. At a split point the function takes the average of its two tip values at the centre. The scalar continuity criterion of Kalenda, Rondoš and Spurný (see §6) describes the system by centre values $g\in C(L,\mathbb R)$ and tip values $g(a)\pm k_a$ with $k\in c_0(A_{\mathrm{d}},\mathbb R)$. The subscript $\mathrm{d}$ means that the index set is discrete. For a normed space $V$, membership of a family $h=(h_a)_{a\in A}$ in $c_0(A_{\mathrm{d}},V)$ means

$$
 \#\{a\in A:\|h_a\|\ge\varepsilon\}<\infty
             \qquad(\varepsilon>0).
$$

A state is a positive unital linear functional on this system. In these coordinates it acts by

$$
 (g,k)\longmapsto \int_L g\,d\mu+\sum_{a\in A}w_a k_a .
$$

In fact its restriction to $(g,0)$ gives $\mu$ by the Riesz representation theorem, and testing $(0,e_a)$ gives $w_a$. For each open $U\ni a$, Urysohn's lemma gives a continuous $0\le g\le1$ equal to one at $a$ and zero off $U$. Positivity on $(g,\pm e_a)$ gives $|w_a|\le\int g\,d\mu\le\mu(U)$. Outer regularity yields $|w_a|\le\mu(\{a\})$.

Conversely, this bound gives $\sum_a|w_a|\le1$ by testing finite subsets. For a positive element we have $g\ge0$ and $|k_a|\le g(a)$, whence $\sum_a|w_a k_a|\le\int g\,d\mu$ by the same finite-subset argument. Thus the formula is positive and unital. Finite support is dense in $c_0$, so the formula determines a state uniquely from its coordinates. Every coordinate is a weak-star continuous test, and the truncation error for each fixed $k$ is at most $\sup_{a\notin J}|k_a|$ when the finite set $J$ is retained. This identifies the two topologies. No measure of $A$ is needed.

Let $P$ be a nonempty norm-compact convex subset of a real normed space, with finite affine dimension. Take a point of $P$ as the origin and let $V$ be its linear span with the inherited norm and closed unit ball $B$. For any prescription $p\colon\operatorname{ext}X\to P$ write $p_x^\pm=p(j_\pm(x))$. Define

$$
 R_p(F)=\sup_{\xi\in\operatorname{ext}X}\|F(\xi)-p(\xi)\|,
 \qquad
 \rho(p)=\inf_{F\in\operatorname{Aff}_c(X,P)}R_p(F).
$$

The competitors are continuous and affine on all of $X$. The error is measured on the extreme boundary. The proofs allow arbitrary prescriptions. Both examples below have relatively continuous prescriptions.

**Extension criterion.** Write $q_x^\pm$ for proposed values in $P$, equal off $A$. They arise from a competitor exactly when

$$
 \begin{aligned}
 f(x)&=\tfrac12(q_x^++q_x^-),& f&\in C(L,P),\\
 h_a&=\tfrac12(q_a^+-q_a^-),& h&\in c_0(A_{\mathrm{d}},V).
 \end{aligned}
 \tag{1}
$$

For necessity, $f=F\circ j$ by affinity, so $f$ is continuous. Every neighbourhood of $j(x)$ in $X$ contains both tips over all $y\in U\setminus\{x\}$ for some open $U\ni x$. Indeed, a basic neighbourhood tests finitely many integrals and finitely many coordinates of $w$. Shrink $U$ for the integrals and remove the finitely many tested indices other than $x$. Applying this to the inverse image under $F$ of the open ball of radius $\varepsilon>0$ about $f(x)$ puts both tip images within $\varepsilon$ of $f(x)$. A finite subcover of $L$ by the unpunctured neighbourhoods leaves only their centres as possible exceptions to $\|h_a\|<\varepsilon$.

Conversely, define

$$
 F(\mu,w)=\int_L f\,d\mu+\sum_{a\in A}w_a h_a . \tag{2}
$$

The integral is continuous in finite-dimensional coordinates. For a finite $J\subseteq A$, put $m_a=\mu(\{a\})$. The truncation to $J$ equals

$$
 \int_{L\setminus J} f\,d\mu+
 \sum_{a\in J}\left(\frac{m_a+w_a}{2}q_a^+
                       +\frac{m_a-w_a}{2}q_a^-\right).
$$

The coefficients are nonnegative and, together with the remaining mass, sum to one. When the remaining mass is positive, its normalized integral belongs to $P$ by closed convexity. When it vanishes, the integral is zero. Thus the truncation takes values in $P$. Its error relative to (2) is at most $\sup_{a\notin J}\|h_a\|$, with an empty supremum here and below interpreted as zero. This tends uniformly to zero over finite subsets ordered by inclusion. Formula (2) is therefore continuous, affine and $P$-valued, and realizes the specified tips.

## 2. What the local radii determine

For each $x\in L$ take the intersection over all its open neighbourhoods,

$$
 C(x)=\bigcap_{U\ni x}
 \overline{\{p_y^\sigma\mid y\in U\setminus\{x\},\ \sigma\in\{+,-\}\}}^{\,P}.
$$

For $r\ge0$ set

$$
 \begin{aligned}
 E_\sigma^r(x)&=P\cap(p_x^\sigma+rB),\\
 K_r(x)&=\tfrac12(E_+^r(x)+E_-^r(x))\cap
                     \bigcap_{b\in C(x)}(b+rB),\\
 r(x)&=\min\{r\ge0\mid K_r(x)\ne\varnothing\},
 \qquad r_\ast=\sup_{x\in L}r(x).
 \end{aligned}
$$

An empty $C(x)$ adds no constraint. One obtains $r(x)$ by minimizing over $(u^+,u^-)\in P^2$ the quantity

$$
 \max\left\{\|u^+-p_x^+\|,\ \|u^--p_x^-\|,
  \sup_{b\in C(x)}\left\|\tfrac12(u^++u^-)-b\right\|\right\}.
$$

The last term is $1$-Lipschitz in the mean for nonempty $C(x)$ and zero otherwise. Hence the minimum exists by compactness. Since the constraints weaken with increasing $r$, every $K_{r_\ast}(x)$ is nonempty. If $x\notin A$, both labels coincide and we may replace the pair by two copies of its mean.

**Theorem 1.** Let $\mathcal F_{\mathrm{fin}}$ consist of the competitors whose two tip values differ on only finitely many fibres. For every $r>r_\ast$ there exists $F\in\mathcal F_{\mathrm{fin}}$ with $R_p(F)<r$. In particular,

$$
 \rho(p)=r_\ast=\inf_{F\in\mathcal F_{\mathrm{fin}}} R_p(F). \tag{3}
$$

**Lower bound.** If $R_p(F)\le r$, the realized pair has mean $f(x)$ in the first set defining $K_r(x)$. The punctured-neighbourhood argument for (1) puts both prescribed values over nearby $y\ne x$ within $r+\varepsilon$ of $f(x)$. Take closures and let $\varepsilon$ decrease to zero. Thus $f(x)\in K_r(x)$ and $r_\ast\le R_p(F)$.

**Upper bound.** Fix a common $s$ with $r_\ast<s<r$. At each $x$ choose $u_x^\pm\in E_\pm^{r_\ast}(x)$ with mean $c_x\in K_{r_\ast}(x)$, taking equal values off $A$. These choices need no regularity in $x$. There exists an open neighbourhood $U_x$ with

$$
 \|c_x-p_y^\sigma\|<s\qquad
 (y\in U_x\setminus\{x\},\ \sigma=\pm). \tag{4}
$$

Indeed, the compact set $\{b\in P\mid \|b-c_x\|\ge s\}$ misses $C(x)$. The complements of the closed sets defining $C(x)$ cover it. Intersect the finitely many neighbourhoods corresponding to a finite subcover. If the compact set is empty, take $U_x=L$.

Choose a finite subcover $U_{x_i}$ of $L$ with distinct centres $D=\{x_1,\ldots,x_N\}$. The sets $U_{x_i}\setminus(D\setminus\{x_i\})$ still form an open cover. We removed only finitely many closed points from each set and retained each $x_i$ in its own set. Take a continuous nonnegative partition of unity $(\theta_i)$ subordinate to this cover, possible since $L$ is compact Hausdorff. Then $\theta_i(x_j)=\delta_{ij}$. Put

$$
 f(y)=\sum_i\theta_i(y)c_{x_i},\qquad
 h_a=\begin{cases}
       (u_{x_i}^+-u_{x_i}^-)/2 & a=x_i\in A,\\
       0 & a\in A\setminus D .
     \end{cases}
$$

At $x_i$ the realized values are exactly $u_{x_i}^\pm$. Elsewhere both equal $f(y)$. Whenever $\theta_i(y)>0$ there, (4) gives $\|c_{x_i}-p_y^\sigma\|<s$ for both signs. The convex combination satisfies the same bound. The supremum is at most $s<r$. Now (1) gives the competitor.

One can also see the range directly. Let $\alpha_i=\int\theta_i\,d\mu$ and set $\omega_i=w_{x_i}$ at split centres and zero otherwise. Since $\theta_i(x_i)=1$, we have $|\omega_i|\le\mu(\{x_i\})\le\alpha_i$. Formula (2) becomes the finite convex combination

$$
 F(\mu,w)=\sum_i\left(\frac{\alpha_i+\omega_i}{2}u_{x_i}^+
                         +\frac{\alpha_i-\omega_i}{2}u_{x_i}^-\right).
$$

Only $\alpha_i$ and $\omega_i$ occur in the coefficients. Continuity of singleton mass is unnecessary. This proves (3).

## 3. What must hold at equality

The step from the cluster inequalities to (4) uses $s>r_\ast$. At $s=r_\ast$ even the non-strict bound on a whole punctured neighbourhood can fail, as in Example B at zero. We can quantify what a continuous selection alone guarantees.

Fix $r\ge0$ and a continuous $f\colon L\to P$. At a split point $a$ define

$$
 H_r(a,f(a))=\{h\in V\mid f(a)+h\in E_+^r(a),
                              f(a)-h\in E_-^r(a)\}.
$$

Whenever this set is nonempty, it is compact. Write $m_r(a,f(a))$ for the minimum of $\|h\|$ on it.

**Proposition 2.** The following statements distinguish approximation with a prescribed midpoint from attainment with that midpoint.

1. We have $f(x)\in K_r(x)$ for every $x$ if and only if, for every $\varepsilon>0$, there is a competitor with midpoint $f$, finitely supported half-difference and error at most $r+\varepsilon$.
2. There is a competitor with midpoint $f$ and error at most $r$ if and only if $f(x)\in K_r(x)$ everywhere and
   $a\mapsto m_r(a,f(a))$ belongs to $c_0(A_{\mathrm{d}},\mathbb R)$.

For the first assertion let $e_f(y)=\max_{\sigma=\pm}\|f(y)-p_y^\sigma\|$. If $f$ selects $K_r$, apply the argument of (4) at $x$ with $c_x=f(x)$ and threshold $r+\varepsilon/2$. Shrink the neighbourhood so that $\|f(y)-f(x)\|<\varepsilon/2$. Outside the centres of a finite subcover we have $e_f(y)<r+\varepsilon$. Thus

$$
 (e_f-r)_+\in c_0(L_{\mathrm{d}},\mathbb R). \tag{5}
$$

At the finitely many points where $e_f\ge r+\varepsilon$, choose a feasible half-difference at radius $r$. These points are split because off $A$ the midpoint condition already gives $e_f\le r$. Use zero elsewhere and apply (1). Conversely, the lower-bound argument puts $f(x)$ in every $K_{r+\varepsilon}(x)$. The cluster inequalities pass to the limit. For the local pair, the compact sets of feasible pairs in $P^2$ with fixed mean $f(x)$ are nested as $\varepsilon$ decreases, so a pair exists at $r$.

For the second assertion, any realized half-difference dominates the minimum in norm. Conversely choose one minimizer at each split point. The condition on the minima gives exactly the finite-exception property in (1). No measurable selection is required.

In particular, **attainment** means that there is a single continuous selection of $K_{r_\ast}$ for which the minima vanish off finite sets at every positive threshold. The triangle inequality gives

$$
 (e_f(a)-r)_+\le m_r(a,f(a)).
$$

The second example shows why (5) alone cannot replace the condition on the right.

## 4. One model and one norm for both examples

Take $A=L=[-1,1]$. Every extreme point $j_\sigma(x)$ is relatively isolated, as witnessed by $\sigma w_x>1/2$ for $\sigma=\pm1$. Hence both prescriptions below are continuous on $\operatorname{ext}X$. The labelled maps on the base interval itself are discontinuous in both examples. The base is metrizable, whereas the simplex has an uncountable discrete subspace and is nonmetrizable.

In $\mathbb R^3$ put

$$
 d_t=(1-t^2,t,0)\quad(0\le t\le1),\qquad
 d=d_0,\quad u=d_1,\quad v=(0,0,1).
$$

Use the norm with closed unit ball

$$
 B=\operatorname{conv}\big(\{\pm d_t:0\le t\le1\}
                    \cup\{\pm(d+v),\pm(d-v)\}\big)
$$

and use the same target $P=2B$ for both prescriptions. The two prescriptions have different images in this common target. The convex hull defining $B$ is compact by finite dimensionality and is symmetric about zero. The four vertices $(\pm1,0,\pm1)$ give the first inclusion below, and the second holds on the generators.

$$
 \{(a,0,c):|a|\le1,\ |c|\le1\}\subseteq B
 \subseteq\{(a,b,c):|a|\le1,\ |b|+|c|\le1\}. \tag{6}
$$

The rectangle and $\pm u$ together contain the signed coordinate vectors. Hence $B$ contains a neighbourhood of zero.

For $0<t\le1$, the functional $\ell_t(a,b,c)=a+2tb$ exposes $d_t$. On $d_s$ it has value $1+t^2-(s-t)^2$, on $-d_s$ it is nonpositive, and on the four vertices it is $\pm1$. Its maximum $1+t^2$ occurs only at $d_t$. In particular $\|d_t\|=1$ and

$$
 d_t+z,\ d_t-z\in B\quad\Longrightarrow\quad z=0
 \qquad(0<t\le1). \tag{7}
$$

Both points would have to maximize $\ell_t$ because their average does. If $c+z$ is within distance one of both $c+d_t$ and $c-d_t$, symmetry gives $d_t\pm z\in B$. Hence $c$ is the unique such point. The implication fails at $t=0$ since $d\pm v\in B$.

From (6) we get $\|d\|=\|u\|=\|v\|=1$ and the useful exact identity

$$
 \|d_t\pm v\|=\|v\pm d_t\|=1+t\qquad(0\le t\le1). \tag{8}
$$

The second and third coordinates give the lower bound. For the upper bound write $d_t\pm v=(1-t^2,0,\pm1)+tu$. In particular all labels used below lie in $P$.

## 5. Two failures at radius one

### A. The unique local midpoints are discontinuous

Prescribe

$$
 p_x^\pm=\begin{cases}
 \pm u & x\le0,\\
 v\pm d_x & x>0 .
 \end{cases}
$$

The punctured cluster sets, using one-sided limits at the interval endpoints, are

$$
 C(x)=\begin{cases}
 \{\pm u\} & x<0,\\
 \{\pm u,v+d,v-d\} & x=0,\\
 \{v+d_x,v-d_x\} & x>0 .
 \end{cases}
$$

Each contains two points at distance two. At radius one, (7) forces the midpoint to be $0$ for $x\le0$ and $v$ for $x>0$. The extra constraints at zero allow $0$ by (8). At each point using this forced midpoint for both realized values gives error one. Thus $r(x)=1$ everywhere and

$$
 K_1(x)=\begin{cases}
 \{0\} & x\le0,\\
 \{v\} & x>0 .
 \end{cases}
$$

At these midpoints the pointwise minimum half-difference norm is zero. The jump at the origin rules out a continuous selection. Dropping the cluster constraints would hide the obstruction. Indeed, the local pair alone permits midpoint zero everywhere by using $\pm d_x$ for $x>0$ and two zeros elsewhere.

For an explicit approximating sequence put $\tau_N(x)=\min(1,\max(0,Nx))$ and

$$
 F_N(\mu,w)=\left(\int_L\tau_N\,d\mu\right)v .
$$

These maps are continuous affine with range in $[0,1]v$. For $0<x<1/N$ the errors have norms $\|d_x\pm(1-Nx)v\|$, at most $1+x$ by (6) after separating the summand $xu$. Elsewhere the error is one. Thus $R_p(F_N)\le1+1/N$.

### B. The unique continuous midpoint requires large half-differences

Let $x_n=1/n$ for $n\ge1$ and $S=\{x_n:n\ge1\}$. Keep the model and target fixed and prescribe

$$
 p_{x_n}^\pm=d_{1/n}\pm v,\qquad p_x^\pm=\pm u\quad(x\notin S).
$$

Every punctured neighbourhood contains points outside $S$. The only accumulation point of $S$ is zero, hence

$$
 C(x)=\{\pm u\}\quad(x\ne0),\qquad C(0)=\{\pm u,d+v,d-v\}.
$$

The pair $\pm u$ again forces radius at least one and at radius one forces midpoint zero. The two extra constraints at zero hold by (8). Half-difference zero off $S$ and $v$ on $S$ gives a feasible pair at each point. Thus $r(x)=1$ and $K_1(x)=\{0\}$ everywhere.

For this unique continuous selection, any feasible half-difference $h$ at $x_n$ must satisfy both

$$
 (d_{1/n}+v)-h\in B,\qquad (d_{1/n}-v)-(-h)\in B .
$$

These are $d_{1/n}\pm(v-h)\in B$. By (7) we must have $h=v$. Consequently,

$$
 m_1(\,\cdot\,,0)=\mathbf{1}_S\notin c_0(A_{\mathrm{d}},\mathbb R),\qquad
 (e_{\mathbf{0}}(x_n)-1)_+=1/n .
$$

Here $e_{\mathbf{0}}$ uses the constant zero centre. The excess vanishes off $S$, so it satisfies (5). At zero every punctured neighbourhood contains some $x_n$ with $e_{\mathbf{0}}(x_n)>1$. This rules out (4) at the critical radius even with a non-strict inequality. The required correction has norm one on infinitely many fibres even though the uncorrected excess tends to zero. Equivalently, $j_\pm(x_n)\to j(0)$ in the state coordinates while their images would remain $\pm v$.

The continuous affine maps

$$
 G_N(\mu,w)=\left(\sum_{n=1}^N w_{x_n}\right)v
$$

have range in $[-1,1]v$ since $\sum_{n\le N}|w_{x_n}|\le1$. Their error is one on the corrected fibres and off $S$, and $1+1/n$ on each remaining fibre by (8). In particular

$$
 R_p(G_N)=1+\frac{1}{N+1}.
$$

Both prescriptions have $\rho(p)=r_\ast=1$ without attainment. The difference is which choices can be made once and kept as the tolerance decreases.

| Requirement | A | B |
|---|---|---|
| For every $\varepsilon>0$, some $F\in\mathcal F_{\mathrm{fin}}$ has error at most $1+\varepsilon$ | Yes | Yes |
| One continuous midpoint works for every such tolerance, with the corrections allowed to vary | No | Yes |
| One continuous affine map has error at most $1$ | No | No |

In B the centre can stay zero throughout, but the finite corrections cannot be replaced by one $c_0$ family at radius one. The nonattainment statements concern the specific norm of §4. We make no assertion of nonattainment for arbitrary three-dimensional norms.

## 6. Sources and scope of the comparison

**The model.** E. Bishop and K. de Leeuw (1959), [§VII, pp. 327–328, equation (7.1) and the following example](https://www.numdam.org/item/AIF_1959__9__305_0.pdf#page=24), give the porcupine construction and the boundary calculation. O. F. K. Kalenda, J. Rondoš and J. Spurný (2023 author version, [§2.5](https://arxiv.org/pdf/2305.16920v2#page=12) and [§§14.1–14.2, Proposition 14.1(a), pp. 98–99](https://arxiv.org/pdf/2305.16920v2#page=98)) describe the state space for compact Hausdorff $L$ and arbitrary $A$ and give the scalar continuity criterion. The attribution of simplexhood to [P. J. Stacey (1979), Theorem 3](https://doi.org/10.1093/qmath/30.4.469) is through their §14.1. The original theorem was not independently checked for this note. Section 1 gives the coordinate argument used here.

**Earlier geometry.** L. Veselý (1997), *Generalized centers of finite sets in Banach spaces*, [Example 5.6, pp. 104–105](https://www.iam.fmph.uniba.sk/amuc/_vol-66/_no_1/_vesely/vesely.pdf#page=22), gives three continuous functions with no Chebyshev centre in the continuous function space, crediting J. Kolář and a simplification by P. Holický and J. Kolář. His [Remark 5.14, p. 111](https://www.iam.fmph.uniba.sk/amuc/_vol-66/_no_1/_vesely/vesely.pdf#page=29) uses extreme points tending to a nonextreme point in a failure of lower semicontinuity for intersections of two balls. The same geometric phenomenon underlies (7).

**What is proved here.** The earlier Stacey approximation note, §§6–7, discusses these precedents and gives an example with a countable base, a cube as target and alternating forced midpoints. The finite-cover construction in this note proves (3). Proposition 2 separates the two requirements at a fixed centre. Sections 4–5 use a parabolic arc and two prescriptions on one fully split interval. In B even the set of admissible midpoints is a constant singleton. The obstruction lies in realizing the two tips with that midpoint.

The comparison uses the cited passages documented in the earlier work. A comprehensive search for the same finite-support theorem, norm or pair of examples has not been made. No claim of priority is made.
