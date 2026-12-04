# A unique crossing for the three-point right $G_p$ constant

For the commutant predual quotient of the diagonal algebra $\mathbb C^3$, the partition attaining the right $G_p$ constant changes exactly once as $p$ runs from $1$ towards $2$. Three singletons give the larger norm below the crossing. A block of two points and a singleton give the larger norm above it.

**Research note in progress, unrefereed.** The theorem and its bounds have been independently checked in writing. There has been no Lean verification. Novelty and priority remain unconfirmed.

**Theorem.** Let $A=C(\{1,2,3\})$ act on $H=K_1\oplus K_2\oplus K_3$ by $\pi(a)=\bigoplus_i a(i)I_{K_i}$. Each $K_i$ may be any nonzero complex Hilbert space, and their dimensions may be unequal or infinite. Let $B_p$ be the partition norm for $\{1,2\}\mid\{3\}$ and $D_p$ the partition norm for $\{1\}\mid\{2\}\mid\{3\}$, for the right action defined below. For $1\le p\le2$ and every finite $n\ge3$, the full constant is $C_{p,n}=\max\{B_p,D_p\}$. There is exactly one $p_{\rm eq}\in[1,2)$ for which $B_p=D_p$, and

$$
 p_*<p_{\rm eq}<32/25=1.28,\qquad 1.1792<p_*<1.1793 .
$$

| Exponent | Full constant for finite $n\ge3$ |
|---|---|
| $1\le p<p_{\rm eq}$ | $C_{p,n}=D_p>B_p$ |
| $p=p_{\rm eq}$ | $C_{p,n}=D_p=B_p$ |
| $p_{\rm eq}<p<2$ | $C_{p,n}=B_p>D_p$ |

The lower bound $p_*\approx1.17926748$ is the root of a comparison equation given below. At $p_*$ the three-singleton norm is still strictly larger. The exact value of $p_{\rm eq}$ remains undetermined. At the separate endpoint $p=2$, both partition norms and the full constant equal $1$.

## The quotient and the partition formula

Put $S=B(H)$ and $R=\pi(A)'=\bigoplus_i B(K_i)$. The commutant derivation takes $a$ to $x\mapsto\pi(a)x-x\pi(a)$ in the space $\mathcal V$ of bounded $R$-bimodule maps $T:S\to S$ vanishing on $R$. Give $\mathcal V$ its ordinary operator norm. With $S_1(H)$ the trace class, use the pairing $\langle x\otimes t,T\rangle=\operatorname{Tr}(tT(x))$. The bimodule identities and vanishing on $R$ are weak-star closed. Write $\mathcal V_\perp$ for the preannihilator in the Banach projective tensor product. The predual quotient and its right action are given by

$$
 E_\pi=(S\widehat\otimes_{\rm proj}S_1(H))/\mathcal V_\perp,\qquad
 E_\pi^*=\mathcal V,\qquad [x\otimes t]a=[x\otimes t\pi(a)] .
$$

The adjoint of the contractive right action sends $T$ to $x\mapsto\pi(a)T(x)$. Thus $a(i)$ multiplies **output row** $i$. For $1\le p\le2$ and any finite integer $n\ge1$ the best constant is

$$
 C_{p,n}=\sup_{\substack{\xi\in E_\pi,\ \|\xi\|\le1\\
                   a_\ell\in A_+,\ \sum_{\ell=1}^n a_\ell\le1}}
       \left(\sum_{\ell=1}^n\|\xi a_\ell\|^p\right)^{1/p}.
 \tag{1}
$$

The same $\xi$ occurs in every term. The positive functions may overlap.

A bimodule map acts by a scalar $z_{ij}$ on each corner $B(K_j,K_i)$. Rank-one source and range projections first force a scalar on one matrix unit. Multiplication by partial isometries gives the same scalar on the other matrix units in that corner, and rank-one compressions determine every entry of $T(x)$. The diagonal corners are in $R$. Hence $\mathcal V$ consists precisely of the zero-diagonal block Schur multipliers $(T_Z x)_{ij}=z_{ij}x_{ij}$. Their norm equals the scalar norm $\sigma(Z)=\max_{\|X\|\le1}\|Z\circ X\|$ on $M_3$, where $\circ$ denotes entrywise multiplication. For the upper bound compress $x$ between the unit directions of the components of an input and a testing vector. The resulting scalar matrix has norm at most $\|x\|$. For the lower bound embed $\mathbb C^3$ using one unit vector per $K_i$. This proves multiplicity independence and permits coordinate permutations even when the multiplicities differ.

