# Changing half-differences and partial tip observations on rooted trees

*Work in progress · 20 December 2026*

**Status.** The mathematical argument and the full English text have passed an independent written check. This note is unrefereed and has not been verified in Lean. Priority is unassessed.

**Summary.** Compatible centre truncations can be realized with half-differences that change at each stage. We give the best possible bounds from the two separate Cauchy moduli and from end and branch data. A three-stage comparison detects a further constraint when the two changes occur in the same scalar coordinate. For fixed partial observations we compute the optimal inverse constant on each window. In particular, the plus tip alone gives constant three on a tree without terminal leaves. The same observation can miss a non-Cauchy sequence on a tree with arbitrarily deep leaves. All sharp examples can use a single prescription at its true critical error.

## 1. Setting and the exact distance

Let $V$ be the vertices of an infinite locally finite rooted tree. Write $X$ for its infinite rays from the root and $L=V\sqcup X$. Each vertex is isolated. At an end the cylinders $U_v$ through successive vertices form a neighbourhood base. Each $U_v$ consists of $v$, its descendants and the ends through $v$. Write $|v|$ for depth, set $|x|=\infty$ for ends, and let $\pi_n$ stop a path at depth $n$ or earlier if the path ends at a vertex. The finite levels make $L$ a compact metrizable inverse limit of the finite truncations.

The target is the closed Euclidean unit disc $K\subset\mathbb R^2$. All errors, diameters and uniform norms use the maximum norm. Fix
$$
 u_n(x)=a(\pi_n x),\qquad a:V\to K,\qquad
 h_n\in c_0(L_{\rm d},\mathbb R^2),\qquad u_n(x)\pm h_n(x)\in K .
$$
Here $c_0$ means that for each positive threshold only finitely many points reach it. This holds separately at each stage. We impose exact retention of centre values on vertices, with no retention assumption on $h_n$.

In the fully split model the points $(x,\pm1)$ are isolated. A basic neighbourhood at $(x,0)$ consists of that point and all three points over each $y\in U\setminus\{x\}$ for an open neighbourhood $U$ of $x$. Take the weak-star space $\mathcal S$ of positive unital linear functionals on the real continuous functions satisfying the midpoint identity over each $x$. Denote the evaluations by $j_\pm(x),j_0(x)$, and set
$$
 j_t(x)=\tfrac{1+t}{2}j_+(x)+\tfrac{1-t}{2}j_-(x),\qquad -1\le t\le1 .
$$
Applying the state to the two coordinates with central values $u_n$ and tip values $u_n\pm h_n$ gives a continuous affine map $A_n$ with $A_n(j_t(x))=u_n(x)+t h_n(x)$. Continuity of the coordinates follows by excluding the finitely many other fibres where $h_n$ exceeds a given tolerance. The supporting inequalities of the disc give the range by positivity.

These formulas cover every continuous affine realization with the specified centres. Indeed, composing such a map with evaluation on the split space gives continuous coordinates with the midpoint identity. At each base point a punctured neighbourhood has both tip values within any given tolerance of that point's central value. Thus the half-difference is small there, and a finite subcover leaves at most finitely many exceptional base points. Finally, finite convex combinations of evaluations are weak-star dense in $\mathcal S$. For each finite list of real test functions, the vector of their state values belongs to the closed convex hull of their point-value vectors. A separating linear combination would contradict the bound of a positive unital state by the maximum of that combination. This gives density and hence uniqueness of the affine realization for a given pair of tip functions.

Fix integers $0\le k<N$, also allowing $N=\infty$ with finite stages only. Write $\operatorname{diam}_n$ for diameter over this window in the indicated uniform norm, and put
$$
 W=\operatorname{diam}_n u_n,\qquad H=\operatorname{diam}_n h_n,\qquad
 R=\operatorname{diam}_n A_n .
$$
For a pair of stages write $\Delta$ for the later value minus the earlier value. Supremum over all states equals supremum over the two tips at all points. Indeed, the midpoint identity bounds central differences by this supremum, and states preserve each coordinate bound. The converse follows from the evaluations. Thus
$$
 R=\sup_{k\le i<j\le N,\ x\in L,\ \nu=1,2}
       \bigl(|\Delta u_\nu(x)|+|\Delta h_\nu(x)|\bigr).                 \tag{1}
