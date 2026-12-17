# Lipschitz selection of critical centres on a product without monotone normality

*Research note · Work in progress · 17 December 2026*

The argument has received an independent written check. It has not been peer reviewed or verified in Lean. Priority is undetermined.

## 1. Result

Let $I$ be countably infinite and $J$ uncountable, both discrete. Write $I^+=I\cup\{\infty_I\}$ and $J^+=J\cup\{\infty_J\}$ for their one-point compactifications. Neighbourhoods of either added point contain all but finitely many points of the corresponding discrete set. Put

$$
 L=I^+\times J^+,\qquad K=\{z\in\mathbb R^2:\|z\|_2\le1\},\qquad B=[-1,1]^2.
$$

We use the maximum norm $\|z\|=\max(|z_1|,|z_2|)$ for all planar errors and distances. In the fully split Stacey model every $x\in L$ carries two tips. Prescribe arbitrary values $p_x^\pm\in K$, with no regularity assumptions. The centre of an affine approximant at $x$ is the midpoint of its two realized tip values.

**Theorem.** The compact Hausdorff space $L$ fails monotone normality. On this fixed base there is a single rule $p\mapsto f_p\in C(L,K)$ satisfying

$$
 \|f_p-f_{p'}\|_\infty\le300\,\delta(p,p'),\qquad
 \delta(p,p')=\sup_{x\in L,\,\sigma=\pm}\|p_x^\sigma-{p'}_x^\sigma\|.
 \tag{1}
$$

For each $p$, a continuous affine map into $K$ realizes $f_p$ as its centre and attains the minimum uniform tip error for that prescription. Thus the existence of a finite Lipschitz centre rule does not imply monotone normality.

The [companion note on compact metrizable bases](01-lipschitz-critical-centres-over-compact-metrizable-bases.md), Theorem 1, gives the bound $100$ on metrizable compacta and more generally on monotonically normal compact Hausdorff spaces. Its Corollary 6 shows that a common nonexpansive scalar insertion operator on the auxiliary intervals requires monotone normality, with the maximum of the two uniform endpoint distances as input metric. Here we extend values from two axes by adding their contributions and subtracting the corner value once. This gives a finite Lipschitz bound for actual centres on a base where that insertion operator cannot exist.

## 2. The separation obstruction

Write $o=(\infty_I,\infty_J)$, $x_i=(i,\infty_J)$ and $y_j=(\infty_I,j)$. The rows $R_i=\{i\}\times J^+$ and columns $Q_j=I^+\times\{j\}$ are clopen.

Suppose disjoint closed pairs admit open sets $V(A,D)$ with
$A\subseteq V(A,D)\subseteq\overline{V(A,D)}\subseteq L\setminus D$,
increasing as $A$ grows or $D$ shrinks. This is the closed-set formulation of monotone normality. Each $U_i=V(\{x_i\},L\setminus R_i)$ contains all but finitely many grid points in row $i$. The union of the exceptional column indices over all rows is countable. Choose $j\in J$ outside that union. For every $i$ we have

$$
 (i,j)\in U_i\subseteq V(L\setminus Q_j,\{y_j\}),
$$

since $x_i\notin Q_j$ and $y_j\notin R_i$. Enumerating $I$ without repetition gives a sequence of these grid points converging to $y_j$. The closure on the right must miss $y_j$, a contradiction.

## 3. A local estimate valid at the axes and the corner

Define the cluster set by punctured open neighbourhoods,

$$
 C_p(x)=\bigcap_{U\ni x}
 \overline{\{p_y^\sigma:y\in U\setminus\{x\},\ \sigma=\pm\}}^{\,K}.
$$

For $D=D_x(p,t)=(p_x^+,p_x^-,C_p(x),t)$ with $0\le t\le2$, put

$$
 \begin{aligned}
 E_D^\sigma&=K\cap(p_x^\sigma+tB),&
 S_D&=\tfrac12(E_D^++E_D^-)\cap\bigcap_{a\in C_p(x)}(a+tB),\\
 A_D&=C_p(x)\cup\{p_x^+,p_x^-\},&
 F_D&=K\cap\bigcap_{a\in A_D}(a+tB).
 \end{aligned}
$$

An empty cluster set imposes no extra constraint. The set $S_D$ consists of feasible midpoints. Its subset $F_D$ consists of values admissible for both tips simultaneously. Set

$$
 r=r_p=\sup_x\min\{t\in[0,1]:S_{D_x(p,t)}\ne\varnothing\},
 \qquad D_x=D_x(p,r).
$$

The local minima exist by compactness of the admissible triples of two tip values and a radius in $[0,1]$. The zero pair works at radius one, and every $D_x$ is feasible by monotonicity.

We use the [binary-tree note](01-lipschitz-critical-centres-on-the-standard-cantor-binary-tree.md), equation (7) and Lemma 2, equation (8), proved in its appendix. Its planar construction gives a nonexpansive retraction $P:\mathbb R^2\to K$ and, for feasible data, maps $T_D:K\to S_D$ with

$$
 T_D(s)=s\quad(s\in F_D),\qquad
 \|T_D(z)-T_{D'}(z')\|\le\max\{\|z-z'\|,100d(D,D')\}.
 \tag{2}
$$

Here $d$ is the maximum of the two label distances, the radius difference in absolute value and the Hausdorff distance of the cluster sets. We compare two nonempty cluster sets or two empty ones, using zero for the latter distance. This local statement uses no tree structure.

For each $x$ and $0<\epsilon\le1$, one neighbourhood $U$ of $x$ gives