Write $e_I$ for the indicator of $I$. In (1), fill any unused mass into the last coefficient. Its old value is the new one times a positive contraction, so the objective can only increase. Now assign each point independently to a part $I_\ell$ with probabilities $a_\ell(i)$. For fixed $\xi$, the tuple $(\xi a_\ell)_\ell$ is the expectation of $(\xi e_{I_\ell})_\ell$. Convexity gives a deterministic partition attaining at least the original value. Empty parts are allowed. The norm $T_{\mathcal P}(p)$ of a partition $\mathcal P$ is the supremum in (1) with its indicator functions as coefficients.

For each partition, allow all zero-diagonal $Z$ with $\sigma(Z_I)\le1$ for every part $I$, where $Z_I$ retains its rows in $I$ and sets all other rows to zero. For the same contraction $X\in M_3$ and unit input $\eta\in\mathbb C^3$, form the squared outputs $x_I=\|P_I(Z\circ X)\eta\|_2^2$, with $P_I$ the coordinate projection. The resulting sets $\mathcal K_2\subset[0,1]^2$ and $\mathcal K_3\subset[0,1]^3$ for the two partitions are compact and independent of the exponent. For $s=p/(2-p)$,

$$
 F_2(s)=B_p^{\,2s},\qquad F_3(s)=D_p^{\,2s},\qquad
 F_j(s)=\max_{x\in\mathcal K_j}\sum_i x_i^s\quad(1\le p<2).
 \tag{2}
$$

Indeed the adjoint of $\xi\mapsto(\xi e_I)_I$ joins independently chosen output rows. Its norm is the maximum of $\sigma(\sum_I w_I Z_I)$ over the admissible symbols and weights $w_I\ge0$, $\|w\|_q=1$, $1/p+1/q=1$. Maximizing the squared output $\sum_I w_I^2 x_I$ gives (2) by Hölder duality. At $p=1$ take all $w_I=1$. At $p=2$ their squared sum is $1$, giving an upper bound of $1$. A single off-diagonal matrix unit realizes $1$ for every partition. There are at most three nonempty parts, so $C_{p,1}=1$, $C_{p,2}=B_p$ and $C_{p,n}=\max\{B_p,D_p\}$ for all finite $n\ge3$.

One can realize each weighted test on a single element of the quotient. Let $U:\mathbb C^3\to H$ embed one unit direction per summand and let $\zeta$ be the unit direction of a nonzero weighted output. The class $[UXU^*\otimes |U\eta\rangle\langle U\zeta|]$ has norm at most one. Pairing its right products by $e_I$ with $T_{Z_I}$, weighting and summing gives the norm of that output.

## A second-moment bound for every three-singleton test

Let $J$ be the all-ones matrix and write $I_3$ for the identity. A one-row symbol is Schur contractive exactly when every entry has modulus at most $1$. For any nonnegative diagonal row weight $W$ and every admissible singleton symbol $Z$, one has $\sigma(WZ)\le\sigma(W(J-I_3))$.

For this three-point comparison use the scalar trace-norm formula

$$
 \sigma(Z)=\max_{P,Q}\|D_P^{1/2}Z D_Q^{1/2}\|_1,\qquad D_P=\operatorname{diag}(P),
 \tag{3}
$$

where $P,Q$ range over probability vectors. It follows by testing on two unit vectors, absorbing their phases into the input matrix, and using trace duality. In a $3\times3$ zero-diagonal matrix, each minor of order two contains at most one nonzero monomial, and the determinant is a sum of two products with positive signs. Replacing the entries by nonnegative majorants therefore increases or preserves $b_1$, the sum of squared entry moduli, $b_2$, the sum of squared moduli of the minors of order two, and $d$, the absolute determinant. For any nonzero such matrix the sum $h$ of its singular values satisfies $h^2=b_1+2\sqrt{b_2+2dh}$. This follows by squaring the sum of the pairwise products of the singular values. The left side minus the right side is strictly convex on $h\ge0$, negative at zero and eventually positive. Its positive root is nondecreasing in $b_1,b_2,d$. Applying (3) gives the stated comparison, including weights with zero entries.

