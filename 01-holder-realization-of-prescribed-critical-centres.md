# Hölder realization of prescribed critical centres on fully split Stacey spaces

*Research note · Work in progress · 17 December 2026*

**Abstract.** Suppose a continuous admissible centre has been chosen at the minimum uniform tip error for each prescription of disc-valued data. We construct the two realized tips over every point and a best continuous affine approximant with that exact centre. A Lipschitz choice of centres gives a $1/2$-Hölder choice of approximants in the uniform norm. The exponent is sharp under the requirement of preserving one common prescribed centre, even on two convergent sequences with their limits. The same example admits a $1$-Lipschitz realization if the centre may be chosen afresh.

**Status.** The proof and the sharpness example have received an independent written check. The results have not been verified in Lean. The note has not been peer reviewed. Priority is undetermined.

## 1. The problem and the estimate

Let $X$ be a nonempty compact Hausdorff space. Put

$$
 K=\{z\in\mathbb R^2:\|z\|_2\le1\},\qquad
 \|z\|=\max\{|z_1|,|z_2|\},\qquad B=[-1,1]^2.
$$

The target is the Euclidean disc. We measure all errors and Hausdorff distances in the maximum norm and write $\|\cdot\|_\infty$ for the corresponding uniform norm on maps. A prescription $p$ assigns arbitrary labels $p_x^\pm\in K$ to the two tips over each $x\in X$. There is no regularity or measurability assumption on these labels. Write

$$
 \delta(p,p')=\sup_{x\in X,\,\sigma=\pm}\|p_x^\sigma-{p'}_x^\sigma\|.
$$

Use the punctured cluster set

$$
 C_p(x)=\bigcap_{U\ni x}
 \overline{\{p_y^\sigma:y\in U\setminus\{x\},\ \sigma=\pm\}}^{\,K},
$$

where $U$ ranges over open neighbourhoods in $X$. Define

$$
 \begin{aligned}
 E_{p,x}^\sigma(r)&=K\cap(p_x^\sigma+rB),\\
 S_{p,x}(r)&=\tfrac12\bigl(E_{p,x}^+(r)+E_{p,x}^-(r)\bigr)
             \cap\bigcap_{a\in C_p(x)}(a+rB),\\
 r_p&=\sup_{x\in X}\min\{r\in[0,1]:S_{p,x}(r)\ne\varnothing\}.
 \end{aligned}
 \tag{1}
$$

An empty intersection of boxes means the whole plane. The local minimum exists by compactness of the closed set of feasible tip pairs and radii in $K^2\times[0,1]$. The zero pair works at radius one.

A **prescribed critical centre** for $p$ is a continuous function $f:X\to K$ with $f(x)\in S_{p,x}(r_p)$ everywhere. We work with pairs $(p,f)$ satisfying this condition. Existence of such an $f$ is an input. For example, [*Lipschitz selection of critical centres over compact metrizable bases*](01-lipschitz-critical-centres-over-compact-metrizable-bases.md), Theorem 1, supplies a $100$-Lipschitz centre rule on every nonempty compact metrizable base. We recall the neighbourhood argument of Lemma 3 in §2 of that note and its state-space construction from §5.

In the fully split state space $\mathcal S$ of §4, write $j_0(x),j_+(x),j_-(x)$ for the central and two tip evaluations. For a continuous affine map $A:\mathcal S\to K$, the centre is $A\circ j_0$ and its uniform tip error is

$$
 \mathcal E_p(A)=\sup_{x\in X,\,\sigma=\pm}\|A(j_\sigma(x))-p_x^\sigma\|.
$$

**Theorem 1.** There is a single rule $(p,f)\mapsto A_{p,f}$ giving continuous affine maps into $K$ with

$$
 A_{p,f}\circ j_0=f,\qquad
 \mathcal E_p(A_{p,f})=\min_A\mathcal E_p(A)=r_p.
$$

For two admissible inputs let

