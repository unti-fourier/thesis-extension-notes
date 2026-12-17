# Lipschitz selection of critical centres on finite products of one-point compactifications

*Research note · Work in progress · 17 December 2026*

The finite-product argument has been independently checked on paper. It has not been peer reviewed or verified in Lean. Priority is undetermined.

## 1. Result and relation to the earlier cases

Let $I_1,\ldots,I_n$ be arbitrary discrete sets and put

$$
 I_i^+=I_i\sqcup\{\infty_i\},\qquad
 L=\prod_{i=1}^n I_i^+ .
$$

Points of $I_i$ are isolated. A neighbourhood base at $\infty_i$ consists of the sets $I_i^+\setminus F$ with $F\subseteq I_i$ finite. This gives the usual one-point compactification for infinite $I_i$. We treat finite factors separately in §5. The base $L$ is compact Hausdorff.

At every $x\in L$ the fully split Stacey model has two tips. Prescribe arbitrary values $p_x^+,p_x^-$ in the closed Euclidean unit disc $K$. We impose no continuity or measurability on the prescription. Throughout, planar errors and distances use the maximum norm,

$$
 K=\{z\in\mathbb R^2:\|z\|_2\le1\},\qquad
 \|z\|=\max\{|z_1|,|z_2|\},\qquad B=[-1,1]^2 .
$$

The centre at $x$ of a continuous affine approximant is the midpoint of its two realized tip values over $x$. Section 6 specifies the state space and the error.

**Theorem.** Let $m$ be the number of infinite factors. There is a single rule $p\mapsto f_p\in C(L,K)$ such that, for each $p$, some continuous affine map into $K$ has centre $f_p$ and attains the minimum uniform tip error $r_p$ for that prescription. The rule satisfies

$$
 \begin{aligned}
 \|f_p-f_{p'}\|_\infty&\le100\,a_m\,\delta(p,p'),&
 \delta(p,p')&=\sup_{x\in L,\,\sigma=\pm}\|p_x^\sigma-{p'}_x^\sigma\|,\\
 a_0&=1,&
 a_k&=\sum_{j=0}^{k-1}\binom{k}{j}a_j\quad(k\ge1).
 \end{aligned}
 \tag{1}
$$

The bound is independent of the cardinalities of the infinite factors. For one, two and three infinite factors it gives $100$, $300$ and $1300$, respectively. The quantitative conclusion concerns only the choice of centres.

The [note on compact metrizable bases](01-lipschitz-critical-centres-over-compact-metrizable-bases.md), Theorem 1, gives $100$ on compact metrizable bases and, more generally, on monotonically normal compact Hausdorff bases. That proof uses a common nonexpansive scalar insertion operator. The [two-factor note](01-lipschitz-critical-centres-on-a-product-without-monotone-normality.md), §§2–4, treats a countably infinite $I$ and an uncountable $J$. It shows that $I^+\times J^+$ fails monotone normality and obtains $300$ by extending from the two axes.

Here inclusion–exclusion extends the values on all proper faces of each successive product face. The construction uses **one radius for the full product and the cluster sets computed in the full product**. It requires no scalar insertion operator.

## 2. Local constraints and one extension step

For open neighbourhoods $U$ of $x$ in $L$, define

$$
 C_p(x)=\bigcap_{U\ni x}
 \overline{\{p_y^\sigma:y\in U\setminus\{x\},\ \sigma=\pm\}}^{\,K}.
$$

This compact set is empty at isolated points and nonempty elsewhere by compactness. For $D=D_x(p,t)=(p_x^+,p_x^-,C_p(x),t)$, $0\le t\le2$, put

$$
 \begin{aligned}
 E_D^\sigma&=K\cap(p_x^\sigma+tB),&
 S_D&=\tfrac12(E_D^++E_D^-)\cap\bigcap_{b\in C_p(x)}(b+tB),\\
 A_D&=C_p(x)\cup\{p_x^+,p_x^-\},&
 F_D&=K\cap\bigcap_{b\in A_D}(b+tB).
 \end{aligned}
$$

An empty intersection of boxes means the whole plane. The set $S_D$ consists of admissible midpoints subject to the cluster constraints. A point of $F_D\subseteq S_D$ can serve as the value of both realized tips. Call $D$ feasible if $S_D$ is nonempty. Define