In particular $D_1=\sigma(J-I_3)=4/3$. The upper bound follows also from $(2\,\mathrm{id}-\operatorname{Ad}V-\operatorname{Ad}V^2)/3$ with $V=\operatorname{diag}(1,\omega,\omega^2)$ and $\omega=e^{2\pi i/3}$. For $f=(1,1,1)^t/\sqrt3$, the reflection $X=2ff^*-I_3$ gives $((J-I_3)\circ X)f=(4/3)f$.

Sort an admissible triple as $1\ge m\ge y\ge z\ge0$. For each choice of nonnegative row weights, (3) bounds the weighted sum of these same squared outputs. The three bounds we need are

$$
 m+y+z\le16/9,\qquad m+y\le4/3,\qquad 9m+4(y+z)\le11 .
 \tag{4}
$$

The first is the squared norm of the unweighted multiplier. For the second, retain the two largest rows. Their columns are, up to permutation, $(0,1)^t,(1,0)^t,(1,1)^t$. For the row Gram matrix with diagonal $1$ and off-diagonal $1/2$, the inverse quadratic form has value $4/3$ on all three columns. For the third bound, put the largest output in the third row and take $Y=\operatorname{diag}(2/3,2/3,1)(J-I_3)$. Use

$$
 G=\begin{pmatrix}1&0&1/3\\0&1&1/3\\1/3&1/3&1\end{pmatrix},
 \qquad
 G^{-1}=\tfrac17\begin{pmatrix}8&1&-3\\1&8&-3\\-3&-3&9\end{pmatrix}.
$$

This $G$ is positive definite, and for the three columns $c_j$ of $Y$ the values $c_j^*G^{-1}c_j$ are $11/9,11/9,8/7$. The unit row vectors $G^{1/2}e_i$ and column vectors $G^{-1/2}c_j$ factor the symbol by inner products. The Schur product is consequently a compression of $X\otimes I$ with squared operator norm at most $11/9$ for $\|X\|\le1$. Squaring the row weights gives the last inequality of (4).

For fixed $m$, put $b=\min(m,4/3-m)$ and $t=\min(16/9-m,(11-9m)/4)$. Then $y\le b$, $y+z\le t$ and $t\ge b$. Moving mass first to the larger coordinate bounds $y^2+z^2$ by $b^2+\min(b,t-b)^2$. The resulting upper bound on the sum of all three squares is convex on each interval where the coordinates are affine. Its values at the breakpoints are

| $m$ | $b$ | $\min(b,t-b)$ | Sum of squares |
|---|---|---|---|
| $0$ | $0$ | $0$ | $0$ |
| $16/27$ | $16/27$ | $16/27$ | $256/243$ |
| $2/3$ | $2/3$ | $4/9$ | $88/81$ |
| $7/9$ | $5/9$ | $4/9$ | $10/9$ |
| $1$ | $1/3$ | $1/6$ | $41/36$ |

Thus $\sum_i x_i^2\le C:=41/36$ on all of $\mathcal K_3$. The number $C$ is the maximum over the polytope (4) with the ordering constraints. Its sharpness on the set of realizable outputs is undetermined.

## Two witnesses for the two-block partition

Both tests come from one explicit family. Let $1/2\le h\le1$, $0\le t\le1$, and set

$$
 Z_h=
 \begin{pmatrix}
 0&2\sqrt{h(1-h)}&\sqrt h\\
 2\sqrt{h(1-h)}&0&\sqrt h\\
 1&1&0
 \end{pmatrix}.
$$