$$
This is the scalar identity $\max_{\sigma=\pm1}|a+\sigma b|=|a|+|b|$ applied at the **same** point, coordinate and pair of stages. It also applies directly to the product of the two tip functions with its maximum norm.

Use $r=1$ for unrestricted disc-valued maps. If all stages approximate the same two labels at every point with uniform tip error at most $0<r\le1$, we can use this smaller $r$ throughout the full-observation bounds. Then $R\le2r$. At $r=0$ the tip values are fixed and all three moduli vanish.

**Optimality convention for all examples.** Write $e_1,e_2$ for the coordinate vectors. Use the one prescription $p_x^\pm=\pm r e_2$ everywhere. Along a ray both signs of evaluation converge to the central evaluation at its end. A continuous competitor must therefore have error at least $r$, since the two labels have distance $2r$. Every realization taking its tips in $[-r,r]e_1$ attains this bound. In constructions we identify this segment with its scalar coordinate and give the numbers for $r=1$. Scaling all values by $r$ gives the other cases. The centres are specified independently of the labels. Only the displayed assignments and realizations are asserted to be optimal for this prescription.

## 2. Sharp bounds with both signs

**Proposition 1.** The exact range allowed by the two moduli alone, over trees and assignments, is
$$
 \boxed{\max(W,H)\le R\le\min(2r,W+H).}                              \tag{2}
$$
Every triple in this range with $0\le W,H\le2r$ occurs for any $k\ge1$ and $N\ge k+1$. Even the two realized tips can themselves be compatible truncations.

*Proof.* The inequalities follow from (1). For a desired value $R$, put $b=R-W\in[0,H]$. Use a ray with two finite paths branching off at depth $k-1$, each with two new vertices at depths $k,k+1$. Specify the scalar pairs (centre, half-difference) in order on the paths by
$$
 (-W/2,-b/2),\ (W/2,b/2)
 \qquad\text{and}\qquad
 (0,-H/2),\ (0,H/2).
$$
All other vertex pairs are zero. Pull both entries back by $\pi_n$. Each half-difference has finite support, and at each vertex the sum of the absolute values is at most $r$. Only the two leaves change in the window. Their realized distances are $W+b$ and $H$. This proves the assertion. $\square$

**Three stages in one coordinate.** At a fixed $x,\nu$, let $a,b$ be the ranges of the scalar centre and half-difference and let $l$ be their contribution to (1). With exactly three stages,
$$
 \boxed{l\ge L_3:=\max\{a,b,2(a+b)/3\}.}                            \tag{3}
$$
For each scalar the three pairwise distances sum to twice its range. Adding the two sums proves (3). For equality use the three points
$$
 (0,0),\qquad (a,L_3-a),\qquad (L_3-b,b).
$$
They have the required ranges. Their distances in the sum norm are $L_3,L_3,2(a+b-L_3)$. Whenever $L_3\le2r$ a translation places the three points in $|s|+|t|\le r$. Indeed $(s,t)\mapsto(s+t,s-t)$ is an isometry to the maximum norm, where one centres the two coordinate ranges separately. Use the translated pairs on three successive vertices of a finite path starting at depth $k\ge1$ and evaluate at the last vertex. Other vertices see only initial parts of this list or the zero pair.

With two stages $l=a+b$. With four stages $(\pm a/2,0),(0,\pm b/2)$ attain $l=\max(a,b)$, and repetitions give longer windows. Thus the three-stage improvement has a precise scope. Substitution of the separate global $W,H$ for $a,b$ in (3) would contradict Proposition 1.

## 3. End and branch data with a changing half-difference

The vertices on infinite rays form the core. Each component $B$ off the core is finite, since an infinite finitely branching subtree would contain an infinite ray. It attaches to a unique core vertex of depth $d_B$. Set
$$
 D=\operatorname{diam}_n (u_n|_X),\qquad
 T=\sup_{\substack{B,\ w\in B\\ k<|w|\le N}}
     |a(w)-a(\pi_{\max(k,d_B)}w)|_\infty ,