$$
 r_p=\sup_{x\in L}\min\{t\in[0,1]:S_{D_x(p,t)}\ne\varnothing\},
 \qquad D_x=D_x(p,r_p).
$$

The zero pair works at radius one. For fixed $x$ the admissible pairs and radii, including the cluster constraints on the midpoint, form a closed subset of $K^2\times[0,1]$. Thus each local minimum exists. Monotonicity gives feasibility at $r_p$ everywhere.

**Planar input.** We use equation (7) and Lemma 2, equation (8), of the [binary-tree note](01-lipschitz-critical-centres-on-the-standard-cantor-binary-tree.md). The proof of the lemma is in its appendix. The input involves only planar data. Fix a nonexpansive retraction $P:\mathbb R^2\to K$ and a common family of maps $T_D:K\to S_D$ for feasible data, with

$$
 T_D(s)=s\quad(s\in F_D),\qquad
 \|T_D(z)-T_{D'}(z')\|\le
 \max\{\|z-z'\|,100\,d(D,D')\}.
 \tag{2}
$$

Here $d$ is the maximum of the two label distances, the absolute difference of radii and the Hausdorff distance between cluster sets. We compare two nonempty cluster sets or two empty ones, taking the last term to be zero in the latter case.

**Changing the prescription at a fixed point.** Write $\delta=\delta(p,p')$. On each punctured neighbourhood, matching the same points and signs moves each label by at most $\delta$. For $b\in C_p(x)$ the closed $\delta$-ball about $b$ therefore meets the closure of the other labels on every punctured neighbourhood. These intersections have the finite intersection property. Compactness and symmetry give the Hausdorff bound $\delta$ for the two cluster sets. At an isolated point both sets are empty.

The same realized pairs remain feasible for $p'$ at radius $r_p+\delta$ if this is at most one. Otherwise use the zero pair at radius one. Reversing the prescriptions gives

$$
 |r_p-r_{p'}|\le\delta,\qquad
 d\bigl(D_x(p,r_p),D_x(p',r_{p'})\bigr)\le\delta .
$$

**Moving the base point for a fixed prescription.** For every $x$ and $0<\epsilon\le1$, a single open neighbourhood $U$ of $x$ gives

$$
 \|T_{D_y}(z)-s\|\le\max\{\|z-s\|,100\epsilon\}
 \quad(y\in U\setminus\{x\},\ s\in S_{D_x},\ z\in K).
 \tag{3}
$$

At a nonisolated $x$ some punctured neighbourhood has its label closure inside the open $\epsilon$-neighbourhood of $C_p(x)$. Otherwise the intersections of those closures with the compact complement would have the finite intersection property, contradicting the definition of $C_p(x)$. The punctured open set is a neighbourhood of each of its points $y$, so its label closure contains all of $A_{D_y}$. Hence $s\in F_{D_y(p,r_p+\epsilon)}$. Apply (2) at $y$ with inputs $z,s$ and radii $r_p,r_p+\epsilon$. The larger radius is at most two and is used only for this estimate. At an isolated $x$ take $U=\{x\}$.

**Extension step.** Let $Y$ be closed in $L$ and $Z$ closed in $Y$. Suppose each point of $Y\setminus Z$ is isolated in $Y$. If $g:Y\to K$ is continuous and $g(x)\in S_{D_x}$ on $Z$, put

$$
 f(x)=
 \begin{cases}
  g(x),&x\in Z,\\
  T_{D_x}(g(x)),&x\in Y\setminus Z .
 \end{cases}
 \tag{4}
$$

This gives a continuous feasible centre on $Y$. Indeed, for $x\in Z$, use $s=g(x)$ in (3). On $Z$ use the definition directly. Together they give

$$
 \|f(y)-f(x)\|\le\max\{\|g(y)-g(x)\|,100\epsilon\}
 \qquad(y\in U\cap Y).
 \tag{5}
$$

Take $\epsilon$ arbitrarily small and use continuity of $g$. New points need only be isolated in $Y$. Their cluster sets in $L$ may be nonempty. For two prescriptions and corresponding inputs $g,g'$, (2) gives

$$
 \|f-f'\|_\infty\le\max\{\|g-g'\|_\infty,100\delta\}.