The top two rows factor using the unit row vectors $(\sqrt h,\pm\sqrt{1-h})$ and column vectors $(\sqrt{1-h},-\sqrt h),(\sqrt{1-h},\sqrt h),(1,0)$. The last row is independently Schur contractive. Write $e_\pm=(e_1\pm e_2)/\sqrt2$. Take $X_t$ to be $-1$ on $e_-$ and the reflection with diagonal $t,-t$ and off-diagonal $\sqrt{1-t^2}$ on $(e_+,e_3)$. On that plane the Schur output operator is

$$
 N(t,h)=
 \begin{pmatrix}
 (1+t)\sqrt{h(1-h)}&\sqrt{h(1-t^2)}\\
 \sqrt{1-t^2}&0
 \end{pmatrix}.
 \tag{5}
$$

The two squared coordinates of $N(t,h)\eta$ are therefore attained simultaneously in $\mathcal K_2$ for each unit vector $\eta$ in the plane.

First take $t=1/\sqrt3$, $h=1/(1+t)$ and $\eta=(\sqrt t,\sqrt{1-t})$. The squared outputs are $(1,\kappa)$ with $\kappa=t(1-t^2)=2/(3\sqrt3)$. For each $x\in\mathcal K_3$ all $x_i^2\le1$ and their sum is at most $C$. The decreasing partial sums are bounded by those of $(1,5/36,0)$. Moving mass to the largest coordinate up to the cap $1$ and applying the increasing convex function $v^{s/2}$ gives

$$
 F_3(s)\le 1+(5/36)^{s/2}<1+\kappa^s\le F_2(s)\qquad (s\ge2).
 \tag{6}
$$

In particular the gap in the power sums at $s=2$ is at least $\kappa^2-5/36=1/108$.

Next take $t=1/3$, $h=1/2$. The matrix (5) is $\frac23\left(\begin{smallmatrix}1&1\\\sqrt2&0\end{smallmatrix}\right)$. The single input $(2,1)^t/\sqrt5$ gives squared outputs $(4/5,32/45)$. Their mean is $d=34/45$. By convexity,

$$
 F_2(s)\ge2d^s\quad(s\ge1),\qquad 2d^2-C=23/8100>0 .
 \tag{7}
$$

## Uniqueness and the direction of the crossing

The endpoint calculation below gives $F_2(1)=\lambda<16/9=F_3(1)$. Both functions in (2) are continuous by compactness. With (6), this gives at least one equality in $1<s<2$.

To prove uniqueness, put $M_j(s)=(F_j(s)/2)^{1/s}$. For two coordinates $M_2$ is a supremum of ordinary power means, so $M_2(s)$ is nondecreasing. Equations (4) and (7) give $M_3(2)\le\sqrt{41/72}<d\le M_2(s)$. Suppose $1\le s_0<2$ and $M_3(s_0)\le M_2(s_0)$. For $s_0<s<2$ choose $0<\theta<1$ with $1/s=\theta/s_0+(1-\theta)/2$. Apply Hölder interpolation to each admissible triple with mass $1/2$ on each coordinate, then take the supremum. This gives

$$
 M_3(s)\le M_3(s_0)^\theta M_3(2)^{1-\theta}
           <M_2(s_0)\le M_2(s).
 \tag{8}
$$

Thus after any equality the two-block value is strictly larger up to $s=2$. Equation (6) gives the same order for all $s\ge2$. Together with the sign at $s=1$ this proves the single change of maximizing partition.

There is also a strict comparison of the slopes **at each equality**, including when there are several maximizers. Write $F=F_2(s)=F_3(s)$ at such a point, $Q_i=x_i^s/F$ for any maximizing triple and $r=2/s>1$. The bound for every triple, combined with (7), yields

$$
 \sum_i Q_i^r=\frac{\sum_i x_i^2}{F^{2/s}}
 \le\frac{C}{2d^2}\,2^{1-r}=\frac{9225}{9248}\,2^{1-r}.
$$

Concavity of $\log$ on the positive coordinates gives
$H(Q)=-\sum_iQ_i\log Q_i\ge-\log(\sum_iQ_i^r)/(r-1)$. Hence **every** maximizing triple has entropy at least $\log2+\log(9248/9225)/(r-1)$, whereas the corresponding probabilities for **every** maximizing pair have entropy at most $\log2$. The slope of a fixed maximizing power sum is $F(\log F-H(Q))/s$. For the envelope its right derivative is the largest such slope and its left derivative the smallest. Indeed, $x^s\log x$ extends continuously at zero and one may bound each difference quotient using the optimizers at its two endpoints, then pass to a convergent subsequence. Both one-sided derivatives of $F_3-F_2$ at an equality are therefore at most $-(F/s)\log(9248/9225)/(r-1)<0$. This verifies the direction of the crossing locally without requiring unique optimizers.