$$
with an empty supremum equal to zero. This measures each branch from its attachment or, when already in progress, from the ancestor at the cut. There is no bound on branch lengths.

**Proposition 2.** For all windows,
$$
 \boxed{\max(D,T,H)\le R\le
   \min\{2r,\ H+\max(D+T,2T)\}.}                                   \tag{4}
$$
For $k\ge1$ and $N\ge k+2$ both endpoints are attainable for every $D,T,H\in[0,2r]$ over the indicated class of trees. The examples can share the same tree by adjoining unused zero cylinders.

*Proof.* The centre diameter is the supremum of $|a(v)-a(w)|_\infty$ over ancestor pairs $v\preceq w$ with depths in the window. Evaluate at $w$ to recover any such pair. Pairs on the core give $D$ and the indicated comparisons in finite components give $T$. A comparison from the core into a component costs at most $D+T$ through the attachment. Two comparable vertices in a component share the same reference vertex in the definition of $T$, so the cost is at most $2T$. Apply (2).

For sharpness take $r=1$. Use disjoint depth-$k$ cylinders on a tree with as many separate rays and finite paths as required, joined above level $k$. All unspecified entries are zero. A ray cylinder with value $-D/2$ at depth $k$ and $D/2$ thereafter realizes $D$. A finite two-vertex path attached at depth $k-1$, with values $-T/2,T/2$, realizes $T$. An independent leaf with zero centre carries a half-difference changing from $-H/2$ at stage $k$ to $H/2$ thereafter. These disjoint changes give the lower endpoint. In particular the end, branch and half-difference suprema can occur at different points.

For the upper endpoint write
$$
 w=\min(2,\max(D+T,2T)),\qquad b=\min(H,2-w).
$$
We arrange a comparison $-w/2$ to $w/2$ at a single leaf.

* For $D\ge T$, start a ray cylinder at $-w/2$ at depth $k$ and give the rest of this ray value $D-w/2$. At its depth-$(k+1)$ vertex attach a leaf of value $w/2$. Its attachment deviation is $w-D\in[0,T]$. Use the separate finite path above to ensure the full $T$.
* For $D<T$, take a constant ray cylinder of value $\max(T-1,0)$. At depth $k$ attach a path with new values $-w/2,w/2$. Its maximum deviation from the attachment is $T$ in both cases $T\le1$ and $T>1$. Use the separate ray above to ensure the full $D$.

At the indicated leaf put half-difference $-b/2$ at the stage giving $-w/2$ and $b/2$ from the stage giving $w/2$ onward. Put zero at all other stages there. Keep the independent leaf realizing $H$. The tips lie in the segment since $w+b\le2$. Formula (1) gives $R\ge w+b$, the upper endpoint in (4). The half-differences here are stagewise choices on the full base. $\square$

For a one-step window $W=\max(D,T)$, since any attachment reached from the core in that step is at the cut. If every vertex extends to an end, $T=0$ and $W=D$. In particular, in the absence of a varying half-difference the end identity is recovered. For infinite tails $T\to0$ exactly when the full attachment deviations form a $c_0$ family indexed by branches. For necessity use all branches attaching from depth $k$ onward. For sufficiency pass beyond the last depths of the finitely many branches with deviation above a prescribed tolerance, and use twice that tolerance on the rest. Hence the full realizations are uniformly Cauchy exactly when the end centres are uniformly Cauchy, the branch condition holds and $(h_n)$ is uniformly Cauchy.

## 4. Which observations can recover the full norm?

We now keep the tree fixed. The following observation convention specifies what is retained when signs are missing. At $x$ test $j_t(x)$ for $t$ in a fixed nonempty interval
$$
 I_x=[c_x-s_x,c_x+s_x]\subseteq[-1,1],\qquad
 \rho_x=|c_x|+s_x .