$$
 \|T_{D_y}(z)-s\|\le\max\{\|z-s\|,100\epsilon\}
 \quad(y\in U\setminus\{x\},\ s\in S_{D_x},\ z\in K).
 \tag{3}
$$

Indeed, at a nonisolated $x$ some punctured neighbourhood has its label closure inside the open $\epsilon$-neighbourhood of $C_p(x)$. Otherwise the intersections of these closures with the compact complement would have the finite intersection property. The punctured open set is itself a neighbourhood of each such $y$, so this same closure contains $A_{D_y}$. Consequently $S_{D_x}\subseteq F_{D_y(p,r+\epsilon)}$. Compare the two radii at $y$ in (2), using the fixed point $s$ at the larger radius. This proves (3). The larger radius is at most two and enters only this estimate. At an isolated $x$ take $U=\{x\}$.

## 4. Extending the two axes

At the critical radius $r_p$ choose

$$
 w=T_{D_o}(0),\qquad u_i=T_{D_{x_i}}(w),\qquad v_j=T_{D_{y_j}}(w),
 \qquad u_{\infty_I}=v_{\infty_J}=w.
$$

Apply (3) at $o$ with $s=z=w$. Both $u_i$ and $v_j$ tend to $w$ along their respective cofinite filters. Thus the function

$$
 g(a,b)=P(u_a+v_b-w)\qquad ((a,b)\in L)
$$

is continuous and agrees with the chosen values on the two axes, including the corner. Define

$$
 f_p(x)=
 \begin{cases}
 g(x),&x\in L\setminus(I\times J),\\
 T_{D_x}(g(x)),&x\in I\times J .
 \end{cases}
 \tag{4}
$$

Both cases give $f_p(x)\in S_{D_x}$. Every grid point is isolated. At any other $x$, use $s=f_p(x)=g(x)$ in (3). For grid points $y$ in the resulting neighbourhood take $z=g(y)$. On the axes use (4) directly. Together these give

$$
 \|f_p(y)-f_p(x)\|\le\max\{\|g(y)-g(x)\|,100\epsilon\}.
 \tag{5}
$$

At $x_i$, the first term for $y=(i,j)$ is at most $\|v_j-w\|$ by nonexpansiveness of $P$. At $y_j$ it is at most $\|u_i-w\|$ along column $j$. At $o$ it is at most $\|u_a-w\|+\|v_b-w\|$ for $y=(a,b)$. Shrinking the neighbourhood in (5) to a rectangle
$(I^+\setminus I_0)\times(J^+\setminus J_0)$ with $I_0,J_0$ finite makes both summands at most $\epsilon$ throughout that rectangle. This proves continuity at the corner uniformly over the remaining rows and columns, and completes the continuity proof.

**Dependence on the prescription.** Let $\delta=\delta(p,p')$. At fixed $x$, matching labels at the same points and signs bounds the Hausdorff distance of their closures in each punctured neighbourhood by $\delta$. For each cluster value of $p$ the corresponding closures for $p'$ meet its closed $\delta$-ball. Compactness and directed intersection give the same bound on the cluster sets, in both directions. At an isolated point both cluster sets are empty. Keeping each realized pair and increasing the radius by $\delta$ preserves the constraints for the new data, so $|r_p-r_{p'}|\le\delta$ by symmetry.

Thus (2) bounds the changes of $w$, every $u_a$ and every $v_b$ by $100\delta$ each. The triangle inequality and nonexpansiveness of $P$ give $\|g-g'\|_\infty\le300\delta$. On the grid (2) then bounds the change by $\max(300\delta,100\delta)$. This proves (1).

## 5. Why the radius is attained

We use the fully split state space of [the companion note, §5](01-lipschitz-critical-centres-over-compact-metrizable-bases.md). The realization argument there applies to any compact Hausdorff base once a continuous feasible centre has been constructed. We recall the two bounds.

A tip evaluation over $y\ne x$ tends to the central evaluation over $x$ as $y\to x$, with either sign. Each $a\in C_p(x)$ is obtained along such a net by directing pairs of neighbourhoods of $x$ and $a$. Thus a continuous affine approximant of tip error $t$ has its centre in $S_{D_x(p,t)}$ for every $x$, which forces $t\ge r_p$.

Conversely, minimize $\|h_x\|$ subject to $f_p(x)\pm h_x\in E_{D_x}^\pm$. These choices exist by compactness and (4). Put
$b_x=\max_{\sigma=\pm}(\|f_p(x)-p_x^\sigma\|-r_p)_+$.
The control of nearby labels used to prove (3) and continuity of $f_p$ make $b_y$ arbitrarily small near each $x$ with $y\ne x$. A finite subcover leaves only finitely many exceptions at each positive threshold. The disc estimate in §5 of the companion note gives

$$
 \|h_x\|\le\max\{b_x,\sqrt{2\sqrt2\,b_x+2b_x^2}\}.
$$

Hence $h\in c_0(L)$ on the discrete index set. Assigning $f_p$ on the central layer and $f_p\pm h$ on the tips gives continuous coordinates satisfying the midpoint identity. Evaluation of these coordinates by states yields a continuous affine map into $K$, since positive unital functionals preserve every supporting half-plane inequality of the disc. The map attains $r_p$.

The estimate $300$ concerns only the centres. The argument leaves open the best constant for this product, Lipschitz selection of the realized tips or affine maps, and whether every compact Hausdorff base admits a finite Lipschitz centre rule.