## Locating the exponent

**Upper bound.** $M_3(1)=8/9$ and $M_2(1)=\lambda/2$. The explicit family (5) gives $\lambda>37/24$ directly. Take $t=7/20$, $h=3/5$, $L=37/24$, and set $b=1-t^2$. Then

$$
 \det(LI_2-NN^*)=(L-hb)(L-b)-L(1+t)^2h(1-h)
                 =-613/7200000<0 ,
$$

so $\lambda\ge\|N(t,h)\|^2>L$. At $s_1=16/9$ the interpolation weight between $1$ and $2$ is $1/8$. It follows that

$$
 M_3(s_1)^{16}\le (8/9)^2(41/72)^7
     <(37/48)^{16}<M_2(1)^{16}\le M_2(s_1)^{16}.
 \tag{9}
$$

The strict rational comparison reduces to $2^{49}41^7<9\cdot37^{16}$. Since $s_1$ corresponds to $p=32/25$, (9) places the unique equality strictly below that exponent.

**Lower bound.** Put $a=16/27$ and $k=\lambda-1$. With $f=(1,1,1)^t/\sqrt3$, use the quotient element built from $X=2ff^*-I_3$ and $\eta=\zeta=f$. Each off-diagonal pairing has coefficient $2/9$. Both entries of any one row may equal $1$ in the dual unit ball, giving $\|\xi e_{\{i\}}\|=4/9$ for each $i$. Their sum $D_1=4/3$ and the contractive lift give $\|\xi\|=1$. Keeping this element as $p$ varies gives $D_p\ge(4/9)3^{1/p}$ and $F_3(s)\ge3a^s$.

Every $(u,v)\in\mathcal K_2$ satisfies $0\le u,v\le1$ and $u+v\le\lambda$. For $s>1$ strict convexity makes $(1,k)$ and $(k,1)$ the only maximizers of $u^s+v^s$ on this polygon. The finite matrix calculation in the appendix excludes both vertices from the actual compact set $\mathcal K_2$. Consequently $F_2(s)<1+k^s$ for $s>1$.

Define $s_*$ as the unique positive solution of $3a^{s_*}=1+k^{s_*}$ and put $p_*=2s_* /(1+s_*)$. The function $a^{-s}+(k/a)^s$ is strictly convex, equals $2$ at zero, equals $\lambda/a<3$ at one and tends to infinity. Thus $s_*>1$ and $F_3(s)>F_2(s)$ for $1\le s\le s_*$. At $s=s_*$ the bounds coincide and the strict inequality on the two-block side persists.

For a rational check of the numerical enclosure, the endpoint cubic in the appendix gives $k_-=0.54177<k<0.54178=k_+$. Write $s=m/n$ in lowest terms in the following table. The terminating decimals denote exact rationals.

| $p$ | $m/n$ | $k'$ | $b$ | sign of $(k')^m-b^n$ | sign of $a^m-((1+b)/3)^n$ |
|---|---|---|---|---|---|
| $1.1792$ | $737/513$ | $k_+$ | $0.41460$ | $-$ | $+$ |
| $1.1793$ | $11793/8207$ | $k_-$ | $0.41445$ | $+$ | $-$ |

The first row gives $k^s<b<3a^s-1$ and the second $3a^s-1<b<k^s$. This encloses the auxiliary root $p_*$. The actual crossing has the separate enclosure in the theorem.

## Appendix. The two-block endpoint used in the lower bound

Write $W(\alpha,\beta)^2=\max_{\mathcal K_2}(\alpha^2u+\beta^2v)$ and $\tau=17/16$. For the three pairs $(1,1),(\sqrt\tau,1),(1,\sqrt\tau)$ one has