$$

Old values are retained exactly. This is why (2) needs to fix only $F_D$.

## 3. Three infinite factors

Write $o$ for the corner with all coordinates at infinity. For an index set $A$, the face $L_A$ has all coordinates outside $A$ fixed at infinity. Write $\pi_A$ for the projection that makes this replacement. In sums we pull each face function back by its own projection.

At the corner take $w=T_{D_o}(0)$. On axis $i$ apply (4) to the constant input $w$ with $Z=\{o\}$ and denote the result by $u_i$. On the $ij$-face,

$$
 g_{ij}=P(u_i+u_j-w)
$$

agrees with both axes. Apply (4) with their union as $Z$ to get $v_{ij}$. In particular, $v_{ij}=u_i$ wherever $x_j=\infty_j$. We use the actual corrected values of $v_{ij}$ in the next step.

The vector for the full product is

$$
 \begin{aligned}
 H_{123}
 &=w+\sum_{i=1}^3(u_i-w)+\sum_{i<j}(v_{ij}-u_i-u_j+w)\\
 &=v_{12}+v_{13}+v_{23}-u_1-u_2-u_3+w .
 \end{aligned}
 \tag{6}
$$

When $x_3=\infty_3$, we have $v_{13}=u_1$, $v_{23}=u_2$ and $u_3=w$. Thus $H_{123}=v_{12}$. The other two faces give the corresponding identities, including their common axes and corner. Consequently $P(H_{123})$ preserves all three faces. Apply (4) with their union as $Z$.

The corner and each axis have Lipschitz bound $100$, and each two-coordinate face has bound $300$. Equation (6) gives $3\cdot300+3\cdot100+100=1300$. The maximum in the extension estimate leaves this bound unchanged.

**Why the data must come from the whole product.** Put both labels equal to $(1,0)$ at points with all three coordinates in the discrete sets, and both equal to zero elsewhere. Every neighbourhood of $o$ contains points of both types distinct from $o$. Hence $C_p(o)$ contains zero and $(1,0)$, forcing $r_p\ge1/2$. Taking both realized tips equal to $(1/2,0)$ everywhere gives equality. Each proper face considered separately has minimum error zero and forces centre zero at the corner. That corner value violates the full cluster constraint even at radius $1/2$.

## 4. Inclusion–exclusion for any finite number of infinite factors

Assume first that all $m\ge1$ factors are infinite. Write $[m]=\{1,\ldots,m\}$. For $A\subseteq[m]$ put

$$
 L_A=\{x\in L:x_i=\infty_i\text{ for }i\notin A\},\qquad
 \partial L_A=\bigcup_{i\in A}L_{A\setminus\{i\}},\qquad
 G_A=L_A\setminus\partial L_A .
$$

Here $\partial L_A$ denotes the union of the proper coordinate faces. Both $L_A$ and $\partial L_A$ are closed. Each point of $G_A$ is isolated in $L_A$ because we can fix the discrete values of all the finitely many free coordinates. The continuous projections satisfy $\pi_A\pi_R=\pi_{A\cap R}$.

Start with $f_\varnothing(o)=w$. Suppose $|A|=k\ge1$ and continuous feasible centres $f_R$ on every proper face $L_R$ of $L_A$ have already been chosen compatibly under restriction. For $x\in L_A$ set

$$
 H_A(x)=\sum_{R\subsetneq A}(-1)^{k-1-|R|}f_R(\pi_R x),
 \qquad g_A=P\circ H_A .
 \tag{7}
$$

Both maps are continuous. For $x\in\partial L_A$ choose $i\in A$ with $x_i=\infty_i$. Pair every $R\subsetneq A\setminus\{i\}$ with $R\cup\{i\}$. The projected points agree, compatibility gives equal values, and the signs are opposite. The only unpaired term is $+f_{A\setminus\{i\}}(x)$. This value lies in $K$, so $P$ fixes it. If several coordinates are at infinity, each choice of $i$ yields the common value on the smaller face.