$$
The same test set is used for every stage. The two endpoints suffice, so taking the interval hull of available signs or intermediate positions leaves the error unchanged. Let $M$ denote the Cauchy modulus over these tests on the same window. Taking the closed convex hull of the tests in the state space does not change it either, by affinity and continuity.

The same observed modulus is obtained by using states with a Radon probability $\mu$ on $L$ and signed atomic weights $w_x\in\mu(\{x\}) I_x$, acting on a field by $\int u\,d\mu+\sum_x w_x h(x)$. Here a scalar coordinate field has central value $u$ and half-difference $h$. The formula defines a positive unital functional by splitting each positive atom between its two tips in proportions $(1\pm w_x/\mu(\{x\}))/2$ and assigning the remaining measure to the central layer. All the point tests occur. For the upper bound on a difference field integrate $u(x)+t_x h(x)$ with $t_x=w_x/\mu(\{x\})$ on atoms. The half-difference is supported on a countable set, so the remaining points contribute only the centre almost everywhere. No regularity of $x\mapsto I_x$ is needed. This convention uses a fraction of each atom. A cut retaining both pure tips at every point already gives the full norm, even if it permits only one nonzero signed weight at a time.

For a scalar pair of changes $(a,b)$ in one coordinate at $x$ the observed error is
$$
 m_x(a,b)=\max_{t\in I_x}|a+tb|
         =|a+c_x b|+s_x|b|.                                       \tag{5}
$$
Its minimum for fixed $a$ and free $b$ is $\eta_x|a|$, where
$$
 \eta_x=
 \begin{cases}
  1,& |c_x|\le s_x,\\
  s_x/|c_x|,& |c_x|>s_x .
 \end{cases}
$$
The first case includes the centre. In the second use $|a|\le|a+c_x b|+|c_x||b|$ and attain the bound with $b=-a/c_x$.

For a cylinder define
$$
 g(v)=
 \begin{cases}
  1,& U_v\text{ infinite},\\
  \max_{y\in U_v}\eta_y,&U_v\text{ finite}.
 \end{cases}
$$
For each $x$ set $d=\min(N,|x|)$ and define
$$
 B_x=
 \begin{cases}
  0,&d\le k,\\
  1/g(\pi_d x),&k<d<\infty,\\
  1,&d=\infty .
 \end{cases}                                                       \tag{6}
$$
Use $1/0=\infty$. If $\rho_x=0$, set $\kappa_x=\infty$. Otherwise put
$$
 t_x^*=\min\{B_x, |c_x|/s_x\},\qquad
 \kappa_x=t_x^*+\frac{1+t_x^*}{\rho_x},                             \tag{7}
$$
where $|c_x|/s_x=\infty$ for a nonzero singleton test.

**Theorem 3 (exact inverse constant).** The least constant, uniform over the compatible assignments and their stagewise realizations, in
$$
                  R\le\kappa M
 \quad\text{is}\quad \boxed{\kappa=\sup_{x\in L}\kappa_x}.           \tag{8}
$$
An infinite constant means that no finite estimate holds. The result allows arbitrary stagewise $c_0$ half-differences. The sharpness examples can all preserve the common optimal prescription of §1.

*Proof of the upper bound.* Fix $x$, a coordinate and two stages $i<j$ in the window. Denote the scalar changes there by $a,b$. Whenever $B_x$ is finite we have
$$
                          |a|\le B_x M .                            \tag{9}
$$
Indeed if $|x|\le i$ the centre is already fixed. Otherwise take $j'=\min(j,|x|)>i$. The change from $i$ to $j'$ at $x$ has the same centre component $a$. For finite $d$ this centre component is constant on the whole cylinder $U_{\pi_d x}$ for that pair of stages, even if $j$ was later than the depth of $x$. The half-difference in this auxiliary comparison can differ from $b$. In a finite cylinder (5) gives $M\ge g(\pi_d x)|a|$. In an infinite cylinder the auxiliary half-difference change tends to zero off finite sets. Testing any available position at each of infinitely many distinct points therefore gives $M\ge|a|$. For $d=\infty$ use the infinite cylinder of depth $j$ along $x$. This proves (9).