$$
 W(\alpha,\beta)=
 \max_{\substack{0\le t\le1\\1/2\le h\le1}}
       \|\operatorname{diag}(\alpha,\beta)N(t,h)\|.
 \tag{A1}
$$

Here $N$ is (5). The three choices suffice to compute $\lambda$ and test both polygon vertices.

For the upper bound in (A1) use the finite Schur factorization criterion. For a symbol with columns $c_j$, Schur contractivity is equivalent to $c_jc_j^*\le G$ for a positive semidefinite row Gram matrix $G$ with diagonal $1$. This is the unit-vector factorization in Gram form. For a bound $K$ strictly above the multiplier norm, scaling and a small regularization give $G>0$ and $c_j^*G^{-1}c_j\le K^2$.

For the top two rows of an admissible symbol let $\rho$ be the absolute correlation of their Gram matrix, $0\le\rho\le1$. Write $d_0=\sqrt{1-\rho^2}$ and $h=(1+\rho)/2$. The nonzero entries in their first two columns have modulus at most $d_0$. The two moduli $b,f$ in their third column satisfy, if $\rho<1$,

$$
 \frac{(b-f)^2}{2(1-\rho)}+\frac{(b+f)^2}{2(1+\rho)}\le1 .
$$

This follows from the inverse Gram inequality by minimizing the cross term over its phase. The last row has entries of modulus at most $1$. By the comparison after (3), it suffices to bound the nonnegative symbol with rows $(0,d_0,b),(d_0,0,f),(1,1,0)$ under the same weights.

The choice $b=f=\sqrt h$ is precisely $Z_h$ from (5). Let $Y=\operatorname{diag}(\alpha,\alpha,\beta)Z_h$. The three weight pairs satisfy $\sigma(Y)^2\le\tau(4/3)^2=17/9<2$. Choose $\sigma(Y)<K<\sqrt2$ and average a strictly positive correlation matrix satisfying $c_jc_j^*\le K^2G$ for the columns of $Y$ under the exchange of the first two coordinates and under complex conjugation. These linear inequalities survive averaging. In the basis $(e_-,e_+,e_3)$ the average has the form
$G=[\ell]\oplus\left(\begin{smallmatrix}2-\ell&v\\v&1\end{smallmatrix}\right)$ with $\ell>0$ and $H_0=2-\ell-v^2>0$. The first and third columns give
$\beta^2+\alpha^2d_0^2/(2\ell)\le K^2$ and $\alpha^2(1+\rho)/H_0\le K^2$. The first estimate drops a nonnegative square. Hence
$\alpha^2(1-\rho)/\ell\le2(K^2-\beta^2)/(1+\rho)\le K^2$, using $K^2<2$ and $\beta\ge1$. The inverse Gram form on the replacement column $\alpha(b,f,0)^t$ is
$\alpha^2((b-f)^2/(2\ell)+(b+f)^2/(2H_0))\le K^2$ by the ellipse inequality above. Let $K$ decrease to $\sigma(Y)$. This proves that the symmetric choice bounds all admissible replacements for these weights. At $\rho=1$ one has $d_0=0$ and $b=f\le1$, so the entrywise comparison gives the same bound.

