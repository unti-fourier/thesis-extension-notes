# The exact critical row weight for the three-point right $G_p$ constant at $p=3/2$

**Extension 7 · English working draft · 24 December 2026**

**Status.** The underlying mathematical argument passed an independent written audit. The full English working draft also passed an independent written mathematical audit. The result has not been verified in Lean or peer reviewed. External sources and priority have not been checked.

## 1. The threshold and the three-singleton value

Give the three rows weights $(1,1,r)$ with $0<r\le 1$. Let $D(r)$ be the norm for three singleton blocks and $B(r)$ the largest norm for a partition into two nonempty blocks. We determine when these norms agree. At the last point of equality a maximizing test can have positive third-row output only if the first two rows belong to the same block. The two **unweighted squared block outputs** in that configuration are uniquely determined.

### 1.1. The finite problem

All matrices and vectors may be complex. We use the Euclidean operator norm and the Schur multiplier norm
$$
 \sigma(Z)=\max_{\|X\|\le1}\|Z\circ X\|,
 \qquad (Z\circ X)_{ij}=Z_{ij}X_{ij}.
$$
For a partition $\mathcal P$ of $\{1,2,3\}$, let $Z_I$ retain the rows in $I$ and set the other rows to zero. A test consists of one zero-diagonal matrix $Z$ with $\sigma(Z_I)\le1$ for every $I\in\mathcal P$, one contraction $X\in M_3$, and one unit vector $\eta\in\mathbb C^3$. Put
$$
 h=(1,1,r),\qquad
 d_i=|((Z\circ X)\eta)_i|^2,\qquad
 m_I(r)=\sum_{i\in I} h_i^2d_i.
$$
We use the partition formula
$$
 T_{\mathcal P}(r)^6
   =\max_{Z,X,\eta}\ \sum_{I\in\mathcal P}m_I(r)^3.
$$
The same $X$ and $\eta$ occur in every summand. The testing sets are compact since each entry of an admissible symbol has modulus at most one. In particular, all maxima are attained. We write
$$
 D(r)=T_{1\mid2\mid3}(r),\qquad
 B(r)=\max\{T_{12\mid3}(r),T_{13\mid2}(r),T_{23\mid1}(r)\}.
$$
We call $12\mid3$ the grouped partition and the other two the separated partitions. Rows 1 and 2 will be called the heavy rows, including at the endpoint $r=1$.

### 1.2. Main theorem

Define
$$
 \begin{aligned}
 T&=\max_{1/2\le u\le 8/15}\big\{(4u(1-u))^3+u^6\big\},\\
 t_0&=1/\sqrt3,\qquad \kappa=2/(3\sqrt3),\\
 A(t)&=\frac{(1-t)(1+3t)^3}{4(1+2t)},\qquad
 C(t)=(1-t)^2(1+2t).
 \end{aligned}
$$
The letter $T$ denotes a sixth power. The maximizing parameter in its definition is $u_*=2/(4-v_*)$, where
$$
 v_*(4-2v_*)^2=1,\qquad 1/16<v_*<1/12.
$$

**Theorem.** The equation
$$
 \boxed{(1-t)^3(1+t)(1+3t)^8=64Tt(1+2t)^3}
 \tag{1}
$$
has exactly one solution $t_c$ in $(1/3,t_0)$. Define
$$
 \boxed{r_c=\left(\frac{T-A(t_c)^3}{C(t_c)^3}\right)^{1/6}.}
 \tag{2}
$$
Equivalently,
$$
 \boxed{r_c^6=
 \frac{(1-3t_c^2)(1+3t_c)^8}
 {64t_c(1-t_c)^3(1+2t_c)^6}.}
 \tag{3}
$$
Then
$$
 \begin{gathered}
 0.80685065872288<r_c<0.80685065872289,\\
 D(r)^6=T\qquad(0<r\le1),\\
 B(r)=D(r)\quad\Longleftrightarrow\quad 0<r\le r_c,\\
 B(r)>D(r)\quad\Longleftrightarrow\quad r_c<r\le1.
 \end{gathered}
$$
At $r_c$, every maximizing test for a separated partition has $d_3=0$. For the grouped partition a test maximizes precisely when $(d_1+d_2,d_3)=(A(t_c),C(t_c))$. Both types of maximizers exist.

The proof first establishes the three-singleton value independently. Sections 2 and 3 compute the entire upper boundary needed for the grouped partition. Section 4 treats the separated partitions up to $13/16$. Sections 5–7 identify the minimizing algebraic root, certify the numerical interval, and prove the equality statements.

### 1.3. Relation to the right action and the partition formula