For $\rho_x>0$, the test of largest absolute position gives $\rho_x|b|\le M+|a|$. When $s_x>0$, (5) also gives
$$
 |a|+|b|\le |a+c_x b|+(1+|c_x|)|b|
           \le \frac{1+|c_x|}{s_x}M .
$$
The first estimate with (9) gives coefficient $B_x+(1+B_x)/\rho_x$ for the sum, and the second coefficient equals $t+(1+t)/\rho_x$ at $t=|c_x|/s_x$. Taking the smaller available coefficient proves (8) by (1).

*Sharpness.* All constructions below are scalar horizontal fields. After construction scale by a common positive factor so that both tips are in $[-r,r]e_1$. This keeps all ratios and zero observations unchanged.

If $\rho_x=0$, changing only the half-difference at $x$ is invisible. If $d\le k$ and $\rho_x>0$, the same change has ratio $1/\rho_x$, as required. Suppose now that $d>k$. For finite $d$ take $v=\pi_d x$. For $d=\infty$ take any vertex along $x$ at depth greater than $k$. A step at depth $|v|$ from zero to a centre value $a$ throughout $U_v$ is an exact truncation. Give $v$ and all its descendants that value and assign zero elsewhere.

If $B_x=\infty$, the cylinder is finite and all its intervals are nonzero singletons, since their $\eta_y$ vanish. At the step take $a=1$ and half-differences $-1/c_y$ throughout this cylinder, zero outside. Keep them thereafter. This gives $M=0<R$.

In the remaining case put $t=t_x^*$, take $a$ of magnitude $t$ with sign opposite to $c_x$ when $c_x\ne0$, and put $b=(1+t)/\rho_x$ at $x$ after the step. When $c_x=0$ we have $a=0$. The inequality $s_x t\le|c_x|$ implies $|c_x|b\ge t$. Hence
$$
 m_x(a,b)=\rho_x b-t=1,\qquad |a|+|b|=\kappa_x .
$$
At other points of a finite cylinder choose the minimizers in (5) from the same step onward, with all fields zero outside this cylinder. Their observed changes are at most $g(v)t\le1$. In an infinite cylinder $t\le1$, so take zero half-difference elsewhere. The half-difference starts at zero, has finite support after the step and persists thereafter. Thus $M=1$ before scaling and the full error is at least $\kappa_x$. Taking the supremum over $x$ proves sharpness, including unbounded finite pointwise constants. $\square$

**Examples of the observation convention.**

* Both signs give $\kappa=1$. Symmetric fractional cuts $I_x=[-\rho_x,\rho_x]$ give $\kappa=1/\inf_x\rho_x$. The same sharp constant holds if the capacity instead imposes $|w_x|\le\min(\mu(\{x\}),\rho_x)$ on all states. The latter tests include the former ones, and changing a half-difference at just one point attains the pointwise factor for both conventions. For constant $\rho_x=\rho$, the same argument gives $1/\rho$ under a total budget $\sum_x|w_x|\le\rho$ on states, since the fractional cuts obey this budget and a single point can use it all.
* With $I_x=[0,1]$ everywhere, the centre and the plus tip suffice with sharp constant three. With $I_x=\{1\}$ everywhere on a tree without terminal leaves, the constant is again three. For example, step on a depth-$(k+1)$ infinite cylinder with centre $-1/3$ and half-difference $2/3$ at just one point of it. Then $M=1/3$ and $R=1$.
* With $I_x=\{1\}$ at just one terminal leaf and full tests everywhere else, a step at that leaf from $(0,0)$ to $(1/2,-1/2)$ gives $M=0$ and $R=1$ for any window straddling the step. It already suffices to attach a single leaf to an infinite ray. A single lost sign can therefore destroy recovery on a window. The same fixed leaf cannot cause this cancellation after the centre there has stabilized.

When a modulus is supplied independently, even one-sided tests give additional estimates. For $\rho_*=\inf_x\rho_x>0$,
$$
 H\le (M+W)/\rho_*,\qquad R\le W+(M+W)/\rho_* .