It remains to evaluate $\sigma(Y)$ for that symmetric choice. In (3) the trace norm for $Y$ is jointly concave in $P,Q$. Indeed it equals
$\frac12\inf_{G>0}\{\operatorname{Tr}(D_PG)+\operatorname{Tr}(Y D_QY^*G^{-1})\}$ by the trace-norm variational formula, extending to singular weights by continuity. Average both probability vectors under the same exchange to take $P=(r/2,r/2,1-r)$ and $Q=(w/2,w/2,1-w)$. Splitting off the antisymmetric line gives the trace norm $A+\sqrt{A^2+(B+C')^2}$, where

$$
 A=\alpha d_0\sqrt{rw}/2,\qquad
 B=\alpha\sqrt{hr(1-w)},\qquad C'=\beta\sqrt{(1-r)w}.
$$

Write the square root as $\max_{0\le t\le1}\{tA+\sqrt{1-t^2}(B+C')\}$. Maximizing over the nonnegative unit vectors $(\sqrt r,\sqrt{1-r})$ and $(\sqrt w,\sqrt{1-w})$ gives (A1).

At unit weights test $LI_2-NN^*\ge0$ for $L>1$, with $b=1-t^2$ and $v=(1+t)^2$. Its lower right entry is $L-b>0$ and its determinant is $(L-hb)(L-b)-Lv h(1-h)$. As a quadratic in $h$ its minimum occurs at $1/2+b(L-b)/(2Lv)\in[1/2,1]$. Nonnegativity at that minimum is equivalent to $4L^2v(L-b)\ge[Lv+b(L-b)]^2$. Dividing by $v$ gives $4L^2(L-b)\ge[2L-(1-t)b]^2$. Thus $\lambda$ is the least $L>1$ such that for all $z=1-t\in[0,1]$,

$$
 P(L,z)=4L^2(L-z(2-z))-[2L-z^2(2-z)]^2\ge0 .
$$

The explicit choice $t=7/20$, $h=3/5$ above gives $\lambda>37/24$. At $z=0,1$ the polynomial has values $4L^2(L-1)$ and $4L(L-1)^2-1$, both positive for $L\ge3/2$. At $L=\lambda$ there must be an interior multiple root. The Sylvester determinant yields
$\operatorname{Res}_z(P,\partial_zP)=2^{16}L^{12}g(L)$, where $g(L)=121L^3-290L^2+201L-64$. Its cubic factor has discriminant $-270248576<0$ and opposite signs at $3/2$ and $16/9$. Hence $\lambda$ is the unique real root of $g$ and $\lambda<16/9$. Evaluating $g$ at $1.54177$ and $1.54178$ gives the bounds on $k$ used above.

Finally write the rows of $N$ as $(A,B)$ and $(C',0)$. For a nonnegative unit vector $\xi$ in the plane set $U=(A\xi_1+B\xi_2)^2$, $V=(C'\xi_1)^2$. Then $A^2+B^2=1-[h(1+t)-1]^2$ and $(C')^2=1-t^2$, so $U,V\le1$ and $U+V\le\lambda$. If $(1,k)\in\mathcal K_2$, then $W(\sqrt\tau,1)^2=\lambda+\tau-1$. The matrices in (A1) are nonnegative and realize their norms on nonnegative unit vectors. A maximizer there would force $U=1,V=k$. The row equality requires $h=1/(1+t)$ and $\xi=(\sqrt t,\sqrt{1-t})$, giving $V=t(1-t^2)\le2/(3\sqrt3)<1/2<k$. If $(k,1)\in\mathcal K_2$, use $(1,\sqrt\tau)$ to force $V=1,U=k$. Then $t=0,\xi=(1,0)$ and $U=h(1-h)\le1/4<k$. This excludes both vertices.

## Related results and comparison scope

Davidson and Donsig (2007, Theorem 1.1) give the Schur multiplier factorization used above. Their Theorem 4.4 computes the Schur multiplier norm of a fixed matrix commuting with a transitive permutation action of a finite group, and Example 4.6 gives $\sigma(J-I)=2-2/m$ on $m$ points. Their example credits the off-diagonal norm formula to Bhatia, Choi and Davis (1989). The direct primary-source check here covers Davidson and Donsig. The attribution to the 1989 paper is through Example 4.6. Here each partition permits its own rowwise contractions. Maximizing over these symbols and the exponent-dependent dual weights gives the two partition norms on the same predual quotient.

The priority comparison concerns earlier statements, proofs or reproducible calculations of this unique partition crossing. Coverage of the primary literature beyond the cited results is incomplete. No systematic comparison of public GitHub repositories, mathematical records on Hexagon, or research deposits on Zenodo was completed for this version. Priority remains open across all three sources.

- K. R. Davidson and A. P. Donsig (2007). “Norms of Schur Multipliers.” *Illinois Journal of Mathematics* **51** (3), 743–766.
- R. Bhatia, M. D. Choi and C. Davis (1989). “Comparing a Matrix to Its Off-Diagonal Part.” In *The Gohberg Anniversary Collection, Vol. I*, *Operator Theory: Advances and Applications* **40**, Birkhäuser, Basel, 151–164.