We recall the three-point model of [PD] and the row-weight convention of [RA]. Let $\mathcal A=\mathbb C^3$ act by $\pi(a)=\bigoplus_i a(i)I_{K_i}$ on $\mathcal H=\bigoplus_i K_i$, where each $K_i$ is a nonzero complex Hilbert space. Put $S=B(\mathcal H)$ and $R=\pi(\mathcal A)'=\bigoplus_i B(K_i)$. Let $\mathcal V$ be the bounded $R$-bimodule maps from $S$ into $S$ vanishing on $R$, with the ordinary operator norm. The pairing is $\langle x\otimes t,T'\rangle=\operatorname{Tr}(tT'(x))$ for trace-class $t$. The bimodule and vanishing conditions are weak-star closed, so the predual quotient and its action are
$$
 E_\pi=(S\widehat\otimes_{\mathrm{proj}}S_1(\mathcal H))/\mathcal V_\perp,
 \qquad E_\pi^*=\mathcal V,\qquad
 [x\otimes t]a=[x\otimes t\pi(a)].
$$
Here the tensor product is the Banach projective tensor product. Right multiplication by $a$ has adjoint $T'\mapsto\pi(a)T'$, acting on the output rows.

The bimodule relations preserve each corner $B(K_j,K_i)$. Multiplication on both sides by rank-one projections first gives scalar multiplication on a matrix unit. Partial isometries give the same scalar on all matrix units of that corner, and rank-one compressions determine every matrix coefficient of an arbitrary operator. The diagonal scalars vanish. Thus a map is specified by a zero-diagonal scalar symbol $Z$. Its norm is $\sigma(Z)$. Indeed, for two testing vectors compress the input matrix between their component directions in the three summands, choosing any unit direction for a zero component. The scalar matrix so obtained is a contraction whenever the input is. Testing against the three component lengths proves the upper bound. Embedding a scalar matrix along one unit direction in each summand gives the reverse bound. This argument allows unequal and infinite multiplicities.

For a fixed partition, $T_{\mathcal P}(r)$ is the norm of
$$
 \xi\longmapsto (\xi\,h e_I)_{I\in\mathcal P}
 \quad\text{from } E_\pi \text{ to } \ell^{3/2}(\mathcal P,E_\pi),
$$
where $e_I$ is the indicator of $I$. The adjoint joins independently chosen row blocks. Restricting a symbol to a set of rows is contractive, and a restricted symbol can itself be used in the dual problem. Thus the squared norm is the maximum of $\sum_I w_I^2m_I(r)$ over the tests of §1.1 and $w_I\ge0$ with $\sum_I w_I^3=1$. Maximizing over the weights gives $(\sum_I m_I(r)^3)^{1/3}$ by Hölder duality. This proves the sixth-power formula.

For completeness, positive coefficients $a_\ell$ with $\sum_\ell a_\ell\le h$ give the same maximum as partitions with empty blocks allowed. Add unused mass to the last coefficient. This cannot decrease its norm because the old coefficient is the new one times a positive contraction. Assign point $i$ independently to label $\ell$ with probability $a_\ell(i)/h_i$ after this adjustment. For fixed $\xi$ the resulting partition tuple has expectation $(\xi a_\ell)_\ell$. Convexity of the tuple norm gives a deterministic partition with at least that value. The one-block norm is 1 by the largest row weight and an off-diagonal matrix unit. Consequently the full weighted constant with any finite number of terms at least three equals $\max\{B(r),D(r)\}$.

### 1.4. Two finite Schur facts

We give the details of the comparison and factorization used below. For a probability vector $P$ write $D_P=\operatorname{diag}(P)$, and use $\|\cdot\|_1$ for the trace norm. Trace duality gives
$$
 \sigma(Z)=\max_{P,Q}\|D_P^{1/2}Z D_Q^{1/2}\|_1.
$$
In fact, test $Z\circ X$ against two unit vectors, absorb their phases into diagonal unitaries and maximize over contractions $X$. The squared moduli of the two vectors are $P,Q$.

**Zero-diagonal comparison in dimension three.** If $Z$ and $Z'$ have zero diagonal and $|Z_{ij}|\le Z'_{ij}$, then $\sigma(Z)\le\sigma(Z')$. The assertion persists after any nonnegative row scaling. To see this, take the weighted matrix from the trace formula. Let $b_1$ be the sum of squared entry moduli, $b_2$ the sum of squared moduli of the order-two minors, and $d$ the absolute determinant. Each order-two minor has at most one nonzero monomial. The determinant is the sum of the two directed cycle products with positive signs. Hence all three invariants can only increase under the stated majorization. If the three singular values sum to $H$, Cauchy–Binet gives
$$
 H^2=b_1+2\sqrt{b_2+2dH}.
$$
Indeed, the expression under the root is the square of the sum of the three pairwise products of singular values. For a nonzero matrix the difference between the left and right sides is strictly convex on $H\ge0$, starts negative and tends to infinity. Its unique positive root is nondecreasing in the three invariants. The zero matrix is immediate. This proves the comparison from [PD].

**Gram criterion.** A finite Schur multiplier is contractive if and only if its entries are inner products $R_i^*w_j$ of row and column vectors of norm at most one. Sufficiency follows by compressing $X\otimes I$ between the maps sending basis vectors to $e_j\otimes w_j$ and $e_i\otimes R_i$.

For necessity, consider all diagonals of positive semidefinite completions
$$
 \begin{pmatrix}G&Z\\ Z^*&H\end{pmatrix}\succeq0.
$$
This is a nonempty convex set closed under coordinatewise increases. It is closed because bounded diagonals bound all entries of a positive semidefinite matrix, so a convergent sequence of diagonals admits a convergent subsequence of completions. If the all-ones diagonal were missing, strict separation would give nonnegative weights $a_i,b_j$ for which the infimum of
$\operatorname{Tr}(D_a G)+\operatorname{Tr}(D_b H)$ exceeds $\sum_i a_i+\sum_j b_j$. The weights must be nonnegative by upward closure and may be made positive by adding a sufficiently small common number. Congruence by $\operatorname{diag}(D_a^{1/2},D_b^{1/2})$ shows that this infimum is
$$
 2\|D_a^{1/2} Z D_b^{1/2}\|_1.
$$
For this last identity, a positive block matrix with off-diagonal block $Y$ factors with $Y=UV^*$ and diagonal blocks $UU^*,VV^*$. Twice the trace norm of $Y$ is at most the sum of their traces, with equality by splitting the singular values of $Y$ into two square roots. The trace formula and $\sigma(Z)\le1$ now bound the infimum by $2\sqrt{(\sum_i a_i)(\sum_j b_j)}\le\sum_i a_i+\sum_j b_j$, a contradiction. A completion with diagonal one gives the required Gram vectors.

In particular, for two jointly contractive rows we may take unit row vectors with absolute correlation $\rho\in[0,1]$. Any column with a zero in one of these rows has modulus at most $\sqrt{1-\rho^2}$ in the other. If the two moduli in a common column are $b,f$, resolution along the first row vector and its orthogonal complement gives
$$
 |f-\rho b|\le\sqrt{1-\rho^2}\sqrt{1-b^2}.
$$
Conversely, for $0\le b,f\le1$ this inequality realizes the moduli as nonnegative real entries for two real unit rows of correlation $\rho$. For $\rho<1$ the first two column coordinates in an adapted basis are $b,(f-\rho b)/\sqrt{1-\rho^2}$. For $\rho=1$ the condition is $f=b$. A further orthogonal coordinate can fill unused length.

### 1.5. A scalar estimate and the triangular test

Let
$$
 \delta=\frac4{17},\qquad L(v)=\frac4{4-v},\qquad
 g(u)=(4u(1-u))^3+u^6.
$$
On $1/2\le u\le8/15$ set $v=4-2/u$. Then $0\le v\le1/4$ and
$$
 g'(u)=6u^5\{1-V(v)\},\qquad V(v)=v(4-2v)^2.
$$
Here $V'(v)=(4-2v)(4-6v)>0$. Its values at $1/16$ and $1/12$ are $961/1024$ and $529/432$. This proves the unique maximizer asserted in §1.2 and gives $T>g(1/2)=65/64$. We will also use $T<61/60$. For example, $V(669/10000)<1<V(67/1000)$, and with $u(v)=2/(4-v)$ direct rational comparison gives
$$
 [4u(669/10000)(1-u(669/10000))]^3+u(67/1000)^6<61/60.
$$
The first term decreases with $v$ and the second increases.

**Scalar lemma.** Suppose $M,N\ge0$ satisfy
$$
 M+vN\le L(v)\quad(0\le v\le\delta),\qquad
 M+N\le771/500,\qquad N\le771/1000.
$$
Then $M^3+N^3\le T$, with equality only for
$$
 M=4u_*(1-u_*),\qquad N=u_*^2.
$$
In that case $M+v_*N=L(v_*)$.

Indeed, $M\le1$ by $v=0$. If $N\le1/4$, the sum of cubes is at most $65/64$. If $1/4\le N\le289/1024$, write $u=\sqrt N$ and choose $v=4-2/u$. Then $1/2\le u\le17/32<8/15$ and $0\le v\le\delta$. The bound $M\le L(v)-vN=4u(1-u)$ proves the assertion in this range, including the equality condition. For the remaining interval use
$$
 M\le \min\{17/16-\delta N,\ 771/500-N\}.
$$
On each of the two affine pieces, the sum of the cube of this bound and $N^3$ is convex. Its endpoint values are as follows.

| $N$ | Bound on $M$ | Bound on $M^3+N^3$ |
|---:|---:|---:|
| $289/1024$ | $255/256$ | $1085345569/1073741824$ |
| $16303/26000$ | $23789/26000$ | $342225514773/338000000000$ |
| $771/1000$ | $771/1000$ | $458314011/500000000$ |

All three values are strictly below $65/64$. This proves the lemma, which does not require $M\ge N$.

For a test attaining the lower bound, set
$$
 Z=\begin{pmatrix}0&1&1\\0&0&1\\0&0&0\end{pmatrix},
 \qquad
 X=\begin{pmatrix}
 0&\sqrt u&\sqrt{1-u}\\
 0&\sqrt{1-u}&-\sqrt u\\
 0&0&0
 \end{pmatrix},
 \qquad
 \eta=(0,\sqrt{1-u},\sqrt u)^t .
$$
The nonzero two-by-two part of $X$ is orthogonal. Each singleton restriction is contractive, as is either heavy row joined to the zero third row. This triangular test has
$$
 (d_1,d_2,d_3)=(4u(1-u),u^2,0).
$$
At $u_*$ this test gives objective value $T$ for each of the partitions $1\mid2\mid3$, $13\mid2$ and $23\mid1$, for every $0<r\le1$. Thus each of the three corresponding sixth powers is at least $T$.

### 1.6. Independent derivation of the singleton upper bound

It suffices to use unit row weights for the upper bound, since decreasing the third weight decreases each fixed objective or leaves it unchanged. Write the three unweighted squared outputs in decreasing order as $m\ge y\ge z\ge0$. Each row of the symbol has entries of modulus at most one. By §1.4 we may use $J_3-I_3$ as a majorant in any nonnegative weighted sum of these outputs, after simultaneously permuting the rows and columns. Here $J_3$ is the all-ones matrix.

For $0\le v\le\delta$ put $\tau=\sqrt v$, $d=\tau/2$ and $a=\sqrt{1-v/4}$. Choose
$$
 \begin{aligned}
 R_1&=(1,0,0),&R_2&=(d,a,0),\\
 R_3&=\left(\frac{\tau}{2\sqrt3},-\frac a{\sqrt3},
       \frac{2a\tau}{\sqrt{3(1-v)}}\right),\\
 w_1&=(0,\tau,\sqrt{1-v}),&
 w_2&=(a,-d,0),\qquad w_3=(a,d,0).
 \end{aligned}
$$
Their inner products give $a\,\operatorname{diag}(1,\tau,\tau/\sqrt3)(J_3-I_3)$. The columns and first two rows have unit length. The remaining squared length is
$$
 \|R_3\|^2=\frac{1+3v-v^2}{3(1-v)}\le\frac{159}{221}<1,
$$
where the expression increases up to $v=\delta$. Hence
$$
 m+v(y+z/3)\le L(v).
$$
For $n=(y^3+z^3)^{1/3}$, expansion of $(y+z/3)^3$ and $y\ge z$ give $n\le y+z/3$. Thus $m+vn\le L(v)$ throughout the required interval.

Two simple total bounds complete the argument. The first two rows of the same factorization at $v=1$, with the third row omitted, give $m+y\le4/3$. Also $m+y+z\le16/9$, since for $U=\operatorname{diag}(1,\omega,\omega^2)$ with $\omega=e^{2\pi i/3}$ the multiplier of $J_3-I_3$ acts by
$$
 X\longmapsto (2X-UXU^*-U^2X(U^2)^*)/3
$$
and has norm at most $4/3$. It follows that
$$
 m+n\le \tfrac23(m+y)+\tfrac13(m+y+z)\le40/27<771/500.
$$
Finally, $0\le z\le y\le2/3$ and $2y+z\le16/9$. The vertices in the $(y,z)$ plane are $(0,0),(2/3,0),(2/3,4/9),(16/27,16/27)$. Convexity gives
$$
 n^3\le\max\{280/729,\ 2(16/27)^3\}
       =2(16/27)^3<(771/1000)^3.
$$
Applying the scalar lemma to $(m,n)$ proves $m^3+y^3+z^3\le T$. Together with the triangular test this proves $D(r)^6=T$ on the whole weight interval.

## 2. Reduction of the grouped partition to a symmetric family

For $12\mid3$ write $A=d_1+d_2$ and $C=d_3$. Thus $0\le A,C\le1$ and the objective is $A^3+r^6C^3$. Introduce the support function
$$
 W(w)=\max(A+wC),\qquad w\ge0.
$$
The two-row correlation will be optimized along with the other variables. The distinction matters. The intermediate-weight analysis [I] gives a counterexample to symmetrizing at a prescribed correlation when the paired rows carry the greater multiplier weight.

### 2.1. Reduction at a fixed support weight

For fixed $w$ the maximum over $X,\eta$ is the squared Schur norm of $\operatorname{diag}(1,1,\sqrt w)Z$. Apply the comparison and Gram criterion of §1.4 to the first two rows and the singleton bound to the last. With $\rho$ the absolute correlation of the first two row vectors, set
$$
 c=\sqrt{(1+\rho)/2},\qquad d=\sqrt{(1-\rho)/2}.
$$
The entries in the two columns containing a forced zero in the first two rows may be increased in modulus to $2cd=\sqrt{1-\rho^2}$. The two moduli in the remaining column are jointly realizable with real vectors, and the two off-diagonal entries of the last row may be increased to one. Consequently it suffices to maximize over admissible symbols
$$
 Z=\begin{pmatrix}
 0&2cd&b_1\\
 2cd&0&b_2\\
 1&1&0
 \end{pmatrix},\qquad
 0\le d\le1/\sqrt2,\qquad c=\sqrt{1-d^2}.
$$
An explicit representation of the first two rows uses
$$
 \begin{aligned}
 R_1&=(c,d,0),& R_2&=(c,-d,0),\\
 w_1&=(d,-c,0),& w_2&=(d,c,0),& w_3&=(H,K,L),\\
 b_1&=cH+dK,&b_2&=cH-dK.
 \end{aligned}
$$
The third column vector has unit norm after filling its last coordinate. For $d=0$ one has $b_1=b_2$ and may take $K=0$. In general the two entries may differ. This reduction bounds the support function at each fixed $w$. It does not assert that a single symmetrization preserves both outputs of each complex test.

### 2.2. A bound with the last output fixed

Use $e_1,e_2,e_3$ for the standard basis, $P$ for projection onto the first two coordinates, and $f(\xi)=(X\xi)_3$. Set
$$
 \begin{aligned}
 a&=(\eta_1,\eta_2,0)^t,\qquad z=\|a\|^2,\\
 g&=da+H\eta_3e_3,\qquad
 j=c(-\eta_1,\eta_2,0)^t+K\eta_3e_3,\qquad E=\|g\|^2.
 \end{aligned}
$$
The two upper output coordinates form the vector $cPXg+d\,\operatorname{diag}(1,-1)PXj$. Since $C=|f(a)|^2$ and $\|j\|^2\le1-E$, we obtain
$$
 \sqrt A\le c\|PXg\|+d\sqrt{1-E}.
$$
For the remainder of this calculation take $C>0$, so $z\ge C>0$. The case $C=0$ is covered by $A\le1$. The orthonormal vectors $a/\sqrt z,e_3$ and the contraction $f$ give $|f(e_3)|^2\le1-C/z$. Thus
$$
 |f(g)|\ge
 \left[d\sqrt C-\sqrt{(E-d^2z)(1-C/z)}\right]_+
 =:\Delta,\qquad [s]_+=\max(s,0).
$$
As $\|PXg\|^2\le E-|f(g)|^2$, we have
$$
 \boxed{\sqrt A\le F_C(d,z,E)
      :=c\sqrt{E-\Delta^2}+d\sqrt{1-E}.}
 \tag{4}
$$
Every such triple satisfies
$$
 0\le d\le1/\sqrt2,\qquad C\le z\le1,\qquad
 d^2z\le E\le1-c^2z.
 \tag{5}
$$
Indeed $E=d^2z+H^2(1-z)$. We maximize the bound over the whole compact region (5). The radicand satisfies $E-\Delta^2\ge E-d^2 C\ge0$. Joint realizability of all the intermediate triples is unnecessary.

### 2.3. Reduction to the upper boundary

**Boundary lemma.** If $\kappa\le C\le1$, every maximizer of (4) over (5) satisfies
$$
 \boxed{E=1-c^2z.}
 \tag{6}
$$

Suppose a maximum has strict upper slack. If $d=0$, increasing $E$ increases $\sqrt E$. If $z=1$, the two bounds on $E$ agree. We can therefore assume $d>0$ and $z<1$.

At $E=d^2z$ increase $E$ by $\varepsilon>0$. For $z>C$, the decrease in $\Delta$ is $\sqrt{\varepsilon(1-C/z)}$ for small $\varepsilon$, so the first term gains a positive multiple of $\sqrt\varepsilon$ to leading order. For $z=C$ its initial radicand is zero and the gain is $c\sqrt\varepsilon$. The second term loses only $O(\varepsilon)$. If $z=C$ and $E>d^2z$, a small increase of $z$ at fixed $E$ is feasible and strictly decreases the initially positive $\Delta$. This also improves the bound.

It remains to consider
$$
 d>0,\qquad C<z<1,\qquad d^2z<E<1-c^2z.
$$
The upper endpoint $d=1/\sqrt2$ remains possible.

**Case $\Delta=0$.** The square of the positive part is differentiable at zero. Stationarity in $E$ therefore yields $c/\sqrt E=d/\sqrt{1-E}$, or $E=c^2$. The strict upper slack gives $z<d^2/c^2$. Squaring the condition for $\Delta=0$ now yields
$$
 C\le z-\frac{d^2z^2}{E}<z-z^3\le \kappa,
$$
a contradiction.

**Case $\Delta>0$.** The expression under the inner square root is $E+d^2C-d^2z-EC/z$. Stationarity in $z$ gives $z=\sqrt{EC}/d$. Write
$$
 q=\sqrt E,\qquad y=\sqrt{1-E},\qquad
 J=2\sqrt{d\sqrt C(q-d\sqrt C)}.
$$
Here $q>d\sqrt C$. On this stationary surface the inner square root is $q-d\sqrt C$, so
$$
 \Delta=2d\sqrt C-q>0,\qquad F_C=cJ+dy.
$$
The strict inequalities for $z,E$ allow a local variation of $q$ on the surface. The stationarity condition is
$$
 \frac{2cd\sqrt C}{J}=\frac{dq}{y}.
$$
Differentiating along the surface with $q$ fixed and then substituting this identity gives
$$
 \begin{aligned}
 \partial_d F_C
 &= -dJ/c+\frac{2c\sqrt C(q-2d\sqrt C)}J+y\\
 &= -\frac{2d\sqrt C\,y}{q}+\frac qy(q-2d\sqrt C)+y
 =\frac{1-2d\sqrt C/q}{y}<0 .
 \end{aligned}
$$
Decreasing $d$ slightly and adjusting $z=q\sqrt C/d$ is feasible even at $d=1/\sqrt2$. It strictly improves the bound. This proves (6).

### 2.4. Realizing the boundary with a reflection

For $0\le t\le1$ and $1/2\le h\le1$ define the two-by-two matrix
$$
 N(t,h)=
 \begin{pmatrix}
 (1+t)\sqrt{h(1-h)}&\sqrt{h(1-t^2)}\\
 \sqrt{1-t^2}&0
 \end{pmatrix}.
 \tag{7}
$$
In this matrix $h$ is a scalar parameter. Set $c=\sqrt h$, $d=\sqrt{1-h}$, and take $w_3=(1,0,0)$ in §2.1, so $b_1=b_2=c$. With $e_\pm=(e_1\pm e_2)/\sqrt2$, let $X$ act as $-1$ on $e_-$ and as
$$
 \begin{pmatrix}t&\sqrt{1-t^2}\\ \sqrt{1-t^2}&-t\end{pmatrix}
$$
on the ordered basis $(e_+,e_3)$. This is a contraction. Its first two off-diagonal entries $X_{12},X_{21}$ are both $(1+t)/2$. Direct multiplication shows that $Z\circ X$ restricts on the same plane to (7). The squared moduli of the two coordinates there are exactly the two squared block outputs. This extends the explicit endpoint witness used in [EA] and [UA].

At a boundary point (6) put $h=c^2$ and apply (7) to $(\sqrt z,\sqrt{1-z})^t$. We have $E=d^2z+1-z$ and $\sqrt{1-E}=c\sqrt z$.

* If $\Delta>0$, choose $t=\sqrt{1-C/z}$. Orthogonal decomposition in two dimensions gives
  $$
   \sqrt{E-\Delta^2}=d\sqrt z\,t+\sqrt{1-z}\sqrt{1-t^2}.
  $$
  Thus the first output of (7) equals $F_C$ and the second squared output is $C$.
* If $\Delta=0$ and $E>0$, choose $t=d\sqrt z/\sqrt E$. Then $d\sqrt z\,t+\sqrt{1-z}\sqrt{1-t^2}=\sqrt E$. The first output again equals $F_C$, while the second squared output is
  $$
   z(1-t^2)=z(1-z)/E\ge C
  $$
  by the condition for $\Delta=0$.
* If $E=0$, then $z=1,d=0$ and $t=0$ suffices.

For $C\le\kappa$ the point $(1,\kappa)$ dominates every admissible pair since $A\le1$. It is attained by (7) with $t=z=t_0$ and $h=1/(1+t_0)$.

We have bounded the support function from above by a symmetric family after optimizing the correlation. Every member of that family and every unit input in its two-dimensional plane is admissible. Hence, including $w=0$,
$$
 \boxed{W(w)=
 \max_{\substack{0\le t\le1\\1/2\le h\le1}}
 \|\operatorname{diag}(1,\sqrt w)N(t,h)\|^2.}
 \tag{8}
$$

## 3. The exact boundary for the grouped partition

For $0<t<t_0$ put
$$
 \Lambda(t)=\frac{(1-t^2)(1+3t)^2}{4t(1+2t)},\qquad
 w(t)=\frac{(1-3t^2)(1+3t)^2}{4t(1-t)(1+2t)^2}.
$$

**Supporting-line theorem.** For all admissible grouped tests,
$$
 \boxed{A+w(t)C\le\Lambda(t)=A(t)+w(t)C(t).}
 \tag{9}
$$
Each of the indicated boundary pairs is attained.

### 3.1. The upper estimate

Fix $t$ and write $\tau,h$ for the variables in (8). Set $S=1-\tau^2$, $\lambda=\Lambda(t)$, $w=w(t)$ and
$$
 b=\frac w\lambda=
 \frac{1-3t^2}{(1-t)^2(1+t)(1+2t)}\in(0,1).
$$
With $N=N(\tau,h)$ and $D_w=\operatorname{diag}(1,\sqrt w)$, the lower right entry of $\lambda I-D_wNN^*D_w$ is $\lambda-wS>0$. Its determinant is
$$
 (\lambda-hS)(\lambda-wS)-\lambda h(1-h)(1+\tau)^2 .
$$
As a quadratic in $h$ this has its minimum at
$$
 h=\frac12+\frac{(1-\tau)(1-bS)}{2(1+\tau)}\in[1/2,1].
$$
Completing the square gives the minimum $\lambda(1-bS)(\lambda-R_b(\tau))$, where
$$
 R_b(\tau)=\frac{(1-b(1-\tau)S/2)^2}{1-bS}.
$$
It remains to prove $R_b(\tau)\le\lambda$ throughout $[0,1]$.

Write $J_b=1-b(1-\tau)S/2$. Differentiation gives
$$
 R_b'(\tau)=
 \frac{bJ_b}{(1-bS)^2}
 \big\{1-3\tau^2-b(1-\tau)^2(1+\tau)(1+2\tau)\big\}.
$$
The prefactor is positive. On $[0,t_0]$ the function
$$
 \tau\longmapsto\frac{1-3\tau^2}{(1-\tau)^2(1+\tau)(1+2\tau)}
$$
decreases strictly from 1 to 0. Its denominator is the numerator plus $\tau-\tau^3+2\tau^4$, whose derivative $1-3\tau^2+8\tau^3$ is strictly positive there. Beyond $t_0$ the expression in braces is negative. Thus $R_b$ has a unique maximum at $\tau=t$. Substitution gives $R_b(t)=\Lambda(t)$, proving the stated upper bound by (8).

### 3.2. Equality and the full range of outputs

Take
$$
 h(t)=\frac{1+3t}{2(1+2t)},\qquad
 z(t)=\frac{(1-t)(1+2t)}{1+t}.
$$
These parameters belong to $[1/2,1]$ and $[0,1]$, respectively, for $0\le t\le t_0$. Apply (7) to $(\sqrt{z(t)},\sqrt{1-z(t)})^t$. Since
$$
 (1-h(t))z(t)=\frac{1-t}{2},\qquad
 1-z(t)=\frac{2t^2}{1+t},
$$
the first output is $(1+3t)\sqrt{h(t)(1-t)/2}$. Its square is $A(t)$, and the second square is $(1-t^2)z(t)=C(t)$. The identity $A(t)+w(t)C(t)=\Lambda(t)$ now proves equality in (9).

We also have
$$
 \begin{aligned}
 &C(0)=1,\quad C(t_0)=\kappa,\quad C'(t)=-6t(1-t),\\
 &A(0)=1/4,\quad A(t_0)=1,\quad A'(t)=-w(t)C'(t)
                  \quad(0<t<t_0).
 \end{aligned}
$$
For $\kappa<C<1$ there is exactly one $t$ with $C(t)=C$, and (9) gives $A\le A(t)$ at that same $C$. For $C=1$ use
$$
 \Lambda(t)-w(t)=A(t)-w(t)t^2(3-2t)\longrightarrow1/4
 \quad(t\downarrow0).
$$
For $C\le\kappa$ the point $(1,\kappa)$ suffices for maximizing the increasing objective. If an exact prescribed $C$ in this last interval is desired, scale the third row of the endpoint symbol by $\sqrt{C/\kappa}$, preserving $A=1$.

These bounds apply to the original complex tests, since each supporting inequality was proved for the full support function. The witnesses attain the boundary, giving the exact formula
$$
 \boxed{T_{12\mid3}(r)^6
  =\max_{0\le t\le t_0}\{A(t)^3+r^6 C(t)^3\}.}
 \tag{10}
$$

## 4. The separated partitions up to weight $13/16$

For a separated test let $M\ge N$ be the two numbers $m_I(r)$ in decreasing order. Here $N$ is a scalar. Recall $\delta=4/17$ and $L(v)=4/(4-v)$. We prove
$$
 \boxed{M+vN\le L(v)\qquad
 (0\le v\le\delta,\ 0<r\le13/16).}
 \tag{11}
$$
Multiply the output of the larger block by 1 and that of the smaller by $\tau=\sqrt v$. In a tie either assignment suffices. Simultaneously permute heavy rows and the corresponding columns so that row 1 is the heavy row in the larger block. Put
$$
 a=\sqrt{1-v/4},\qquad d=\tau/2 .
$$
Let $\rho$ be the absolute correlation of the two jointly contractive rows and put $c=\sqrt{1-\rho^2}$. Write $b,f$ for the moduli in their common column, starting with the heavy row. By §1.4,
$$
 \boxed{|f-\rho b|\le c\sqrt{1-b^2}.}
 \tag{12}
$$
In the other two columns the corresponding off-diagonal moduli are bounded by $c$. The singleton row has entries of modulus at most one. Applying the zero-diagonal comparison after the row scalings leaves two nonnegative majorants,
$$
 W_+=
 \begin{pmatrix}
 0&b&c\\
 \tau&0&\tau\\
 rc&rf&0
 \end{pmatrix},
 \qquad
 W_-=
 \begin{pmatrix}
 0&1&1\\
 \tau b&0&\tau c\\
 r\tau f&r\tau c&0
 \end{pmatrix}.
$$
The first is used when the light row belongs to the larger block and the second when it belongs to the smaller block. It suffices to prove $\sigma(aW_\pm)\le1$, since $1/a^2=L(v)$. In both factorizations take
$$
 R_1=(1,0,0),\qquad R_2=(d,a,0).
$$

### 4.1. The light row belongs to the larger block

For $aW_+$ take
$$
 R_3=(r\rho,0,rac/\sqrt{1-v})
$$
and the columns
$$
 \begin{aligned}
 w_1&=(0,\tau,\sqrt{1-v}),\\
 w_2&=(ab,-db,\sqrt{1-v}\,u),\\
 w_3&=(ac,\tau-dc,-\sqrt{1-v}\rho),
 \end{aligned}
$$
where $u=(f-\rho b)/c$ for $c>0$ and $u=0$ for $c=0$. In the latter case $f=b$. The first two rows reproduce the first two rows of $aW_+$, and the third row gives $rac,ra(\rho b+cu),0$ as required. By (12),
$$
 \|w_1\|^2=1,\qquad
 \|w_2\|^2=b^2+(1-v)u^2\le1,\qquad
 \|w_3\|^2=1-vc(1-c)\le1.
$$
Finally, $a^2/(1-v)\ge1$ and increases with $v$, so
$$
 \|R_3\|^2=r^2\left(\rho^2+\frac{a^2c^2}{1-v}\right)
 \le r^2\frac{a^2}{1-v}\le\frac{13}{16}<1.
$$
This proves (11) in the first case.

### 4.2. The light row belongs to the smaller block

For $aW_-$ use half the correlation in the first two coordinates of the third row,
$$
 R_3=\left(rd(c+\rho/2),\ ra(\rho/2-c),\ \sqrt{1-r^2 Q}\right),
$$
where
$$
 \begin{aligned}
 Q&=d^2(c+\rho/2)^2+a^2(\rho/2-c)^2\\
  &=c^2+\rho^2/4-(1-v/2)c\rho\in[0,1].
 \end{aligned}
$$
Thus $R_3$ is a unit vector and its last coordinate is positive. Prescribe the first two coordinates of the three columns to be
$$
 \widetilde w_1=(0,\tau b),\qquad
 \widetilde w_2=(a,-d),\qquad
 \widetilde w_3=(a,\tau c-d).
$$
They give the required first two rows. Write $rE_j$ for the required entry of the last row minus the inner product already furnished by the first two coordinates. Write $D_j=1-\|\widetilde w_j\|^2$ for the remaining squared length. Multiplying out gives

| Column $j$ | $E_j$ | $D_j$ |
|---|---|---|
| 1 | $a\tau(f+b(c-\rho/2))$ | $1-vb^2$ |
| 2 | $0$ | $0$ |
| 3 | $-a\tau c(1-c+\rho/2)$ | $vc(1-c)$ |

For each column with $D_j>0$, taking the last coordinate to be $rE_j/\sqrt{1-r^2Q}$ is permissible precisely when
$$
 \boxed{r^2\left(Q+\frac{E_j^2}{D_j}\right)\le1
                      \qquad(D_j>0).}
 \tag{13}
$$
If $D_j=0$, we require $E_j=0$ and take the last coordinate to be zero. Column 2 always satisfies this condition. For column 3 it holds at $v=0$, $c=0$ and $c=1$, in the last case because $\rho=0$. Column 1 always has $D_1>0$.

For column 1, (12) gives
$$
 |f+b(c-\rho/2)|
 \le c\sqrt{1-b^2}+(c+\rho/2)b.
$$
Apply Cauchy–Schwarz using $D_1=(1-b^2)+(1-v)b^2$. This yields
$$
 \frac{E_1^2}{D_1}\le a^2v\left(c^2+\frac{(c+\rho/2)^2}{1-v}\right).
$$
After adding $Q$, the coefficient of $c\rho$ is
$$
 -1+v/2+\frac{va^2}{1-v}\le-\frac{131}{221}<0.
$$
Indeed $v(1-v/4)$ and $(1-v)^{-1}$ increase on this interval. The coefficient of $\rho^2$ is at most the coefficient of $c^2$. Since $c^2+\rho^2=1$, we obtain
$$
 Q+\frac{E_1^2}{D_1}
 \le 1+\frac{va^2(2-v)}{1-v}
 \le\frac{5677}{3757}.
$$
The last bound is obtained at $v=4/17$, since $(2-v)/(1-v)$ also increases. In particular,
$$
 \left(\frac{13}{16}\right)^2\frac{5677}{3757}
 =\frac{73801}{73984}<1 .
$$

For column 3 with $D_3>0$, use $\rho^2=(1-c)(1+c)$ to obtain
$$
 \begin{aligned}
 \frac{E_3^2}{D_3}
 &=a^2 c\left(\frac54-\frac34c+\rho\right),\\
 Q+\frac{E_3^2}{D_3}
 &=\frac14+\frac{3v}{16}c^2+\frac54a^2c+\frac v4c\rho
 \le\frac32 .
 \end{aligned}
$$
The last inequality uses $c\le1$ and $c\rho\le1/2$. As $(13/16)^2(3/2)=507/512<1$, (13) follows. This completes the second factorization and proves (11).

### 4.3. The scalar bound and attainment

For the unweighted output of any bipartition, a simultaneous permutation makes its two-row block the first two rows. Apply (9) at $t=55/156$. The exact differences are
$$
 w(t)-1=\frac{310381}{1572198320}>0,\qquad
 \frac{771}{500}-\Lambda(t)=\frac{337009}{3955952000}>0 .
$$
Thus the unweighted sum of the two squared outputs is at most $771/500$. Lowering the third weight preserves this bound. Consequently $M+N\le771/500$, and $M\ge N$ gives $N\le771/1000$. With (11) these are exactly the hypotheses of the scalar lemma in §1.5. Hence
$$
 \boxed{M^3+N^3\le T.}
 \tag{14}
$$
The triangular test from that section is admissible for either separated partition and has zero third-row output. We have proved
$$
 \boxed{T_{13\mid2}(r)^6=T_{23\mid1}(r)^6=T
       \qquad(0<r\le13/16).}
 \tag{15}
$$
In particular, any first strict advantage of a bipartition over the three singletons within this interval must come from $12\mid3$.

## 5. The unique minimizing root

By (10), (15) and the singleton calculation, for $0<r\le13/16$,
$$
 \boxed{B(r)^6=\max\left\{
  T,\ \max_{0\le t\le t_0}\big(A(t)^3+r^6 C(t)^3\big)\right\}.}
 \tag{16}
$$
Since $C(t)\ge\kappa>0$ and $T>1\ge A(t)^3$, equality with $D(r)$ on this interval is equivalent to
$$
 \boxed{r^6\le\min_{0\le t\le t_0}J(t),\qquad
 J(t)=\frac{T-A(t)^3}{C(t)^3}.}
 \tag{17}
$$
This is an attained positive minimum.

### 5.1. Excluding the initial interval

For $0\le t\le1/3$ we have $A(t)\le A(1/3)=4/5$ and $C(t)\le1$. Therefore
$$
 A(t)^3+(13/16)^6C(t)^3
 \le(4/5)^3+(13/16)^6<65/64<T .
$$
An explicit point in the complementary interval places the global minimum strictly below the same comparison level. Namely $1/3<4/7<t_0$ and
$$
 A(4/7)=6859/6860,\qquad C(4/7)=135/343,
$$
so
$$
 A(4/7)^3+(13/16)^6 C(4/7)^3-\frac{61}{60}
 =\frac{111016349094953}{253882942881792000}>0.
$$
Using $T<61/60$ gives
$$
 J(4/7)<(13/16)^6<\min_{0\le t\le1/3}J(t).
$$
This both excludes the initial interval and places the critical weight below $13/16$ without using any decimal approximation to the root.

### 5.2. Uniqueness on the remaining interval

The identities in §3.2 give
$$
 J'(t)=\frac{-3C'(t)}{C(t)^4}\big(T-P(t)\big),\qquad
 P(t)=A(t)^2\Lambda(t)
 =\frac{(1-t)^3(1+t)(1+3t)^8}{64t(1+2t)^3}.
$$
The logarithmic derivative is
$$
 \frac{P'(t)}{P(t)}
 =\frac{\chi(t)}{t(1-t^2)(1+3t)(1+2t)},\qquad
 \chi(t)=-1+11t+11t^2-45t^3-48t^4 .
$$
The denominator is positive throughout $[1/3,t_0]$. Direct evaluation gives
$$
 \chi(1/3)=44/27,\qquad \chi(1/2)=-11/8,\qquad
 \chi'(1/3)=-34/9.
$$
Since $\chi''(t)=22-270t-576t^2<0$ for $t\ge1/3$, the polynomial $\chi$ decreases strictly there. Thus $P$ increases and then decreases, changing direction exactly once on $[1/3,t_0]$. Moreover,
$$
 P(1/3)=128/125>T,\qquad P(t_0)=1<T.
$$
Here $\Lambda(t_0)=1$ by continuous extension. It follows that $P(t)=T$ has a unique solution $t_c$ in $(1/3,t_0)$, on the decreasing branch. The sign of $J'$ changes from negative to positive at this point. By §5.1 it is the unique global minimizer.

The interval in (1) is essential. For instance $P(t)\to\infty$ as $t\downarrow0$, while $P(1/10)=242272024137/409600000000<1$ and $P(1/3)>T$. Thus (1) also has roots in the excluded interval. The specified $v_*$ is algebraic, so $T$, the selected $t_c$ and the positive sixth root in (2) are algebraic.

Substituting $T=A(t_c)^2(A(t_c)+w(t_c)C(t_c))$ into (2) gives
$$
 r_c^6=\frac{A(t_c)^2w(t_c)}{C(t_c)^2},
$$
which simplifies to (3). Equations (16) and (17) now give the two alternatives in the theorem through $13/16$. For every $r>r_c$ up to 1, the same grouped witness at $t_c$ has value
$$
 A(t_c)^3+r^6 C(t_c)^3
 =T+(r^6-r_c^6)C(t_c)^3>T .
$$
Since $D(r)^6=T$ throughout, this proves the strict inequality also beyond the interval of (15).

## 6. A rational certificate for the critical weight

The following checks use only rational arithmetic. All decimal endpoints in the enclosures are terminating rationals. Set
$$
 \begin{aligned}
 v_-&=66900868745488747/10^{18},& v_+&=v_-+10^{-18},\\
 t_-&=569649159439005945/10^{18},& t_+&=t_-+10^{-18}.
 \end{aligned}
$$
As in §1.5, put $u(v)=2/(4-v)$ and $V(v)=v(4-2v)^2$. Define
$$
 \begin{aligned}
 x(v)&=4u(v)(1-u(v)),& y(v)&=u(v)^2,\\
 T_-&=x(v_+)^3+y(v_-)^3,& T_+&=x(v_-)^3+y(v_+)^3 .
 \end{aligned}
$$
For a rational difference $q=n/d$ written with $d>0$, the entry $k$ in the second column of each table is checked by $kd\le10^{20}n<(k+1)d$. Thus the two tables can be reproduced by integer arithmetic directly from the displayed formulas.

| Difference $q$ | $\lfloor 10^{20}q\rfloor$ |
|---|---:|
| $1-V(v_-)$ | 365 |
| $V(v_+)-1$ | 1025 |
| $P(t_-)-T_+$ | 24 |
| $T_{-}-P(t_+)$ | 177 |

The first two comparisons and the strict increase of $V$ imply $v_-<v_*<v_+$. The opposite monotonicities of $x$ and $y$ give $T_-<T<T_+$. Both $t$ endpoints lie in $(1/2,t_0)$, where $P$ is strictly decreasing. The last two comparisons therefore give $t_-<t_c<t_+$.

Now $A$ increases and $C$ decreases over this interval. All numerators below are positive, so
$$
 L_*=\frac{T_{-}-A(t_+)^3}{C(t_-)^3}
 <r_c^6<
 U_*=\frac{T_{+}-A(t_-)^3}{C(t_+)^3}.
$$
Take
$$
 r_-=\frac{80685065872288}{10^{14}},\qquad
 r_+=r_-+10^{-14}.
$$

| Difference $q$ | $\lfloor 10^{20}q\rfloor$ |
|---|---:|
| $L_*-r_-^6$ | 105170 |
| $r_+^6-U_*$ | 1945845 |

Taking positive sixth roots proves
$$
 \boxed{0.80685065872288<r_c<0.80685065872289.}
$$
An independent rational bisection gives $r_c\approx0.80685065872288051430$. For comparison, putting $r_0=0.809851124134$ gives $A(4/7)^3+r_0^6C(4/7)^3>61/60+9/10^5$ by rational arithmetic, so $r_c<r_0$. The two short tables suffice for the claimed strict enclosure.

### Independent arithmetic checks

For a finer check, bisect $V(v)=1$ on $[1/16,1/12]$ for 280 steps and use the two resulting endpoints in the formulas for $T_-,T_+$. On the decreasing branch of $P$, bisect $P(t)=T_+$ and $P(t)=T_-$ separately on $[1/2,15/26]$ for 175 steps. The lower endpoint of the first bracket and the upper endpoint of the second give outward bounds on $t_c$. Use these in the formulas for $L_*,U_*$ and bisect the two positive sixth roots on $[0,1]$ for 142 steps. With outward rounding to 30 places, this gives
$$
 \begin{aligned}
 0.806850658722880514301175634856
 &<r_c\\
 &<0.806850658722880514301175634857 .
 \end{aligned}
$$

The independent mathematical audit also checked the identities and determinant inequalities of §§3 and 5 on the rational grid $t=i/67$, $\tau=j/41$ for $1\le i,j\le37$ (1,369 pairs). The residual estimates of §4 were checked at 1,089 pairs, using $q=i/32$, $c=(1-q^2)/(1+q^2)$, $\rho=2q/(1+q^2)$ and $v=j\delta/32$ for $0\le i,j\le32$, including the degenerate columns. These finite checks supplement the proofs over the full parameter intervals.

## 7. Equality at the critical weight

The equality statements concern the outputs of **every maximizing admissible test**. The admissible symbols and inputs do not depend on $r$, so any fixed test can be evaluated again at a different weight.

### 7.1. Separated partitions

At $r_c$, equality in (14) and the scalar lemma force the ordered squared block outputs to satisfy
$$
 M(r_c)=4u_*(1-u_*),\qquad N(r_c)=u_*^2,\qquad
 M(r_c)+v_*N(r_c)=L(v_*).
$$
For a fixed test, let $x,y$ denote its two weighted squared block outputs before sorting. Then
$$
 M+v_*N=\max\{x+v_* y,\ y+v_* x\}.
$$
Increasing the third weight from $r_c$ to $13/16$ adds $((13/16)^2-r_c^2)d_3$ to exactly one block. Each of the two expressions inside the maximum increases by at least $v_*$ times that increment. This remains true if the order of the blocks changes. Consequently
$$
 M(13/16)+v_*N(13/16)
 \ge L(v_*)+v_*\big((13/16)^2-r_c^2\big)d_3 .
$$
By (11) the left side is at most $L(v_*)$. Since $v_*>0$ and $r_c<13/16$, necessarily $d_3=0$. Conversely, the indicated ordered pair gives the required sixth power, and the triangular test attains it for either separated partition.

### 7.2. The grouped partition

For $C<\kappa$, domination by $(1,\kappa)$ is strict in the objective since $r_c>0$. For $\kappa\le C\le1$, select the unique $t\in[0,t_0]$ with $C=C(t)$. The boundary calculation gives $A\le A(t)$. Equality of the objective with $T$ requires both $A=A(t)$ and $J(t)=r_c^6$. The unique minimizer found in §5 is $t_c$. Hence the necessary and sufficient condition for this partition is
$$
 \boxed{(d_1+d_2,d_3)=(A(t_c),C(t_c)).}
$$
The reflection in §2.4 with the parameters in §3.2 realizes the pair. For orientation,
$$
 \begin{aligned}
 t_c&\approx0.569649159439006,\\
 A(t_c)&\approx0.999753812809918,\\
 C(t_c)&\approx0.396201997740050 .
 \end{aligned}
$$

| Partition at $r_c$ | Characterization at the level of squared outputs |
|---|---|
| $13\mid2$ or $23\mid1$ | $d_3=0$ and the two heavy outputs, in decreasing order, are $4u_*(1-u_*)$ and $u_*^2$ |
| $12\mid3$ | The unweighted pair $(d_1+d_2,d_3)$ equals $(A(t_c),C(t_c))$, with $C(t_c)>0$ |

In the grouped case the weighted third-block square is $r_c^2 C(t_c)$. For the singleton partition at $r_c$, a positive $d_3$ would strictly increase the value upon raising $r$ to 1, contradicting the constant singleton value. Thus among the maximizing partitions at the threshold, only the grouped partition admits positive third-row output. The conclusion specifies the first block through its sum $d_1+d_2$. No claim is made here about uniqueness of $d_1,d_2$ separately or about a full classification of the realizing $Z,X,\eta$.

### Background and scope of verification

The following earlier research notes fix the model and its established finite-dimensional ingredients. Descriptive English titles are used for the Japanese notes.

* **[PD]** *When two blocks or three singletons attain the three-point right $G_p$ constant*. The quotient, the partition formula, the three-singleton test and the finite matrix appendix give the scalar reduction, the zero-diagonal comparison and the two-row Gram constraints.
* **[I]** *Intermediate exponents and weighted Schur maximization for the three-point predual quotient*. Sections 1–3 give the two-block dual problem, the real correlation model and the counterexample at fixed correlation. In particular the comparison at $\rho=0$ with row weights $(1,1,1/5)$ fails for direct replacement by the symmetric symbol at that same correlation.
* **[EA]** *Independent audit of the two-term endpoint asymptotic on three points*. The saturation argument for the two-row block records the real-vector parametrization and the witness $(1,\kappa)$.
* **[UA]** *Independent check of the unique interior exponent crossing for the three-point right $G_p$ constants*. The singleton estimates give the unweighted linear constraints. The reflection construction gives the two-dimensional matrix for the family invariant under exchange of the first two coordinates.
* **[RA]** *Independent written audit of the three-point crossing under row weights*. The opening section gives the weighted output formula for the diagonal three-point representation and the final section records the endpoint tests.

The present argument fixes $p=3/2$ and varies the third row weight. It uses none of the earlier conclusions on the uniqueness of a crossing as the exponent varies. Section 1.6 derives the exact singleton value separately. Sections 2–7 establish the support-function reduction, the separated estimates and the sharp threshold for this weight family.

**Verification status.** The underlying candidate passed an independent written mathematical audit covering all seven sections and equations (1)–(17). This English working draft incorporates the separate singleton proof, the zero-length cases in the residual factorization, the rational comparison at $4/7$ and the block-level equality statements. The full English manuscript passed an independent written mathematical audit. This working copy incorporates the clarifications recommended in that audit. There has been no Lean verification, peer review, external source verification or assessment of priority.