$$
For arbitrary nonempty tests $W\le M+H$ and $R\le M+2H$. Equality in the last bound occurs at the invisible leaf step above. These estimates follow by taking the corresponding scalar differences before taking suprema. Thus loss of the inverse estimate from $M$ alone must be distinguished from recovery with known centre or half-difference control.

## 5. A tail criterion and the role of terminal leaves

**Corollary 4.** For the fixed intervals above, the following are equivalent.

1. For every compatible centre assignment and every stagewise $c_0$ realization, the uniform Cauchy property on the observed tests implies the uniform Cauchy property on all states.
2. There is a finite constant valid in (8) for all windows starting sufficiently late.
3. The absolute test positions satisfy $\inf_x\rho_x>0$, and there is a $\sigma>0$ such that $s_\ell\ge\sigma$ for all but finitely many terminal leaves $\ell$.

Here the underlying tree is locally finite, with unrestricted finite branch lengths. The leaf requirement is vacuous for finitely many leaves. An infinite tree with no terminal leaves still needs the first condition on absolute positions.

*Proof.* Assume 3 and take $0<\sigma\le1$. Choose $k$ beyond the finitely many exceptional leaf depths. Every finite cylinder starting deeper than $k$ contains a terminal leaf $\ell$, and $g(v)\ge\eta_\ell\ge s_\ell\ge\sigma$. Infinite cylinders have $g(v)=1$. Thus (7) gives the common bound
$$
 \kappa\le \sigma^{-1}+(1+\sigma^{-1})/\rho_* .
$$
This proves 2, which implies 1.

If $\rho_x=0$ at one point, alternate a half-difference there between zero and $1/2$ with centre zero. If all $\rho_x>0$ but their infimum is zero, pulse a half-difference $1/2$ at distinct points $x_n$ with $\rho_{x_n}\to0$, one point per stage. The observed maps converge uniformly to zero while the full maps fail to be Cauchy.

If the leaf condition fails, choose leaves $\ell_j$ of strictly increasing depths with $s_{\ell_j}\to0$, using finiteness of the levels. Assign centre $-c_{\ell_j}/2$ at those leaves and zero at every other vertex. At stage $n$ put half-difference $1/2$ on just the selected leaves of depth at most $n$. This is even an exact truncation of both tip functions. Each newly retained leaf contributes observed change $s_{\ell_j}/2$ and full change $(1+|c_{\ell_j}|)/2\ge1/2$. Changes at distinct leaves persist on disjoint supports. Hence the observed tail modulus tends to zero and the full modulus stays at least $1/2$. This proves necessity. $\square$

For a concrete instance attach one leaf at each successive vertex of a ray. Keep both signs on the ray and its end, and keep just the plus tip at every leaf. The last construction has identically zero observations and, on every infinite tail,
$$
                       W=H=1/2,\qquad R=1 .
$$
All stages attain the same true critical error one. This failure persists with exact retention of every previously realized vertex pair and uses no clipping rule. In contrast, with only finitely many such leaves and both signs available elsewhere, a single late cut places their centres among the fixed vertices. The observed plus tips then control their remaining half-difference changes exactly.

**Scope and dependencies.** The estimates above are proved directly. For the split state space see §5 of the published note *Lipschitz selection of critical centres over compact metrizable bases*. Two companion manuscripts provide the background. In *Cylinder oscillation and uniform convergence on the ends of a rooted tree*, §1 gives the truncation rule (1), the proposition in §2 gives (2)–(4) when every vertex extends to an end, and §3 realizes both tips at their common centre. In *Hölder realization of prescribed critical centres on fully split Stacey spaces*, §4 proves the norm identity in Theorem 1, equation (2). The separate draft *Sharp Cauchy bounds for tree truncations with finite side branches* covers zero and common half-differences in §1, equation (1) and the paragraph that follows. Its §2 gives the bound in terms of $T_{k,N}$ just after (4). Its pairwise formula (7) in §4 gives (1) here after taking the supremum over stages. The additional issues here are simultaneous changes, the best inverse factor for the stated fixed observation sets, and the distinction between a single bad window and failure on arbitrarily late tails. No result is asserted for moving observation sets without further assumptions.
