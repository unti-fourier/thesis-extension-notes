# When row prices determine the optimal common measures of a weighted pair groupoid

**Research in progress (WIP). Unreviewed. Priority unassessed.**

Adding a weight even once can increase the sharp amenability constant. In the family below, all optimal common probabilities retain full support on the recurrent weights. They are unique except at one parameter, where they form a nondegenerate segment. A finite linear program recovers this entire optimal face even though it can admit infeasible measures.

## 1. The algebra and the common mass

Fix an integer $N\ge3$, a real number $m\ge4N$ and $0<h<1$. Write $d_t=m+t$ and $D=\{d_0,\ldots,d_N\}$. On the countably infinite discrete pair groupoid take two sequences of point weights in arbitrary order.

* In $w$ each value in $D$ occurs infinitely often and there are no other values.
* In $v$ each value in $D$ occurs infinitely often and $d_h$ occurs a positive finite number of times. There are no other values.

For either sequence $q$, put $a_{ij}=q_j f(i,j)$ for a finitely supported complex kernel. Convolution becomes matrix multiplication. Write $A_q$ for the completion in the two-sided raw $I$-norm

$$
\|a\|_I=\max\left\{\sup_i\sum_j|a_{ij}|,\quad
\sup_j q_j^{-1}\sum_i q_i|a_{ij}|\right\}.
$$

The constant $\mathrm{AM}(A_q)$ is the infimum of uniform norm bounds for nets $z_\alpha\in A_q\widehat\otimes_\pi A_q$ satisfying, for every $a\in A_q$

$$
a\cdot z_\alpha-z_\alpha\cdot a\to0,\qquad
\pi(z_\alpha)a\to a,\qquad a\pi(z_\alpha)\to a,
$$

where $\pi$ is multiplication.