Apply (4) with $Y=L_A$, $Z=\partial L_A$ and $g=g_A$ to obtain $f_A$. This preserves every earlier face. For distinct $A,A'$ of size $k$, the faces $L_A$ and $L_{A'}$ meet in $L_{A\cap A'}$, where the values were already fixed. Thus the order within each stage is immaterial. The finite closed pasting lemma gives continuity on $\bigcup_{|A|\le k}L_A$. No commutation property of the nonlinear maps $T_D$ and $P$ is used.

**Finite exceptions for the mixed differences.** For $A\ne\varnothing$ the corrected values give

$$
 \Delta_A(x)=\sum_{R\subseteq A}(-1)^{|A|-|R|}f_R(\pi_R x)
             =f_A(x)-H_A(x)\qquad(x\in L_A).
$$

This continuous function vanishes on $\partial L_A$. For every $\tau>0$ the set

$$
 \{x\in L_A:\|\Delta_A(x)\|\ge\tau\}
$$

is closed in compact $L_A$ and contained in the discrete subspace $G_A$. It is therefore finite. In other words, $\Delta_A|_{G_A}\in c_0(G_A)$, with a single finite exceptional set for the entire stratum. Likewise, (5) holds on one product neighbourhood obtained by fixing the discrete coordinates of the old point and omitting finitely many values in each remaining coordinate. This controls simultaneous approaches along several coordinates.

**Dependence on the prescription.** The corner satisfies the initial bound by (2). Suppose $\|f_R-f'_R\|_\infty\le100a_j\delta$ whenever $|R|=j<k$. Compare at the same projected points in (7). Nonexpansiveness of $P$ and the triangle inequality give

$$
 \|g_A-g'_A\|_\infty
 \le100\delta\sum_{j=0}^{k-1}\binom{k}{j}a_j
 =100a_k\delta .
$$

Since $a_k\ge1$, (4) preserves this bound. Induction yields (1) for $f_p=f_{[m]}$.

**Counting the terms.** The numbers $a_k$ count ordered partitions of a labelled $k$-element set into nonempty blocks, with one partition of the empty set. For $k>0$, the first block is determined by choosing the $j<k$ elements outside it. Those elements admit $a_j$ ordered partitions. Summing over $j$ gives exactly (1). Thus these are the ordered Bell numbers, also called Fubini numbers. For the formal exponential generating function $A(z)=\sum_{k\ge0}a_k z^k/k!$, the recurrence gives

$$
 A(z)-1=(e^z-1)A(z),\qquad A(z)=\frac{1}{2-e^z}.
$$

In particular $a_1,a_2,a_3,a_4$ are $1,3,13,75$. This count describes the upper bound produced by the construction.

## 5. Finite factors

For finite $I_i$ the added point is isolated as well. An empty $I_i$ gives a singleton factor. The same argument works if a nonempty finite discrete space is used unchanged. Fixing the values of all finite coordinates partitions $L$ into finitely many clopen pieces. On each piece use §4 with the same global radius $r_p$ and the local data inherited from $L$. Taking the maximum of the uniform norms on the pieces incurs no loss, so only $m$ enters (1). If $m=0$, all points are isolated, the radius is zero and the midpoint of the prescribed pair gives bound one.

## 6. Attainment at the true critical radius

We give the realization argument of [the compact metrizable case, §5](01-lipschitz-critical-centres-over-compact-metrizable-bases.md). Once we have a continuous feasible centre, the argument applies to any compact Hausdorff base.

Let $\widehat L=L\times\{0,+1,-1\}$. Both tips over every point are isolated. A basic neighbourhood of $(x,0)$ is

$$
 \{(x,0)\}\cup\bigl((U\setminus\{x\})\times\{0,+1,-1\}\bigr)
 \qquad(U\text{ open in }L,\ x\in U).
$$

Use the real function system and its weak-star state space

$$
 \begin{aligned}
 E&=\{u\in C(\widehat L,\mathbb R):2u(x,0)=u(x,+1)+u(x,-1)\text{ for all }x\},\\
 \mathcal S&=\{\omega\in E^\ast:\omega\ge0,\ \omega(1)=1\}.
 \end{aligned}
$$

Write $j_0(x),j_+(x),j_-(x)$ for the evaluation states. The identity $2j_0=j_++j_-$ makes $A\circ j_0$ the centre of a continuous affine map $A:\mathcal S\to K$. We prove

$$
 r_p=\min_{A:\mathcal S\to K\ \mathrm{continuous\ affine}}
 \ \sup_{x\in L,\,\sigma=\pm}\|A(j_\sigma(x))-p_x^\sigma\|.
$$

**Lower bound.** Suppose the uniform tip error of $A$ is $t$. Its realized tips over $x$ lie in $E_{D_x(p,t)}^\pm$. For any $b\in C_p(x)$, direct pairs of neighbourhoods of $x$ and $b$ by reverse inclusion. Choose $y\ne x$ in the first neighbourhood and a sign with $p_y^\sigma$ in the second. Along this net $p_y^\sigma\to b$ and $j_\sigma(y)\to j_0(x)$. Continuity gives $\|A(j_0(x))-b\|\le t$. Thus the midpoint belongs to $S_{D_x(p,t)}$ at every $x$. This yields $r_p\le t$ for $t\le1$, and for $t>1$ use $r_p\le1$.

**Realizing the selected centre.** Write $f=f_p$ and $r=r_p$. At each point set $z=f(x)$ and choose a half-difference $h_x$ minimizing $\|h_x\|$ subject to

$$
 z+h_x\in E_{D_x}^+,\qquad z-h_x\in E_{D_x}^- .
$$

The constraint set is compact and nonempty by feasibility of $z$. Put

$$
 b_x=\max_{\sigma=\pm}(\|f(x)-p_x^\sigma\|-r)_+,\qquad u_+=\max\{u,0\}.
$$

For every $\tau>0$ take $0<\epsilon<\min\{1,\tau/2\}$. The label estimate used in (3) gives $\|f(x)-p_y^\sigma\|\le r+\epsilon$ for both signs on a punctured neighbourhood of $x$. Shrink it by continuity of $f$ to get $b_y<\tau$ there. A finite subcover by the corresponding unpunctured neighbourhoods leaves only their finitely many centres as possible exceptions.

For the disc estimate, let $k$ be the coordinatewise clipping of zero to the box

$$
 J=(p_x^+-z+rB)\cap(z-p_x^-+rB).
$$

This box contains $h_x$. In each coordinate the distance from zero to the intersection of two overlapping intervals is the larger of the two distances. Hence $\|k\|\le b_x$. If $z\pm k$ both lie in $K$, minimality gives $\|h_x\|\le b_x$. Otherwise, expanding the squared Euclidean norm for the offending sign and averaging the squared norms of $z\pm h_x$ gives

$$
 \|h_x\|_2^2\le1-\|z\|_2^2
 \le2\|z\|_2\|k\|_2+\|k\|_2^2
 \le2\sqrt2\,b_x+2b_x^2 .
$$

Consequently

$$
 \|h_x\|\le\max\{b_x,\sqrt{2\sqrt2\,b_x+2b_x^2}\}.
$$

Thus $h\in c_0(L_{\mathrm d})$, where $L_{\mathrm d}$ is the entire base regarded as a discrete index set. This finite-exception conclusion for the tip corrections is separate from the one for the mixed differences in §4.

Place $f(x)$ on the central layer and $f(x)\pm h_x$ on the tips. At each central point the neighbourhoods already omit its own tips, and we can exclude the finitely many other exceptional fibres for any positive threshold. Continuity of $f$ then gives two continuous coordinate functions $u_1,u_2$ satisfying the midpoint identity. Evaluating them gives a continuous affine map

$$
 A_p(\omega)=(\omega(u_1),\omega(u_2)).
$$

It takes values in $K$ because every supporting inequality $\theta_1u_1+\theta_2u_2\le1$ for a Euclidean unit vector $\theta$ is preserved by a positive unital functional. Its centre is $f_p$ and its tip error is at most $r_p$. The lower bound proves equality.

**Scope.** The optimal constants and the existence of a bound uniform in the number of factors remain open here. The growth of $a_m$ alone provides no lower bound for other selection rules. We obtain no Lipschitz selection of realized tips or of the full affine maps. For infinitely many infinite factors, the faces with only finitely many free coordinates cover only a dense subset. Estimate (1) alone gives no continuous extension from that subset to the entire product.