$$
 \delta=\delta(p,p'),\quad \alpha=\|f-f'\|_\infty,\quad
 \rho=|r_p-r_{p'}|,\quad D=\delta+\rho+2\alpha .
$$

Write $a_{p,f,x}^\sigma=A_{p,f}(j_\sigma(x))$ for the realized tips. Then

$$
 \begin{aligned}
 \|A_{p,f}-A_{p',f'}\|_\infty
 &=\sup_{x,\sigma}\|a_{p,f,x}^\sigma-a_{p',f',x}^\sigma\|\\
 &\le D+\sqrt{2\sqrt2\,D+2D^2}.
 \end{aligned}
 \tag{2}
$$

In particular, suppose a centre rule on a family of prescriptions satisfies
$\|f_p-f_{p'}\|_\infty\le C\delta(p,p')$. Put $L=2(C+1)$ and $A_p=A_{p,f_p}$. Then

$$
 \boxed{\displaystyle
 \|A_p-A_{p'}\|_\infty
 \le\left(\sqrt2\,L+\sqrt{2\sqrt2\,L+4L^2}\right)
       \sqrt{\delta(p,p')}.}
 \tag{3}
$$

The exponent in (3) is sharp for the general problem of preserving a common prescribed admissible centre. Section 5 gives a family with $C=0$ on which every centre-preserving rule fails to be Hölder of any exponent greater than $1/2$.

The Lipschitz hypothesis on the centre rule is the input that gives (3) in terms of the prescription distance alone. Continuity of each $f_p$ in the base variable gives no such control across prescriptions. In fact, evaluation at the central states always gives $\|f-f'\|_\infty\le\|A_{p,f}-A_{p',f'}\|_\infty$.

## 2. A canonical half-difference in the plane

Fix a single fibre. Let $z\in K$ be its required centre, $p^\pm\in K$ its labels and $r\ge0$ its error allowance. The two realized tips must have the form $a^\pm=z\pm h$. The permissible half-differences form the set

$$
 \begin{aligned}
 J&=(p^+-z+rB)\cap(z-p^-+rB),\\
 H&=J\cap(K-z)\cap(z-K).
 \end{aligned}
 \tag{4}
$$

Assume $H\ne\varnothing$. It is compact and convex. Write $\pi_k$ for the $k$-th coordinate projection and
$\operatorname{clip}_{[l,u]}(t)=\min\{u,\max\{l,t\}\}$. Define

$$
 h_k=\operatorname{clip}_{\pi_k H}(0)\qquad(k=1,2).
 \tag{5}
$$

The intervals in (5) are projections of the entire feasible set, including both disc constraints.

**Lemma 2.** The vector $h=(h_1,h_2)$ belongs to $H$. For every $u\in H$ it satisfies $|h_k|\le|u_k|$ for both $k$. In particular, it minimizes the maximum norm on $H$.

*Proof.* Each $\pi_k H$ is a nonempty closed interval, possibly a singleton. The coordinate inequalities follow from clipping. Each $h_k$ belongs to $\pi_k H\subseteq\pi_k J$. Since $J$ is a box, $h\in J$. For any $u\in H$,

$$
 \|z\|_2^2+\|h\|_2^2
 \le\|z\|_2^2+\|u\|_2^2
 =\tfrac12\bigl(\|z+u\|_2^2+\|z-u\|_2^2\bigr)\le1 .
 \tag{6}
$$

Suppose $\|z+\sigma h\|_2>1$ for a sign $\sigma\in\{+1,-1\}$. By (6), $\sigma z_i h_i>0$ for some coordinate $i$. In particular $h_i\ne0$. The interval $\pi_i H$ lies on one side of zero, and every $u_i$ in it has the sign of $h_i$ and magnitude at least $|h_i|$. Thus

$$
 |z_i+\sigma u_i|\ge|z_i+\sigma h_i|\qquad(u\in H).
$$

There is only one remaining coordinate $j$. Choose $u\in H$ with $u_j=h_j$, which is possible by (5). The two coordinate comparisons give $\|z+\sigma u\|_2\ge\|z+\sigma h\|_2>1$, a contradiction. This proves both disc constraints. $\square$

The use of a single remaining coordinate is specific to the planar argument. Formula (5) removes any choice among possible maximum-norm minimizers.

## 3. Stability of the fibre construction

Consider two feasible sets $H,H'$ as in (4). In this section use the local differences

$$
 \alpha=\|z-z'\|,\qquad
 \delta=\max_{\sigma=\pm}\|p^\sigma-{p'}^\sigma\|,\qquad
 \rho=|r-r'|.
$$

Put $E=\alpha+\delta+\rho$, $D=E+\alpha$ and $\eta=2\sqrt2\,D+2D^2$.

**Lemma 3.** With Hausdorff distance measured in the maximum norm,

$$
 d_H(H,H')\le E+\sqrt\eta,\qquad
 \|h-h'\|\le E+\sqrt\eta,\qquad
 \max_{\sigma=\pm}\|a^\sigma-{a'}^\sigma\|\le D+\sqrt\eta .
 \tag{7}
$$

*Proof.* Fix $u\in H$. Each coordinate interval of $J$ has lower endpoint equal to a maximum of two lower bounds and upper endpoint equal to a minimum of two upper bounds. Each bound changes by at most $E$, so the same is true of each endpoint. Clipping $u$ coordinatewise to $J'$ gives $w$ with $\|u-w\|\le E$. For either sign,

$$
 \|z'\pm w\|_2\le\|z\pm u\|_2+\sqrt2\,D\le1+\sqrt2\,D .
$$

Thus both squared Euclidean norms are at most $1+\eta$.

Take any $v\in H'$ and put $q=\|w-v\|_2^2$. If $q\le\eta$, then $v$ is within maximum-norm distance $\sqrt\eta$ of $w$. This includes $q=\eta=0$.

If $q>\eta$, put $t=\eta/q$ and $w_t=(1-t)w+tv$. This point belongs to $J'$ by convexity. The squared Euclidean norm identity gives, for both signs with the same $t$,

$$
 \begin{aligned}
 \|z'\pm w_t\|_2^2
 &=(1-t)\|z'\pm w\|_2^2+t\|z'\pm v\|_2^2-t(1-t)q\\
 &\le1+(1-t)(\eta-tq)=1 .
 \end{aligned}
$$

Hence $w_t\in H'$ and
$\|w_t-w\|\le t\sqrt q=\eta/\sqrt q\le\sqrt\eta$.
Both cases give $\operatorname{dist}(u,H')\le E+\sqrt\eta$. Interchange the two inputs to obtain the Hausdorff estimate.

Coordinate projection is nonexpansive for Hausdorff distance. For closed bounded intervals this distance is the maximum of the endpoint differences, and clipping zero is nonexpansive in those endpoints. Equation (5) now gives the second estimate in (7). Adding the displacement of the centre gives the third. $\square$

## 4. From individual fibres to the whole state space

### The split space and the lower bound

Give $\widehat X=X\times\{0,+1,-1\}$ the fully split topology. Each tip $(x,\pm1)$ is isolated, and a basic neighbourhood of $(x,0)$ is

$$
 \{(x,0)\}\cup\bigl((U\setminus\{x\})\times\{0,+1,-1\}\bigr)
 \qquad(U\text{ open in }X,\ x\in U).
$$

This is a compact Hausdorff space. Distinct fibres can be separated in the base, and the two tips over $x$ are excluded from the displayed neighbourhood. A finite collection of basic neighbourhoods covering the compact central layer leaves at most finitely many tips uncovered.

Use the real function system and its weak-star state space

$$
 \begin{aligned}
 \mathcal V&=\{u\in C(\widehat X,\mathbb R):
      2u(x,0)=u(x,+1)+u(x,-1)\text{ for all }x\},\\
 \mathcal S&=\{\omega\in\mathcal V^\ast:\omega\ge0,\ \omega(1)=1\}.
 \end{aligned}
$$

The evaluation states satisfy $2j_0(x)=j_+(x)+j_-(x)$. For any continuous affine $A:\mathcal S\to K$ of tip error $t$, its centre $A(j_0(x))$ is the midpoint of a pair in $E_{p,x}^+(t)\times E_{p,x}^-(t)$.

For $a\in C_p(x)$, direct pairs of neighbourhoods of $x$ and $a$ by reverse inclusion. Choose $y\ne x$ in the first neighbourhood and a sign whose label is in the second. Along this net $p_y^\sigma\to a$ and $j_\sigma(y)\to j_0(x)$. Hence $\|A(j_0(x))-a\|\le t$. This gives all cluster constraints in (1), so $r_p\le t$ when $t\le1$. For $t>1$ use $r_p\le1$.

### Vanishing half-differences

Fix an admissible pair $(p,f)$. At every $x$ use $z=f(x)$ and $r=r_p$ in (4). The midpoint condition in (1) makes $H$ nonempty. Formula (5) gives $h_x$ and hence $a_{p,f,x}^\pm=f(x)\pm h_x$. Define

$$
 d_x=\max_{\sigma=\pm}\bigl(\|f(x)-p_x^\sigma\|-r_p\bigr)_+,
 \qquad s_+=\max\{s,0\}.
$$

For each $\tau>0$ and each $x$ there is a neighbourhood $U_x$ with $d_y<\tau$ for $y\in U_x\setminus\{x\}$. At an isolated point take $U_x=\{x\}$. Otherwise, the closures of the labels on punctured neighbourhoods are nonempty compact subsets of $K$ directed downwards, with intersection $C_p(x)$. Some such closure lies in the open $\tau/2$-neighbourhood of $C_p(x)$, by compactness. On this punctured neighbourhood each label is within $r_p+\tau/2$ of $f(x)$ by the cluster constraint. Shrink the neighbourhood so that $\|f(y)-f(x)\|<\tau/2$. This gives the assertion.

A finite subcover of $X$ by the unpunctured $U_x$ leaves only their finitely many centres as possible exceptions. Hence $d\in c_0(X_{\mathrm d})$, where the subscript denotes the entire base treated as a discrete index set.

To pass to $h_x$, clip zero coordinatewise to the box $J$ in (4), obtaining $k$. In each coordinate the distance from zero to an intersection of two overlapping intervals is the larger of the two distances. Thus $\|k\|\le d_x$. If $z\pm k$ both lie in $K$, Lemma 2 gives $\|h_x\|\le d_x$. Otherwise, expanding the squared norm for the offending sign and using (6) gives

$$
 \|h_x\|_2^2\le1-\|z\|_2^2
 \le2\|z\|_2\|k\|_2+\|k\|_2^2
 \le2\sqrt2\,d_x+2d_x^2 .
$$

In particular,

$$
 \|h_x\|\le\max\{d_x,\sqrt{2\sqrt2\,d_x+2d_x^2}\},
 \qquad h\in c_0(X_{\mathrm d};\mathbb R^2).
 \tag{8}
$$

This means that $\{x:\|h_x\|\ge\tau\}$ is finite for every $\tau>0$, with no countability assumption on $X$.

### Affine realization and the exact uniform norm

Put $f(x)$ on the central layer and $f(x)\pm h_x$ on the tips. At each central point its own tips are already excluded from basic neighbourhoods. By (8) we can also exclude the finitely many other exceptional fibres at any positive threshold. Continuity of $f$ then gives two continuous coordinates $u_1,u_2$ on $\widehat X$ satisfying the midpoint identity.

Set

$$
 A_{p,f}(\omega)=(\omega(u_1),\omega(u_2)).
$$

This is continuous affine. For every Euclidean unit vector $\theta$, positivity and unitality preserve the pointwise inequality $\theta_1u_1+\theta_2u_2\le1$. Hence the range lies in $K$. The centre is $f$ and the tip error is at most $r_p$. The lower bound proves optimality.

For two inputs, the maximum-norm difference of the realized tips bounds the difference at every central point by the midpoint identity. It therefore bounds each coordinate difference everywhere on $\widehat X$. Applying any state preserves that bound. Conversely, every tip evaluation is a state, so the two suprema in (2) are equal. Lemma 3 applied to each fibre proves the inequality in (2).

Finally, for any two prescriptions in the family, the error of a fixed approximant changes by at most $\delta$. Taking the two minima gives $\rho\le\delta$. With $\alpha\le C\delta$ we have $D\le L\delta$, where $L=2(C+1)$. Since $0\le\delta\le2$,

$$
 \begin{aligned}
 D+\sqrt{2\sqrt2\,D+2D^2}
 &\le L\delta+\sqrt{2\sqrt2\,L\delta+2L^2\delta^2}\\
 &\le\left(\sqrt2\,L+\sqrt{2\sqrt2\,L+4L^2}\right)\sqrt\delta .
 \end{aligned}
$$

This proves (3) with the same constant for the realized tips and the full affine maps.

## 5. Sharpness with one common prescribed centre

Let $\mathbb N=\{1,2,\ldots\}$, let $\mathbb N^+=\mathbb N\sqcup\{\infty\}$ be its one-point compactification and put

$$
 X=\mathbb N^+\times\{0,1\},\qquad
 X_j=\mathbb N^+\times\{j\},\qquad
 r=\tfrac14,\qquad e=(1,0).
$$

The two pieces $X_0,X_1$ are clopen. We fix **one continuous centre $f$ for the entire family**. The first piece fixes the optimal error, and the second forces the displacement of the tips.

On $X_0$ put $p_x^\pm=\pm re$ and $f(x)=0$. Both labels are cluster values at $(\infty,0)$. Their distance is $2r$, so every approximant has tip error at least $r$. Realizing both tips by zero attains this error on $X_0$.

On $X_1$, for $n=1,2,\ldots$, set

$$
 \epsilon_n=\frac{4^{-n}}{16},\qquad
 s_n=\sqrt{2\epsilon_n-\epsilon_n^2},\qquad
 v_n=(1-\epsilon_n,s_n).
 \tag{9}
$$

We have $\|v_n\|_2=1$ and $s_n^2\le s_1^2=127/4096<1/16=r^2$. Define

$$
 f(n,1)=\tfrac12(e+v_n),\qquad f(\infty,1)=e.
$$

This is continuous since $v_n\to e$. Define the reference prescription on $X_1$ by

$$
 p_{(n,1)}^+=(1-r)e,\qquad
 p_{(n,1)}^-=(1-r-\epsilon_n)e,\qquad
 p_{(\infty,1)}^\pm=(1-r)e.
$$

Let $p^{(n)}$ be obtained from $p$ by exchanging only the two labels over $(n,1)$. All labels belong to $K$, and $\delta(p,p^{(n)})=\epsilon_n$.

### Forcing the tips

For the reference prescription, the first coordinates of any two tips over $(n,1)$ realized with error at most $r$ satisfy

$$
 a_1^+\le1,\qquad a_1^-\le1-\epsilon_n.
$$

Their sum must equal $2f_1(n,1)=2-\epsilon_n$. Both upper bounds are attained. The only point of $K$ with first coordinate one is $e$, so the required midpoint forces the ordered pair to be $(e,v_n)$. Under $p^{(n)}$ the same argument forces $(v_n,e)$.

The forced pairs are feasible. The two coordinate errors for $v_n$ against $(1-r-\epsilon_n)e$ are $r$ and $s_n<r$, and the error of $e$ against $(1-r)e$ is $r$. At $(\infty,1)$ use $(e,e)$. The only cluster value there is $(1-r)e$, at distance $r$ from $f(\infty,1)$. The half-differences on $X_1$ are $(e-v_n)/2$ up to sign and tend to zero. On $X_0$ they vanish. Thus the pairs give continuous affine realizations with centre $f$, and the obstruction on $X_0$ makes $r$ the true minimum for every member of the family.

### The lower bound for every rule preserving $f$

Let $A_p$ and $A_{p^{(n)}}$ be any best continuous affine approximants with this prescribed centre. A horizontal label change of size $\epsilon_n$ forces a vertical displacement $s_n$ along the unit circle. Since $s_n\ge\epsilon_n$, evaluation at either exchanged tip gives

$$
 \|A_p-A_{p^{(n)}}\|_\infty
 \ge\|e-v_n\|=s_n .
$$

For every $\gamma>1/2$,

$$
 \frac{s_n}{\delta(p,p^{(n)})^\gamma}
 =\sqrt{2-\epsilon_n}\,\epsilon_n^{1/2-\gamma}
 \longrightarrow\infty.
 \tag{10}
$$

The obstruction applies to every realization at the minimum error that preserves $f$, independently of the clipping rule (5). This proves the sharpness assertion of Theorem 1.

### What changes when the centre may be chosen afresh

Keep the realized tips zero on $X_0$ and use the prescribed labels themselves on $X_1$. Their new midpoint on $X_1$ is $(1-r-\epsilon_n/2)e$ at $(n,1)$ and $(1-r)e$ at the limit. It is continuous and unchanged by the exchanges. The new half-differences have norm $\epsilon_n/2$ at the finite points of $X_1$ and vanish at the limit.

The resulting affine maps still attain the minimum error $r$, forced by $X_0$. For any two members of the family the uniform distance of their realized tips equals the prescription distance. By the norm identity of §4, this is a $1$-Lipschitz realization on the entire family.

## 6. Scope

Theorem 1 gives a quantitative realization of an already supplied admissible centre. Estimate (2) retains the centre difference explicitly. Estimate (3) uses a Lipschitz centre rule to obtain a bound in the prescription distance alone. A centre common to all prescriptions in a family is the case $C=0$.

The example in §5 establishes the sharp exponent for the requirement of preserving a common prescribed centre. It gives no lower bound for the particular centre rules constructed in earlier work. Whether a joint choice of centres and realizing tips can yield Lipschitz best affine approximants for general prescriptions remains open here.