We use the [common-measure theorem, “The sharp constant”](06-discrete-pair-groupoid-common-measure-constant.md#the-sharp-constant). The intersection of the closures of the tails of either weight sequence in $[0,\infty)$ is $D$. Every tail contains every recurrent value, and some tail omits $d_h$. Thus $d_h$ cannot carry common mass. Each occurrence still imposes the same outer row constraint.

For capacity $a$ let $K_a$ be the weakly closed downward convex hull, in the finite positive measures on $[0,\infty]$, of the finite configurations

$$
\sum_r\frac{\ell_r^2}{a c_r}\delta_{c_r},
\qquad c_r\in D,\quad 0\le\ell_r\le c_r,\quad \sum_r\ell_r\le a.
$$

Labels may repeat. Downward closure uses the measure order. Measures carried by the finite closed set $D$ form a weakly closed cone. On this cone weak convergence is coordinate convergence, since each indicator on $D$ extends to a continuous test on $[0,\infty]$. Hence a common measure is determined by $x_j=\mu(\{d_j\})$, with mass $M(x)=\sum_{j=0}^N x_j$.

Set $I=\{0,\ldots,N\}$ and $J=I\cup\{h\}$. For $R=I,J$ put

$$
K(R)=\bigcap_{t\in R}K_{d_t},\qquad s(R)=\max_{x\in K(R)} M(x).
$$

These sets are closed and bounded in finite dimensions since $\ell_r^2/(ac_r)\le\ell_r/a$ makes every configuration have mass at most one. Write $s_0=s(I)$ and $s_h=s(J)$. Both weight sequences have infimum $m>0$. The theorem gives

$$
\mathrm{AM}(A_w)=1/s_0,\qquad \mathrm{AM}(A_v)=1/s_h.
$$

Both masses will be positive. A probability $\rho$ on $D$ is optimal precisely when $s(R)\rho\in K(R)$. The same scaling applies to every row.

## 2. Where the row prices suffice

For $m\le a<2m$ put $H_a=m^2+(a-m)^2$ and define

$$
b(a,c)=
\begin{cases}
c/a,&a\le c,\\
(a/c)\bigl(1-(a-c)^2/H_a\bigr),&c<a.
\end{cases}
$$

Write $B_t x=\sum_{j=0}^N b(d_t,d_j)x_j$ and $P(R)=\{x\in\mathbb R_{\ge0}^{N+1}:B_t x\le1\text{ for all }t\in R\}$. For both choices of $R$,

$$
K(R)\subseteq P(R),\qquad
K(R)\cap\{x_0\ge1/2\}=P(R)\cap\{x_0\ge1/2\}. \tag{1}
$$

**Necessity.** For $c\ge m$ one has $0<b(a,c)/c\le a/H_a$. For $c\ge a$ use $H_a\le a^2$. For $m\le c<a$ use $c^2+(a-c)^2-H_a=2(c-m)(c+m-a)\ge0$. If every length is at most $a/2$, the price is at most $\sum_r\ell_r^2/H_a\le a^2/(2H_a)\le1$.

Otherwise exactly one length $s$ exceeds $a/2$. If its label is $c$, the price is at most

$$
\frac{b(a,c)s^2}{ac}+\frac{(a-s)^2}{H_a}.
$$

This convex quadratic is at most one at $s=a/2$ and equals one at $s=\min(a,c)$. The inequality passes to convex combinations, downward closure and weak limits.

**Realization for $x_0\ge1/2$.** Fix $x\in P(R)$ in this range and $a=d_t$ with $t\in R$. For each $c\in D$ take the two lengths $r_c=\min(a,c)$ and $a-r_c$ at labels $c$ and $m$. The second length is at most $m$. Their vector is

$$
V_c=\alpha_c e_c+\beta_c e_m,\qquad
\alpha_c=\frac{r_c^2}{ac},\qquad \beta_c=\frac{(a-r_c)^2}{am},
$$

where $e_c$ denotes unit mass at label $c$. Each $V_c$ has price one and $0\le\beta_c\le\alpha_c$. In particular $V_m=H_a e_m/(am)$.

For $j>0$ give $V_{d_j}$ coefficient $\theta_j=x_j/\alpha_{d_j}$. The remaining mass required at $m$ is nonnegative because

$$
\sum_{j>0}\theta_j\beta_{d_j}\le\sum_{j>0}x_j
\le 1-x_0\le x_0.
$$

Here $B_0x=\sum_j(d_j/m)x_j\le1$. Give $V_m$ coefficient $(am/H_a)(x_0-\sum_{j>0}\theta_j\beta_{d_j})$. All coordinates now agree with $x$. The coefficients sum to $B_t x\le1$, so the empty configuration supplies the remaining probability. This realizes the same $x$ in every row, including $d_h$ whether or not it is an integer.

**Strict inclusion can occur.** Take $m=12$, $N=3$, $h=1/2$ and $x=(0,8/9,0,0)$. In order of increasing capacity $12,25/2,13,14,15$, its prices are

$$
26/27,\quad 208/225,\quad 8/9,\quad 1372/1443,\quad 5960/5967.
$$

Thus $x\in P(J)$. In capacity $15$, lengths at label $13$ total at most $15$ and each is at most $13$. Their sum of squares is at most $13^2+2^2$, by moving length toward a larger entry until one entry is full or the other vanishes. This coordinate bound persists in $K_{15}$. Yet

$$
\frac89-\frac{13^2+2^2}{15\cdot13}=\frac1{585}>0.
$$

Consequently $K(J)\subsetneq P(J)$ in this example. The same witness works for $I$.

## 3. Three vectors in the exact region

Use scaled deficits $S_t(x)=d_t(1-B_t x)$. Put

$$
p=\frac{h(m^2+1)}{m^2+h^2},\qquad E=p-h,\qquad
U=\frac{E}{1-p}=\frac{h(1+h)}{m^2-h},\qquad
V=\frac{E}{p}=\frac{1-h^2}{m^2+1}.
$$

Here $0<p<1$ and $E>0$. For every vector $x$,

$$
S_h(x)=(1-p)S_0(x)+pS_1(x)-E. \tag{2}
$$

Indeed the scaled coefficients $d_t b(d_t,d_j)$ at $t=0,h,1$ all equal $d_j$ when $j\ge1$. At $j=0$ the scaled coefficient is $m+2tm^2/(m^2+t^2)$, including its value $m$ at $t=0$. The constant terms give $h-p$.

Define $x^0,x^U,x^V$ by their recurrent-row deficits, respectively

$$
(0,0,0,\ldots,0),\qquad (U,0,0,\ldots,0),\qquad (0,V,0,\ldots,0).
$$

We prove that these vectors exist uniquely, have all coordinates positive and satisfy $x_0\ge1/2$. Then (1) gives $x^0\in K(I)$, and (2) gives $S_h(x^U)=S_h(x^V)=0$, so both endpoints belong to $K(J)$.

### 3.1. Triangular equations

Set $A_j=d_j/m$, $F_{ij}=i(i-j)_+^2/((m^2+i^2)A_j)$ and $L_{ij}=(i-j)_+-F_{ij}$, where $r_+=\max(r,0)$. Direct substitution gives $d_i b(d_i,d_j)=mA_j+2L_{ij}$. In particular $L_{i,i-1}>0$ for $1\le i\le N$.

For prescribed deficits $S_0=u$, $S_1=\nu$ and $S_i=0$ for $2\le i\le N$, the equations are

$$
\sum_{j=0}^N A_j x_j=1-u/m,\qquad
2\sum_{j<i}L_{ij}x_j=i+u-S_i\quad(1\le i\le N). \tag{3}
$$

Rows $1,\ldots,N$ successively determine $x_0,\ldots,x_{N-1}$. The weighted sum then determines $x_N$. The same elimination works for arbitrary recurrent-row deficits. Thus the square matrix $B=(b(d_i,d_j))_{i,j\in I}$ is invertible.

### 3.2. Signs, including the two negative corrections

In all three cases $0\le u\le2/(m^2-1)$ and $0\le \nu\le1/(m^2+1)$. The first pivot gives $x_0=(1+u-\nu)/(2L_{10})\ge1/2$ since $L_{10}=m^2/(m^2+1)$.

For fixed $j$ extend $F_{ij}$ to a real first variable $s$. On $j<s\le N$ set $r=s/(m^2+s^2)$ and $d=s-j$. Then $A_j F(s,j)=rd^2$. Since $0\le r'\le1/m^2$ and $r''\ge-6s/m^4$,

$$
0\le A_j\partial_s F\le3s^2/m^2\le3/16,\qquad
A_j\partial_s^2 F\ge 2s/(m^2+s^2)-6s^3/m^4>0.
$$

The last sign uses $s\le m/4$. At $s=j$ the derivative agrees with the zero extension. Hence $D_{kj}=F_{k+1,j}-2F_{kj}+F_{k-1,j}>0$ for $j<k<N$.

Taking centered second differences of (3), with the identity $0=0$ at row zero, gives for $1\le k<N$

$$
L_{k+1,k}x_k=\sum_{j<k}D_{kj}x_j+\varepsilon_k,\qquad
\varepsilon_1=\nu-u/2,\quad \varepsilon_2=-\nu/2,\quad
\varepsilon_k=0\quad(k\ge3).
$$

The $j=0$ term absorbs both possible negative corrections. Indeed $m\ge12$ implies

$$
\frac{D_{10}}2=\frac{3m^2}{(m^2+4)(m^2+1)}>\frac1{m^2-1},\qquad
D_{20}=\frac{27}{m^2+9}-\frac{16}{m^2+4}+\frac1{m^2+1}>\frac1{m^2+1}.
$$

Induction now gives $x_k>0$ for $1\le k<N$. Since $N\ge3$, rows $N-1$ and $N$ both have zero deficit. Subtracting their equations yields

$$
\frac12=\sum_{j<N}(L_{Nj}-L_{N-1,j})x_j\ge\frac{13}{16}\sum_{j<N}x_j.
$$

Here the derivative bound applies also to $j=N-1$. Thus $\sum_{j<N}A_jx_j\le(5/4)(8/13)=10/13<1-u/m$, which proves $x_N>0$. This includes $N=3$ and $m=4N$.

## 4. The optimal face and the sharp constant

Let $Y$ solve $B^{\mathsf T}Y=\mathbf1$. All entries are positive. For completeness set $z_i=A_NY_i/A_i$. The last column and the remaining columns give

$$
\sum_{i=0}^N z_i=1,\qquad \sum_{i>j} L_{ij}z_i=(N-j)/2\quad(0\le j<N).
$$

In particular $z_N=1/(2L_{N,N-1})>0$. For $1\le k<N$, taking second differences in the column index gives

$$
L_{k,k-1}z_k=\sum_{i>k}(F_{i,k-1}-2F_{ik}+F_{i,k+1})z_i.
$$

The coefficients on the right are positive since $(i-t)^2/(m+t)$ has second derivative $2(m+i)^2/(m+t)^3$ on $[0,i]$. Backward induction gives $z_i>0$ for $i\ge1$. Finally

$$
F_{i0}-F_{i1}=\frac{i(i^2+2mi-m)}{(m^2+i^2)(m+1)}
\le2(i/m)^2+(i/m)^3\le9/64\quad(1\le i\le N).
$$

Subtracting the equations at $j=0,1$ gives $1/2=\sum_{i>0}(L_{i0}-L_{i1})z_i\ge(55/64)\sum_{i>0}z_i$. Therefore $z_0>0$.

### 4.1. The four nonnegative terms

Write $\lambda_i=Y_i/d_i$. For any $x$ the dual equations give

$$
\sum_iY_i-M(x)=\sum_i\lambda_i S_i(x).
$$

On $P(I)$ this is nonnegative, with equality exactly at $x^0\in K(I)$. Thus $s_0=\sum_iY_i$ and $x^0$ uniquely maximizes $M$ on both $K(I)$ and $P(I)$.

On $P(J)$ equation (2) gives $S_0/U+S_1/V\ge1$. Put $\Delta=\min(\lambda_0 U,\lambda_1 V)>0$. Then

$$
\begin{aligned}
s_0-\Delta-M(x)
={}&\sum_{i=2}^N\lambda_i S_i
+(\lambda_0 U-\Delta)\frac{S_0}{U}\\
&+(\lambda_1 V-\Delta)\frac{S_1}{V}
+\Delta\left(\frac{S_0}{U}+\frac{S_1}{V}-1\right).
\end{aligned} \tag{4}
$$

Each term is nonnegative. Equality requires $S_i=0$ for $i\ge2$ and $S_h=0$. If $\lambda_0 U<\lambda_1 V$, it also forces $S_1=0$, giving $x^U$. If $\lambda_0 U>\lambda_1 V$, it forces $S_0=0$, giving $x^V$. At equality of the costs, the remaining deficit pairs form the whole segment from $(U,0)$ to $(0,V)$. Invertibility of $B$ identifies the corresponding vectors with the segment from $x^U$ to $x^V$.

Both endpoints are realized, and $K(J)$ is convex. Thus every relaxed maximizer is feasible. Conversely every actual maximizer attains the same relaxed bound, since one of these endpoints attains it. In particular

$$
\operatorname*{arg\,max}_{K(R)} M=\operatorname*{arg\,max}_{P(R)} M\quad(R=I,J),
\qquad 0<s_h=s_0-\Delta<s_0.
$$

The equality concerns the $N+1$ label coordinates. Taking reciprocals reverses the strict inequality and gives

$$
\boxed{\mathrm{AM}(A_v)-\mathrm{AM}(A_w)=\frac{\Delta}{s_0(s_0-\Delta)}>0.}
$$

### 4.2. The unique switch and normalization

The difference $\lambda_0 U-\lambda_1 V$ has the sign of

$$
G(h)=\lambda_0 h(m^2+1)-\lambda_1(1-h)(m^2-h).
$$

We have $G(0)<0<G(1)$ and $G'(h)=\lambda_0(m^2+1)+\lambda_1(m^2+1-2h)>0$ on $[0,1]$. Let $h_*$ be its unique zero. With $\widehat x=x/M(x)$ the complete list of optimal common probabilities for $v$ is

| Parameter | Optimal common probabilities |
|---|---|
| $0<h<h_*$ | $\widehat{x^U}$ alone |
| $h=h_*$ | $(1-t)\widehat{x^U}+t\widehat{x^V}$ for $0\le t\le1$ |
| $h_*<h<1$ | $\widehat{x^V}$ alone |

At the switch the endpoints have distinct deficits and equal positive mass $s_h$, so normalization preserves the mixing parameter and the segment is nondegenerate. The original probability is $\widehat{x^0}$. Every listed probability has support exactly $D$. The finite exception increases the constant while the support size stays $N+1$.

A maximizing vector defines $\mu=\sum_j x_j\delta_{d_j}$ and $\rho=\mu/s(R)$. At $C=1/s(R)$ one has $C^{-1}\rho=\mu$ in every required row. Conversely any optimal probability gives a maximizing vector by this same identity. An approximate diagonal of positive bound $C$ yields a probability $\eta$ with $C^{-1}\eta$ feasible in all rows, so $1/C\le s(R)$. The reverse construction supplies approximate diagonals for every bound strictly greater than $1/s(R)$. We make no claim of attainment at that bound or uniqueness of approximate diagonals.

## 5. Sources and verification scope

* [A common measure for the sharp amenability constant of a weighted discrete pair groupoid](06-discrete-pair-groupoid-common-measure-constant.md), sections “The algebra and the row constraints” and “The sharp constant”, supplies the passage between the algebra, one common probability and maximum mass. Its proof uses `DiscretePairSharpLower.common_probability_in_all_hulls` for the lower bound and `DiscretePairApproximateDiagonal.approximateDiagonal_of_common_measure` for the upper bound.
* The companion notes *Sharp amenability constants for two point weights on a discrete pair groupoid* (“Classification”) and *Four recurrent weights and a unique optimal probability* (“A common measure in all four rows” and “Dual upper bound and equality”) treat finite occurrences and a fixed recurrent example, respectively. The earlier consecutive-weight calculations on full support (§§1–2 and 4) and explicit sufficient conditions (equations (1)–(2) and the endpoint estimates) supply the row prices, two-slot vectors and triangular systems. Here the extra row varies over the first gap, and (1) and (4) explain why the relaxation gives the entire optimal face.
* The written proof above allows real $m$. Saved Lean 4.27.0 sources and compiled module hashes were compared with their successful check records. Relevant declarations include `DiscretePairSharpConstant.rawAmenabilityConstant_eq_common`, `DiscretePairFiniteHullRealization.coords_of_hull`, `DiscretePairBaseRowMixture.base_row_realization`, `DiscretePairAllBaseRows.rowCost_eq_prices` and the real-parameter dual lemmas `leading_dual_existsUnique`, `leading_dual_pos` and `leading_dual_zero_pos`. The last lemma needs $N^2+mN\le m^2$, which follows here. The coordinate estimate in §2 also follows from `DiscretePairLightSlots.byColor_le_phi` and `phi_monoOn` with total amplitude at most $15/13$.
* The separate grid declarations `primal_on_grid` and `selected_grid_certificate_existsUnique` take $m,N$ in $\mathbb N$ and require recurrence data. The former also requires nonnegativity before the cutoff. These declarations do not establish the real-parameter result above. The separate check of `ExceptionalRow.Rebuilt.both_endpoints` was reported to give nonnegativity, the half bound and row realizations. The strict coordinate signs in §3 and the complete passage from the exceptional row to the algebra constant are presented here as written arguments. The integrated exceptional-row proof has not been independently verified against a matching source and execution record. No recompilation was performed for this note.

This note is a work in progress. It has not been peer reviewed. No priority claim is made.
