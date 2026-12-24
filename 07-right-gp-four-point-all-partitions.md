# All fifteen partitions for the four-point right $G_{3/2}$ constant

*English working paper · Extension 7 · 24 December 2026*

**Verification status.** The mathematical argument for the four-point formula passed an independent written audit. The full English manuscript, including both exact rational certificates, also passed an independent written mathematical audit. It has not been peer reviewed or verified in Lean. External primary sources, novelty and priority have not been assessed.

**Abstract.** Fix a partition of four points and assign a nonnegative weight to each point. The sixth power of the right $G_{3/2}$ partition norm equals the sum of the sixth powers of the two largest block maxima, with a missing maximum counted as zero. The main issue is a partition into a pair and two singletons. For that partition we bound the sum of the cubes of the three unweighted block output squares by two and determine all equality triples. A Gram residual controls small outputs. A support function estimate on a compact polygon handles the remaining triples. Two exact rational certificates establish the required strict inequality on the polygon, including singular Gram matrices and arbitrary complex phases. We also count the maximizing partitions for every pattern of ties and zero weights.

## 1. Statement and proof strategy

Write $[4]=\{1,2,3,4\}$. A partition $\mathcal P$ consists of disjoint nonempty blocks with union $[4]$. Take $h=(h_1,h_2,h_3,h_4)\in[0,\infty)^4$. For each block let $H_I=\max_{i\in I}h_i$. Arrange these numbers in decreasing order, allowing equality, and append zeros to obtain $H_{(1)},H_{(2)},\ldots$.

Use the right module $E_\pi$ defined in Section 2, and write $e_I$ for the indicator of $I$. The norm in question is
$$
 T_{\mathcal P}(h)=
 \sup_{\xi\in E_\pi,\ \|\xi\|\le1}
 \left(\sum_{I\in\mathcal P}\|\xi\,h e_I\|^{3/2}\right)^{2/3}.
$$
In particular, one element $\xi$ serves all the blocks.

**Theorem 1.** For every choice of four nonzero complex Hilbert spaces in the representation, every nonnegative weight vector and every partition of $[4]$,
$$
 \boxed{T_{\mathcal P}(h)^6=H_{(1)}^6+H_{(2)}^6.} \tag{Q4}
$$
If $h_1\ge h_2\ge h_3\ge h_4$, the maximum of these sixth powers over all partitions is $h_1^6+h_2^6$. If $h_2=0$, all fifteen partitions maximize. If $h_2>0$, let $m=\#\{i:h_i\ge h_2\}$. The counts for $m=2,3,4$ are respectively $10,13,14$.

The finite tests in Section 2 give a number $s_I\in[0,1]$ for each block. Our main estimate is $\sum_I s_I^3\le2$. The block sizes $2,1,1$ require a separate argument. For those sizes let $A,B$ denote the two singleton output squares and let $U$ be the sum of the two output squares in the pair.

**Theorem 2.** Every admissible complex test for the partition $1\mid2\mid34$ satisfies
$$
 \boxed{A^3+B^3+U^3\le2.} \tag{Q4a}
$$
Equality holds exactly for block output triples that are permutations of $(1,1,0)$. Every such permutation occurs.

The pair is subject to a joint Schur norm constraint. The equality assertion specifies the sum of the two output squares in that block. It does not classify the underlying matrices.

Sections 3 and 4 establish estimates for selected rows and the pair. Section 5 excludes a small positive component and specifies the polygon of relevant dual directions. Sections 6 and 7 prove a strict bound there, with the exact finite verification in Appendix A. Section 8 gives the four-singleton bound. Section 9 returns to arbitrary weights, gives all maximizing partitions and deduces a stronger residual estimate from Theorem 2.

## 2. The right action and its finite tests

### 2.1. The quotient

Let $\mathcal H=\bigoplus_{i=1}^4 K_i$ with $K_i\ne0$ and $\pi(a)=\bigoplus_{i=1}^4 a(i)I_{K_i}$ for $a\in\mathbb C^4$. The spaces $K_i$ may have unequal or infinite dimensions. Put $S=B(\mathcal H)$ and $\mathcal R=\pi(\mathbb C^4)'=\bigoplus_i B(K_i)$. Write $\mathcal V$ for the bounded $\mathcal R$-bimodule maps $L:S\to S$ which vanish on $\mathcal R$, equipped with the ordinary operator norm. Under the pairing $\langle x\otimes t,L\rangle=\operatorname{Tr}(tL(x))$, set
$$
 E_\pi=(S\widehat\otimes_{\rm proj}S_1(\mathcal H))/\mathcal V_\perp,
 \qquad [x\otimes t]a=[x\otimes t\pi(a)].
$$
Here $S_1$ is trace class, the tensor norm is the Banach projective norm and $\mathcal V_\perp$ is the common kernel of the displayed pairings for $L\in\mathcal V$. The ambient dual identifies with the bounded maps $S\to S_1(\mathcal H)^*=S$ by the universal property of the projective tensor product. Bimodularity and vanishing are weak-star closed conditions, as one sees by testing each identity against trace-class operators. Hence $E_\pi^*=\mathcal V$. The adjoint action $L\mapsto\pi(a)L$ preserves $\mathcal V$, so the displayed right action is well defined. It weights output rows. Its norm is at most $\|a\|_\infty$, so the same bound holds for the right action.

The bimodule identities preserve each corner $B(K_j,K_i)$. Compressing on the left and right by rank-one projections shows that a matrix unit is multiplied by a scalar. Partial isometries identify these scalars throughout a corner. Rank-one compressions of an arbitrary corner operator determine every matrix coefficient, so the same scalar acts on the entire corner. The diagonal scalars vanish. Conversely, all such scalar actions give maps in $\mathcal V$.

For scalar matrices use the operator norm on Euclidean space and define the Schur multiplier norm
$$
 \sigma(Z)=\max_{\|X\|\le1}\|Z\circ X\|,\qquad (Z\circ X)_{ij}=Z_{ij}X_{ij}.
$$
The map specified by the scalar symbol $Z$ has norm $\sigma(Z)$. Indeed, test the image of a contraction between two unit vectors in $\mathcal H$. In each summand choose the directions of the corresponding input and output components, choosing arbitrary unit directions for zero components. Compression between the two resulting isometries from $\mathbb C^4$ gives a scalar contraction. Pairing its Schur product against the component lengths bounds the original pairing by $\sigma(Z)$. Embedding a scalar contraction along a unit vector in each summand proves the reverse inequality.

### 2.2. One test for all the blocks

Let $Z_I$ agree with $Z$ on the rows in $I$ and vanish elsewhere. An admissible test consists of $Z,X\in M_4(\mathbb C)$ and $\eta\in\mathbb C^4$ such that
$$
 Z_{ii}=0,\qquad \sigma(Z_I)\le1\quad(I\in\mathcal P),\qquad
 \|X\|\le1,\qquad \|\eta\|_2=1. \tag{1}
$$
Set
$$
 y=(Z\circ X)\eta,\quad d_i=|y_i|^2,\quad p_i=|\eta_i|^2,\quad
 s_I=\sum_{i\in I}d_i,\quad m_I=\sum_{i\in I}h_i^2d_i .
$$
Then
$$
 \boxed{T_{\mathcal P}(h)^6=\max_{(1)}\sum_{I\in\mathcal P}m_I^3.} \tag{2}
$$

To see this, dualize the map into $\ell^{3/2}(\mathcal P,E_\pi)$. Its adjoint combines independently chosen symbols in the blocks, with nonnegative factors $\omega_I$ satisfying $\sum_I\omega_I^3=1$. Restriction to a set of output rows is contractive, and a restricted symbol itself is available in the dual. A zero factor permits the zero symbol there. For fixed factors the squared norm is the maximum of $\sum_I\omega_I^2m_I$ with the same $X,\eta$ in every block. Hölder duality gives the maximum over the factors as $(\sum_I m_I^3)^{1/3}$, including when all $m_I$ vanish. This proves (2). Testing matrix units gives $|Z_{ij}|\le1$. The finite test sets are closed and bounded, so the maxima exist.

We will use
$$
 0\le d_i\le1-p_i,\qquad
 0\le s_I\le1,\qquad
 0\le m_I\le H_I^2s_I. \tag{3}
$$
The first estimate uses Cauchy–Schwarz with the diagonal omitted. The second uses the joint constraint on $Z_I$. A single nonzero row is Schur contractive precisely when each entry has modulus at most one. This follows by taking the Euclidean norm of the corresponding row of a contraction.

For fixed $Z,\eta$ the map $X\mapsto y$ is linear. Powers $\|y_I\|_2^p$ for $p\ge1$ are convex. A singular value decomposition writes every square contraction as a finite convex combination of unitaries, since a diagonal matrix with entries in $[0,1]$ is a convex combination of diagonal signs. It therefore suffices to prove the convex upper bounds below for unitaries. For (Q4a) we will also transfer equality explicitly. Simultaneous permutations of the rows, columns, input coordinates, partition and weights preserve the problem.

### 2.3. Complex Gram vectors

A finite Schur symbol is contractive if and only if there are vectors of norm at most one with entries $Z_{ij}=R_i^*w_j$. Separate blocks can use different auxiliary spaces. Sufficiency follows by compressing $X\otimes I$ between the two contractions that send the basis vectors to $e_j\otimes w_j$ and $e_i\otimes R_i$, respectively. Here $e_j$ denotes a standard basis vector.

For necessity assume $\sigma(Z)\le1$ and write $D_P=\operatorname{diag}(P)$ for a probability vector $P$. Trace duality gives
$$
 \sigma(Z)=\max_{P,Q}\|D_P^{1/2} Z D_Q^{1/2}\|_1,
$$
where $\|\cdot\|_1$ denotes the trace norm. Indeed, in a scalar pairing against two unit vectors one absorbs their coordinate phases into diagonal unitaries. Taking the supremum over the common contraction then gives the trace norm, which is unchanged by conjugation or transposition.

Consider the diagonals of all positive semidefinite completions
$$
 \begin{pmatrix}G&Z\\ Z^*&H\end{pmatrix}\succeq0.
$$
The set is nonempty by taking sufficiently large scalar diagonal blocks. It is convex, closed under coordinatewise increases and closed because bounded diagonals bound all entries. If the vector of ones were missing, strict separation would give nonnegative weights $a_i,b_j$ such that the infimum of $\operatorname{Tr}(D_aG)+\operatorname{Tr}(D_bH)$ exceeds $\sum_i a_i+\sum_j b_j$. Upward closure forces the separating weights to be nonnegative. Increasing each by a sufficiently small positive constant preserves the strict gap because the infimum cannot decrease.

Diagonal congruence gives this infimum as $2\|D_a^{1/2}ZD_b^{1/2}\|_1$. Indeed, for an off-diagonal block $Y=UV^*$ the trace cost is $\|U\|_F^2+\|V\|_F^2\ge2\|Y\|_1$, with equality by splitting the singular values into square roots. The trace formula bounds the infimum by $2\sqrt{(\sum_i a_i)(\sum_j b_j)}\le\sum_i a_i+\sum_j b_j$, a contradiction. A completion with diagonal one gives the vectors. Zero padding applies this proof to each row block. We may take the row vectors to be unit vectors and retain only $\|w_j\|\le1$ for the columns.

### 2.4. A dimension check for tied maxima

For clarity, consider equality in the blockwise upper bound $\sum_I H_I^6$ on four points. Only $J=\{I:H_I>0\}$ enters the count. For a linear objective $\sum_I\lambda_I m_I$ with $\lambda_I\ge0$, the corresponding set is $J_\lambda=\{I:\lambda_IH_I>0\}$. An empty active set gives zero. We give the dimension check because a block may attain its maximum on several rows.

If each active block attains $m_I=H_I^2$, then $s_I=1$ there and every row with $h_i<H_I$ in that block has $y_i=0$. Using its own Gram space, form $W_I=\sum_j\eta_j e_j\otimes w_j$. Equality throughout the chain of contractions in Section 2.3 implies
$$
 Y_I=(X\otimes I)W_I=\sum_{i\in I} e_i\otimes y_i R_i,\qquad
 W_I=(X^*\otimes I)Y_I,\qquad \|W_I\|=1.
$$
The first identity follows from equality in the projection onto the orthonormal vectors $e_i\otimes R_i$ for $i\in I$. The second follows from $W_I\in\ker((I-X^*X)\otimes I)$, by positivity. In particular $\|w_j\|=1$ on the support of $\eta$ in this representation.

Put $k_I=\dim\operatorname{span}\{R_i:i\in I,\ y_i\ne0\}$. Take scalar coordinate slices in the auxiliary space. The output slices span a $k_I$-dimensional subspace supported on $I$, by the row rank of the array with rows $y_iR_i$. Every input slice lies in $\ker(I-X^*X)$ and is supported on $\operatorname{supp}\eta$. Thus $X$ is an isometry on the sum of all the input slice spaces. Their images for distinct blocks are orthogonal. This gives $\sum_{I\in J}k_I\le|\operatorname{supp}\eta|$. If $k_I=1$, the inverse identity places all $w_j$ with $\eta_j\ne0$ in that one line. For any row with $y_i\ne0$ in this block, $R_i^*w_i=0$ forces $\eta_i=0$. These missing indices are distinct across blocks. Consequently
$$
 4\ge\sum_{I\in J}\left(k_I+\mathbf1_{\{k_I=1\}}\right)\ge2|J| .
$$
The same argument works with $J_\lambda$. The constructions in Section 9, applied to the active blocks themselves, attain the blockwise bound whenever the active set has at most two members. The later proof also determines the value when more blocks have positive weight.

## 3. Estimates for specified rows

We need bounds for arbitrary specified indices, independently of their order in the output. The arguments in this section apply to contractions. Only the last bound requires joint Schur contractivity of two rows.

### 3.1. Any three rows

Let $I$ consist of three rows and let $l$ be the remaining index. Write $P=\sum_{i\in I}p_i$ and $r_i=|X_{il}|^2$, so $\sum_{i\in I}r_i\le1$. Splitting the input at column $l$ gives
$$
 \sqrt{d_i}\le\sqrt{(P-p_i)(1-r_i)}+\sqrt{(1-P)r_i}.
$$
Subtract the square of the right side from $1-p_i$ to obtain the square of
$\sqrt{(1-P)(1-r_i)}-\sqrt{(P-p_i)r_i}$.
The two vectors of square roots have squared norms at least $2(1-P)$ and at most $P$, respectively. The reverse triangle inequality gives
$$
 \sum_{i\in I} d_i
 \le 3-P-\big(\sqrt{2(1-P)}-\sqrt P\big)_+^2
 \le1+\sqrt2<29/12 . \tag{4}
$$
Here $v_+=\max(v,0)$. For $P\le2/3$ the middle expression is $1+2\sqrt{2P(1-P)}$. On the remaining interval it is at most $7/3$. Also $\sum_{i=1}^4d_i\le3$ by (3).

### 3.2. Any two rows

Specify $i,j$, write $K=[4]\setminus\{i,j\}$, and put
$$
 \Delta=2-d_i-d_j,\qquad P=p_i+p_j\le\Delta,\qquad
 r_u=1-\sum_{v\in K}|X_{uv}|^2\quad (u=i,j),\quad r_*=r_i+r_j .
$$
For $u=i,j$,
$$
 \sqrt{d_u}\le\sqrt{(P-p_u)r_u}+\sqrt{(1-P)(1-r_u)}.
$$
As above, the sum of the squares of the two differences
$\sqrt{(1-P)r_u}-\sqrt{(P-p_u)(1-r_u)}$ is at most $\Delta-P$. Taking norms gives
$$
 \sqrt{(1-P)r_*}\le\sqrt P+\sqrt{\Delta-P}.
$$
By the column norm bounds, the squared Frobenius norm on $K\times K$ is at most $r_*$. The output on rows $K$ from the other two columns has norm at most $\sqrt{2P}$ by the row norm bounds. Thus
$$
 \sum_{v\in K}d_v
 \le\big((1+\sqrt2)\sqrt P+\sqrt{\Delta-P}\big)^2
 \le(4+2\sqrt2)\Delta\le7\Delta . \tag{5}
$$
When the two rows of $K$ are jointly Schur contractive, applying their operator to the input restricted to columns $i,j$ bounds the first contribution by $\sqrt P$. In that case
$$
 \sum_{v\in K}d_v\le\big(2\sqrt P+\sqrt{\Delta-P}\big)^2\le5\Delta .
 \tag{6}
$$
The joint hypothesis in (6) concerns the complementary pair.

## 4. The Gram residual for a pair

For the rest of the three-block proof take singletons 1 and 2 and pair $3,4$. Set
$$
 A=d_1,\qquad B=d_2,\qquad U=d_3+d_4,\qquad
 \delta=2-A-U,\qquad m=\min(d_3,d_4).
$$
We will prove the following estimate directly, before using the dual certificate.
$$
 \boxed{A+U+B^3/27\le2.} \tag{11+}
$$
The singleton roles can be exchanged. The coefficient improves the earlier $1/64$ estimate in [Z, Section 6.1]. Section 9 gives a further consequence of Theorem 2. For (11+) it suffices by convexity to take $X$ unitary. If $U=0$ or $B=0$ the result is immediate.

### 4.1. A lower bound for a residual column

Take the unit row vectors $R_3,R_4$ and contractive columns $w_j$ in Section 2.3. Write
$$
 c_0^2=1-|R_3^*R_4|^2,\qquad
 W_j=\eta_j w_j,\qquad
 V_j=\sum_{i=3,4}\overline{X_{ij}}\,y_i R_i,\qquad c_0\ge0.
$$
By unitarity, the arrays $(\overline{X_{ij}}R_i)_{j=1}^4$ for $i=3,4$ are orthonormal. Their scalar products with $W$ are $y_3,y_4$, respectively. Thus $V$ is the orthogonal projection of $W$ onto their span and
$$
 \sum_j\|W_j-V_j\|^2=\sum_j\|W_j\|^2-U\le1-U. \tag{7}
$$
In particular $\sum_j\|W_j\|^2\ge U$, even if some column vectors have length less than one.

In columns 3 and 4, $W_j\perp R_j$ and
$$
 \sum_{j=3,4}\|W_j\|^2\ge U-p_1-p_2\ge B-\delta .
$$
Project each $V_j$ perpendicular to its $R_j$ in these columns. The combined squared norm after projection is
$c_0^2(d_4|X_{43}|^2+d_3|X_{34}|^2)\le c_0^2U$.
By (7), whenever $B\ge\delta$,
$$
 c_0\ge\sqrt{B-\delta}-\sqrt\delta. \tag{8}
$$
Put $Q=|X_{31}|^2+|X_{41}|^2$. We have $|X_{11}|^2\le1-A$ by the first row estimate with the diagonal omitted. Splitting the second output at column 1 gives
$$
 \sqrt B\le\sqrt{p_1}+\sqrt{1-|X_{21}|^2}
 \le\sqrt\delta+\sqrt{Q+\delta}.
$$
Here we used column unitarity. Squaring after subtracting $\sqrt\delta$ when $B\ge\delta$, and using $Q\ge0$ otherwise, gives
$$
 Q\ge B-2\sqrt{B\delta}. \tag{9}
$$

On the one hand, $\|V_1\|\le\sqrt{p_1}+\sqrt{1-U}\le\sqrt{2\delta}$. On the other, the Gram matrix of $y_3R_3,y_4R_4$ has trace $U$ and determinant $m(U-m)c_0^2$. Its smaller eigenvalue is at least the determinant divided by the trace. Evaluating on the coefficient column $(\overline{X_{31}},\overline{X_{41}})^t$ yields, for $U>0$,
$$
 \boxed{2\delta\ge\|V_1\|^2\ge m(1-m/U)c_0^2 Q.} \tag{R}
$$
Use (5) on row 1 and the larger output in the pair, so $B+m\le7(\delta+m)$. Apply (4) to rows 1, 2 and that same larger output. These give
$$
 m\ge (B-7\delta)/6,\qquad m\ge B-5/12-\delta . \tag{10}
$$

### 4.2. The coefficient $1/27$

Suppose $B>0$ and $\delta\le B^3/27$. We have $U\ge1-\delta$. If $B\le5/8$, then $\delta/B\le25/1728<1/64$. Equations (8)–(10) imply
$$
 m\ge19B/128,\qquad U\ge63/64,\qquad c_0^2\ge3B/4,\qquad Q\ge3B/4 .
$$
Indeed the squared bound in (8), divided by $B$, is $1-2\sqrt{\alpha(1-\alpha)}$ with $\alpha=\delta/B$. The function $m(1-m/U)$ increases on $[0,U/2]$ and is nondecreasing in $U$ for fixed $m$. Thus (R) has lower bound
$$
 \frac{19}{128}\left(1-\frac{(19/128)(5/8)}{63/64}\right)
 \left(\frac34\right)^2 B^3
 =\frac{17347}{229376} B^3>\frac{2}{27}B^3.
$$

If $B\ge5/8$ then $\delta/B\le1/27$. The second bound of (10) gives $m/B\ge1-2/3-1/27=8/27$. Also
$$
 U\ge26/27,\qquad
 c_0^2/B\ge1-2\sqrt{26}/27>31/50,\qquad
 Q/B\ge1-2/\sqrt{27}>61/100 .
$$
Using $B\le1$ in the factor involving $m/U$, we obtain the lower bound
$$
 \frac8{27}\left(1-\frac8{26}\right)\frac{31}{50}\frac{61}{100}B^3
 =\frac{1891}{24375}B^3>\frac2{27}B^3 .
$$
The two strict coefficient gaps are $9617/6193152$ and $769/219375$, respectively. Each case contradicts $2\delta\le2B^3/27$. This proves (11+) for unitaries and hence for contractions.

## 5. Excluding small outputs and normalizing the dual variables

We now prove Theorem 2. First take $X$ unitary. If a component of $(A,B,U)$ is zero, the claim follows from (3), with equality precisely when both other components are one. Assume therefore that all three are positive and that
$$
 A^3+B^3+U^3\ge2. \tag{11}
$$
Interchange the two singleton labels if necessary so that $A\ge B$.

### 5.1. The pair and the smaller singleton

Equation (6) gives $U\le5(2-A-B)$. For $0<U\le2/3$, maximizing $A^3+B^3$ subject to $A,B\le1$ and $A+B\le2-U/5$ gives
$$
 A^3+B^3+U^3\le1+(1-U/5)^3+U^3<2.
$$
After subtracting two and dividing by $U$, the right side gives $-3/5+3U/25+124U^2/125$, increasing and still negative at $2/3$. At that endpoint the upper bound is $2-178/3375$. Hence $U>2/3$.

Suppose $0<B\le1/16$. Since $A^3+U^3\le A+U$, (11) implies $\delta\le B^3\le1/4096$. At fixed $A+U=2-\delta$ the cube sum is at most $1+(1-\delta)^3$. Therefore
$$
 \delta(3-3\delta+\delta^2)\le B^3,\qquad
 \delta\le(2/5)B^3. \tag{12}
$$

The nonnegative unit vectors $u=(|X_{1j}|)_j$ and $v=(|\eta_j|)_j$ have scalar product at least $\sqrt A$. For each $j$,
$$
 |u_j^2-v_j^2|\le\tfrac12\sum_k |u_k^2-v_k^2|
 \le\tfrac12\|u-v\|\,\|u+v\|\le\sqrt{1-A}.
$$
The first inequality uses the zero sum of the differences. By (7) and Cauchy–Schwarz,
$$
 U-1+p_2\le\|W_2\|^2,\qquad
 \|V_2\|^2\le U(|X_{32}|^2+|X_{42}|^2)\le1-|X_{12}|^2.
$$
Thus $\|W_2\|^2\le1-|X_{12}|^2+2\sqrt\delta+\delta$. Combining the estimates gives
$$
 2p_2\le1+3\sqrt\delta+2\delta<17/16.
$$
In columns 3 and 4 the squared norm of $W$ is now at least $U-p_1-p_2\ge15/32-\delta$. Repeating the projection in (8) gives
$$
 c_0\ge\sqrt{15/32-\delta}-\sqrt\delta\ge2/3-1/64,\qquad c_0^2>2/5 .
$$
Also $Q\ge B(1-2B)\ge7B/8$ by (9), and $m\ge83B/512$ by (10). Since $U\ge4095/4096$ and $B\le1/16$, monotonicity on $[0,U/2]$ gives
$$
 m(1-m/U)\ge\frac{83B}{512}
 \left(1-\frac{83}{512\cdot16}\frac{4096}{4095}\right)>\frac{3B}{20}.
$$
By (12) and (R),
$$
 \frac{B^2}{20}\ge2\delta\ge
 \frac{3B}{20}\frac25\frac{7B}{8}=\frac{21B^2}{400},
$$
a contradiction. In particular $B>1/16$. This step uses the residual (R) directly and is independent of the later consequence of Theorem 2.

### 5.2. A polygon of dual directions

For $a,b,c\ge0$ define
$$
 K(a,b,c)=\max_{(1)}\big(a\sqrt A+b\sqrt B+c\sqrt U\big)
$$
for $1\mid2\mid34$, allowing **all** tests without any order restriction in this maximum. Each summand is a nonnegative multiple of a norm of a linear output, so the maximum may be taken over unitaries. As a supremum of linear functions of its arguments, $K$ is convex.

At a hypothetical test satisfying (11) choose
$$
 D=A^{5/2}+B^{5/2}+U^{5/2},\qquad
 (a,b,c)=D^{-1}(A^{5/2},B^{5/2},U^{5/2}).
$$
Then $a+b+c=1$ and
$$
 \frac{a\sqrt A+b\sqrt B+c\sqrt U}{\|(a,b,c)\|_{6/5}}
 =(A^3+B^3+U^3)^{1/6}\ge2^{1/6}. \tag{13}
$$
As $D\ge A^3+B^3+U^3\ge2$, all three coefficients are at most $1/2$. Using the individual bounds on the other two summands in each denominator gives
$$
 b>\frac{(1/16)^{5/2}}{2+(1/16)^{5/2}}=\frac1{2049}>\frac1{2500},
 \qquad c>\frac{(2/3)^{5/2}}{2+(2/3)^{5/2}}>\frac3{20}.
$$
For the last comparison, $(2/3)^5-(6/17)^2=500/70227>0$. Since $a\ge b$ and $c=1-a-b$, the following closed polygon contains every required direction.
$$
 \boxed{
 \frac1{2500}\le b\le\frac{17}{40},\qquad
 \max(b,1/2-b)\le a\le\min(1/2,17/20-b).
 } \tag{Q4b}
$$
It suffices to prove the strict inequality
$$
 K(a,b,c)<2^{1/6}\|(a,b,c)\|_{6/5} \tag{14}
$$
throughout this polygon.

## 6. Column estimates with complex phases

### 6.1. The matrix for the pair

Fix a unitary test and a unit vector $\beta=(\beta_3,\beta_4)^t$ attaining $|\beta^*(y_3,y_4)^t|=\sqrt U$. When $U=0$ choose any unit vector. Swapping rows 3 and 4 together with their columns, input entries and Gram labels if needed, take $s=|\beta_3|^2\ge1/2$. This leaves the singleton labels and all three block squares unchanged.

For $i,k\in\{3,4\}$ put
$$
 M_{ik}=\overline{\beta_i}\beta_k R_i^*R_k,\qquad
 r_j=(\overline{X_{3j}},\overline{X_{4j}})^t.
$$
The coefficient of $\eta_j$ in the scalar output $\beta^*(y_3,y_4)^t$ is the inner product of $\sum_{i=3,4}\beta_i\overline{X_{ij}}R_i$ with $w_j$, with the first argument conjugated. Its modulus is bounded by $\sqrt{r_j^*Mr_j}$. Thus $M$ is a complex positive semidefinite Gram matrix with diagonal $s,1-s$, trace one, eigenvalues $q,1-q$ and determinant
$$
 D_0=q(1-q)=s(1-s)c_0^2,\qquad 0\le q\le1/2.
$$
The off-diagonal phase is retained in the form $r_j^*Mr_j$.

For column 3, $R_3^*w_3=0$. Projecting perpendicular to $R_3$ replaces the bound by $\sqrt{r_3^*Nr_3}$, where
$$
 N=\operatorname{diag}(0,(1-s)c_0^2)
   =\operatorname{diag}(0,D_0/s)\preceq M .
$$
The order follows by orthogonal projection, or by the Schur complement of $s>0$. The rank of $N$ is at most one. It is zero when $q=0$, including $s=1$. We use $M_j=M$ for $j\ne3$ and $M_3=N$. Ignoring the additional restriction in column 4 gives a valid upper bound.

### 6.2. A bound on one closed eigenvalue interval

Fix $0\le l<h\le1/2$ and consider only tests and maximizing vectors $\beta$ with $q\in[l,h]$. In this section $h$ as an interval endpoint is a scalar. Choose positive numbers $x,y,z$ and shifts $t_j>-\min(x,y,zl)$ for $1\le j\le4$. Here $y$ in a price triple denotes a scalar, whereas $y_i$ still denotes an output. Then $zM+t_j I$ is positive definite. Define
$$
 F_j(t)=
 \begin{cases}
 \dfrac{l}{zl+t}, & t\le0,\\[5pt]
 \dfrac{1-l}{z(1-l)+t}, & t>0,\ j\ne3,\\[5pt]
 \dfrac{h(1-h)(z+2t)}{z^2 h(1-h)+t(z+t)}, & t>0,\ j=3 .
 \end{cases} \tag{15}
$$

We claim that $M_j\preceq F_j(t)(zM+tI)$ for each permissible shift $t$. For $M$ itself the largest generalized eigenvalue is the larger of the two values of $\lambda/(z\lambda+t)$ at the eigenvalues of $M$. This quotient decreases for negative $t$, is constant for $t=0$ on positive eigenvalues, and increases for positive $t$. Thus the first two bounds follow, also for $N\preceq M$ when $t\le0$. If $l=0$ every permitted shift is strictly positive, so the first line is never used at $l=0$.

For $N$ and $t>0$ the only possible nonzero eigenvalue of $(zM+tI)^{-1/2}N(zM+tI)^{-1/2}$ is its trace, which equals
$$
 \frac{D_0}{s}\frac{zs+t}{z^2D_0+t(z+t)}
 =\frac{D_0(z+t/s)}{z^2D_0+t(z+t)} .
$$
This expression is zero for $D_0=0$. It increases with $D_0$ for fixed $s$ and $t>0$. Use $D_0\le h(1-h)$ and $1/s\le2$ to get the last line of (15). The argument includes the endpoint $q=1/2$.

Suppose for every column $j$ that
$$
 \boxed{
 \frac{a^2\mathbf1_{\{j\ne1\}}}{x+t_j}
 +\frac{b^2\mathbf1_{\{j\ne2\}}}{y+t_j}
 +c^2 F_j(t_j)\le1 .
 } \tag{C4}
$$
By the zero diagonal, the entrywise bounds and the triangle inequality, the quantity $a\sqrt A+b\sqrt B+c\sqrt U$ is at most $\sum_j|\eta_j|L_j$, where
$$
 L_j=a\mathbf1_{\{j\ne1\}}|X_{1j}|
       +b\mathbf1_{\{j\ne2\}}|X_{2j}|
       +c\sqrt{r_j^*M_jr_j}.
$$
Apply the matrix bound and then Cauchy–Schwarz with the three coefficients whose squares occur in (C4). We obtain
$$
 L_j^2\le(x+t_j)|X_{1j}|^2+(y+t_j)|X_{2j}|^2
                   +r_j^*(zM+t_jI)r_j .
$$
A second Cauchy–Schwarz inequality, now using $\|\eta\|_2=1$, bounds the squared objective by $\sum_jL_j^2$. Since $\sum_jr_jr_j^*=I_2$, the paired contribution of $zM$ sums to $z\operatorname{Tr} M=z$. Each shift multiplies the squared norm of a full unit column. Therefore
$$
 (a\sqrt A+b\sqrt B+c\sqrt U)^2
 \le R=x+y+z+\sum_{j=1}^4 t_j. \tag{16}
$$
This is a bound on the specified interval of $q$. The choices of prices and shifts may change from interval to interval. For a finite cover of $[0,1/2]$ at a fixed vertex, $K(a,b,c)^2$ is bounded by the maximum of the corresponding values of $R$.

## 7. From rational inequalities to all dual directions

### 7.1. Bands and an affine lower bound

Use the following endpoints $b_i$ in increasing order and the following positive numbers $w_i$ for the consecutive bands, starting with $i=0$.
$$
 \begin{aligned}
 (b_i)_{i=0}^{11}
 &=\frac1{20000}(8,25,80,250,500,1000,2000,3000,4000,5000,7000,8500),\\
 (w_i)_{i=0}^{10}
 &=\frac1{1000}(278,350,441,521,600,695,778,842,891,970,1048).
 \end{aligned}
$$
At each of $b_i,b_{i+1}$ use both endpoints of the allowed interval for $a$ in (Q4b), and set $c=1-a-b$. The lower and upper boundaries change slope only at $b=1/4$ and $b=7/20$, respectively. Both are band endpoints. Thus each closed band is the convex hull of these four visits, allowing coincidence at the rightmost endpoint. There are 44 visits and 23 distinct $(a,b)$ vertices. A shared endpoint may use a different $w$ on its two visits in adjacent bands.

Fix a band and write $w=w_i$. At each visit and on every closed eigenvalue interval in its cover, Appendix A establishes (C4) and
$$
 \boxed{(2+w^6)R^3<2(1-b+wb)^6.} \tag{C4'}
$$
All values of $R$ are positive. By (16) and the finite cover at this visit,
$$
 K(a,b,c)<2^{1/6}\frac{1-b+wb}{(2+w^6)^{1/6}} .
$$
The right side is affine on the band since $w$ is fixed. Convexity of $K$ extends the strict upper bound from the visits to their convex hull. Hölder's inequality against $(1,w,1)$ bounds the affine expression by $2^{1/6}\|(a,b,c)\|_{6/5}$. This proves (14). Using the affine bound before interpolation is important because the norm itself is convex.

### 7.2. Exact verification and its scope

The first verification in Appendix A uses an adaptive cover with 149 closed intervals counted over the 44 visits. It checks adjacency and both endpoints separately at every visit. The number of intervals by band, in order, is
$$
 (22,22,18,16,14,12,10,9,10,10,6).
$$
Their total length counted with visits is 22. This length is a consistency check. The endpoint and adjacency tests establish the coverage. Of the 596 shifts, 521 are positive and 75 are negative.

For clarity, define the **column slack** as one minus the left side of (C4) and the **final slack** as $2(1-b+wb)^6-(2+w^6)R^3$. All 596 column slacks are nonnegative. Exactly two are zero, at the same geometric vertex on two adjacent bands. Both occur at
$$
 (a,b,c)=(1/2,1/4,1/4),\quad [l,h]=[0,1/4],\quad
 j=2,\quad (x,y,z)=(11/32,5/48,5/32),\quad t_2=1/32 .
$$
The two nonzero terms in (C4) are $2/3$ and $1/3$. The band parameters are $891/1000$ and $970/1000$. Equality is allowed here.

All 149 **final** slacks are strictly positive. Their exact minimum is
$$
 \frac{4333093087441868019833578757892941293994861993464893}
 {86764009686224489822431776667712094208000000000000000000}
 >\frac1{25000}.
$$
It occurs at $(a,b,c,w)=(399/800,1/800,1/2,7/20)$ and $[l,h]=[1/64,1/32]$. The bound $1/25000$ refers to (C4') alone in this verification.

The second verification uses the same polygon and affine comparisons with a different cover, a different list of prices and a different shift search. At every visit it takes the eight fixed intervals $[i^2/128,(i+1)^2/128]$, $0\le i<8$. All 1,408 column slacks exceed $10^{-6}$ and all 352 final slacks exceed $57/10^6$. Either verification suffices. The only tested finite data are bounds on whole eigenvalue intervals and polygon vertices. Inequality (15) and convexity extend them to the continuous parameters.

### 7.3. Equality for all contractions

Equations (13) and (14) contradict one another. This excludes every positive triple satisfying (11) for a unitary test. The cases with a zero component were settled at the start of Section 5.

For a general contraction write $X=\sum_\nu\theta_\nu X_\nu$ with positive weights summing to one and unitary $X_\nu$. Keep $Z,\eta$ fixed. As a real function of the complex output vector $y$, the function
$$
 \Phi(y)=|y_1|^6+|y_2|^6+\|(y_3,y_4)\|_2^6
$$
is strictly convex. Indeed the sixth power of the Euclidean norm is strictly convex on each block, and two distinct vectors differ in at least one block. Therefore
$$
 \Phi((Z\circ X)\eta)
 \le\sum_\nu\theta_\nu\Phi((Z\circ X_\nu)\eta)\le2 .
$$
If the left side is two, every contributing unitary attains two and all their output vectors coincide. Thus the equality triple for $X$ is a permutation of $(1,1,0)$. The construction in Section 9 realizes each of the three choices of the zero block. This proves Theorem 2.

## 8. The four singleton blocks

Write the four output squares in decreasing order as $a\ge b\ge c\ge d$. These letters are local to this section. Set $t=2-a-b$.

If $0\le t\le1/6$, apply (4) and (5) to obtain $c+d\le7t$ and $c\le5/12+t$. Since $a,b\le1$,
$$
 \begin{aligned}
 a^3+b^3+c^3+d^3
 &\le1+(1-t)^3+(c+d)c^2\\
 &\le1+(1-t)^3+7t(5/12+t)^2\\
 &=2-t\left(257/144-53t/6-6t^2\right)\le2.
 \end{aligned}
$$
The parenthesis decreases to $7/48$ at $1/6$. Equality requires $t=0$ and gives $(1,1,0,0)$.

If $t\ge1/6$, the first one, two, three and four partial sums are at most $1,11/6,29/12,3$ by (3)–(5). These are the partial sums of $(1,5/6,7/12,7/12)$. For a decreasing nonnegative vector $v$ and $u\ge0$, the sum $\sum_j(v_j-u)_+$ is the maximum, over $k$ including zero, of the first $k$ partial sum minus $ku$. Partial-sum comparison thus compares these sums for every $u$. Integrate against $6u\,du$ on $[0,\infty)$ and use $6\int_0^\infty u(x-u)_+\,du=x^3$. It follows that
$$
 a^3+b^3+c^3+d^3\le1+(5/6)^3+2(7/12)^3=569/288<2 .
$$
This proves the unweighted singleton upper bound and identifies its equality outputs, up to permutation.

## 9. Weights, witnesses and the complete classification

### 9.1. Upper bound for each partition

Of the fifteen partitions, one has a single block, seven have two blocks, six have three blocks and one has four blocks. With at most two blocks (3) gives $\sum_I s_I^3\le2$. Theorem 2 handles the six partitions with block sizes $2,1,1$, by simultaneous relabeling. Section 8 handles the last partition. Hence for all fifteen partitions and all nonnegative weights, choosing any block $I_*$ attaining $H_{(1)}$ gives
$$
 \begin{aligned}
 \sum_I m_I^3
 &\le \sum_I H_I^6s_I^3\\
 &\le (H_{(1)}^6-H_{(2)}^6)s_{I_*}^3+H_{(2)}^6\sum_I s_I^3\\
 &\le H_{(1)}^6+H_{(2)}^6 .
 \end{aligned} \tag{17}
$$
No division by a weight occurs. This includes ties and $H_{(2)}=0$.

### 9.2. Attainment and the role of phases

For at least two blocks select distinct blocks attaining the two largest maxima, with any consistent choice in a tie. Choose one row of maximal weight in each selected block. On these rows and the complementary two columns put
$$
 Z_{\rm rect}=\begin{pmatrix}1&1\\1&-1\end{pmatrix},
 \qquad X_{\rm rect}=Z_{\rm rect}/\sqrt2,
 \qquad \eta_{\rm cols}=(1,1)^t/\sqrt2 ,
$$
with all other entries zero. The disjoint row and column labels guarantee zero diagonal. Each block has at most one nonzero row and is Schur contractive. The rectangular part of $X$ is unitary between the two coordinate planes. Both selected output squares are one and every other square is zero. This also gives every equality triple of Theorem 2 by choosing the two blocks arbitrarily. With one block use a single off-diagonal matrix unit in $Z$ and $X$, with the input on its column and the row of greatest weight. If all weights vanish, the zero symbol suffices. This proves (Q4).

The signs in this construction also show why complex phases must be retained in the upper bound. In the preceding rectangle, as a full symbol $Z$ has $\sigma(Z)=\sqrt2$ by this witness and the upper bound from its two individual rows. The entrywise modulus $|Z|$ is a rectangular mask of norm one, acting by left and right coordinate compression. In particular one cannot justify the four-point upper bound by replacing a general symbol with its entrywise modulus.

More precisely, after relabeling, suppose $d_1=d_2=1$. Then $p_1=p_2=0$. Equality in the row norm and Cauchy–Schwarz bounds implies, for $i=1,2$ and $j=3,4$,
$$
 |X_{ij}|=|\eta_j|,\qquad X_{ij}=y_i\overline{Z_{ij}}\overline{\eta_j},
$$
with $|Z_{ij}|=1$ whenever $\eta_j\ne0$. The two rows have norm one and are orthogonal by positivity of $I-XX^*$. Both remaining input entries must therefore be nonzero. Orthogonality forces $p_3=p_4=1/2$ and $Z_{13}Z_{24}/(Z_{14}Z_{23})=-1$. This necessity concerns two individual saturated rows.

For completeness, (17) also characterizes equality at fixed weights. If $H_{(2)}>0$, equality forces $\sum_I s_I^3=2$. Equations (3), (Q4a) and Section 8 imply that exactly two blocks have $s_I=1$ and the rest have $s_I=0$. The two blocks must have the two largest maxima, counted with multiplicity. Within them, every row with nonzero output must have maximal weight in its block, by equality in $m_I\le H_I^2s_I$. Conversely these conditions suffice. If $H_{(1)}>H_{(2)}=0$, only the single positive block has to saturate, with its output supported on its maximizing rows. If $H_{(1)}=0$ every test attains zero.

### 9.3. Which partitions maximize?

Relabel the weights so that $h_1\ge h_2\ge h_3\ge h_4$. By (Q4) the full maximum is $h_1^6+h_2^6$, attained by separating the first two points. If $h_2=0$, every partition attains it. Otherwise let $S_*=\{i:h_i\ge h_2\}$ and $m=|S_*|$. The largest block maximum always equals $h_1$. The second equals $h_2$ exactly when $S_*$ meets at least two blocks. Joining all the points of $S_*$ into one object identifies the nonmaximizing partitions with the partitions of $5-m$ objects.

| Weight condition | Nonmaximizing partitions | Maximizing partitions |
|---|---:|---:|
| $h_2=0$ | 0 | 15 |
| $h_2>0$ and $m=2$ | 5 | 10 |
| $h_2>0$ and $m=3$ | 2 | 13 |
| $h_2>0$ and $m=4$ | 1 | 14 |

In particular when $h_2>h_3$, four bipartitions, five three-block partitions and the singleton partition attain the optimum. The crossing partition $13\mid24$ is one of them. This completes Theorem 1.

For any fixed integer $m_0\ge2$, the same value $h_1^6+h_2^6$ is the sixth power of
$$
 \sup\left\{
 \left(\sum_{\ell=1}^{m_0}\|\xi a_\ell\|^{3/2}\right)^{2/3}
 :\ \|\xi\|\le1,\quad a_\ell\in[0,\infty)^4,\quad
 \sum_{\ell=1}^{m_0} a_\ell\le h
 \right\},
$$
where the last comparison is coordinatewise. To see this, fill unused mass in one term. The original term is the enlarged term multiplied by a positive contraction, so the norm of its product cannot decrease by this enlargement. For each $i$ with $h_i>0$ assign a label randomly with probabilities given by the filled coefficients at $i$ divided by $h_i$. At a zero weight choose any label. For fixed $\xi$ the filled tuple of products is the expectation of the partition tuple, so convexity of its $\ell^{3/2}$ norm gives a deterministic assignment with at least that value. Discard empty labels. Conversely, any partition with at most $m_0$ blocks gives a feasible tuple after padding with zero terms. Two labels suffice to attain the extremal value. With one label the sixth power is $h_1^6$.

### 9.4. An a posteriori strengthening

By convexity of the cube and (Q4a),
$$
 \frac{(A+U)^3}{4}\le A^3+U^3\le2-B^3 .
$$
Taking a cube root and using the tangent bound at one for the concave cube root gives
$$
 \boxed{A+U\le2(1-B^3/2)^{1/3}\le2-B^3/3.} \tag{18}
$$
Thus the coefficient $1/3$ follows from the theorem. The direct $1/27$ argument and the small-output exclusions did not assume (18). We make no claim here of optimality of the coefficient in (18).

## Appendix A. Reproducible rational certificates

The following self-contained Python 3 program uses only rational and integer arithmetic. It requires the standard library and enabled assertions. It reads no data files. The first run builds the adaptive certificate, and the second builds the fixed eight-interval certificate at every visit. Column indices in the program run from 1 to 4.

The routine `triples` tries a finite ordered list of positive triples $(x,y,z)$. For the adaptive run it bisects the interval from $-\min(x,y,zl)$ to $1$ twenty-two times for each column, retaining an admissible right endpoint with nonnegative slack. It accepts the first triple with positive final slack. If no triple works it bisects the eigenvalue interval. For the fixed run it searches a grid of mesh $10^{-6}$ above the same strict lower bound. It requires column slack greater than $10^{-6}$ and accepts the first triple with final slack greater than $1/25000$. In this second run the interval endpoints, trial order and search grid are independent of the adaptive output.

These searches only locate witnesses. A verifier checks every accepted shift, clears the three positive denominators in (C4), and checks (C4') by integer cross multiplication. In particular the proof does not need any optimality of the chosen shifts or any inference from failed trials. Each cover must start at zero, have successive endpoints equal, and end at $1/2$ at each visit. Splitting an interval introduces no exceptional untested point because the comparison in (15) holds on closed intervals.

```python
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("This verification requires enabled assertions.")

half = F(1, 2)
edges = [F(n, 20000) for n in
         (8, 25, 80, 250, 500, 1000, 2000, 3000, 4000, 5000, 7000, 8500)]
weights = [F(n, 1000) for n in
           (278, 350, 441, 521, 600, 695, 778, 842, 891, 970, 1048)]
grid = 10**6
eps = F(1, grid)


def visits():
    assert len(edges) == len(weights) + 1 == 12
    assert edges[0] == F(1, 2500) and edges[-1] == F(17, 40)
    assert F(1, 4) in edges and F(7, 20) in edges
    for index, w in enumerate(weights):
        assert edges[index] < edges[index + 1] and w > 0
        for b in edges[index:index + 2]:
            left = max(b, half - b)
            right = min(half, F(17, 20) - b)
            assert left <= right
            for a in (left, right):
                c = 1 - a - b
                assert 0 < b <= a <= half and F(3, 20) <= c <= half
                yield index, (a, b, c, w)


def triples(vertex, lo, fixed):
    a, b, c, w = vertex
    base = (F(1, 6), F(1, 6), F(2, 5))

    def tilted(r):
        y = b*b*(1 + c/(a*(1-r))) + r*a*c*lo
        return a*(a+c), y, c*(a+c)

    def reduced(j):
        k = a*c*F(j-1, j)
        return a*a+k, b*b*(1+c*c/k), c*c+k

    if fixed:
        yield tilted(F(1, 4))
        yield tilted(half)
        for j in (6, 16, 45):
            yield reduced(j)
        yield base
    else:
        yield base
        for j in (2, 4, 8, 16, 3, 32, 64, 128):
            yield reduced(j)
        yield tilted(F(1, 4))
        yield tilted(half)


def slack(vertex, interval, prices, j, t):
    a, b, c, w = vertex
    lo, hi = interval
    x, y, z = prices
    assert t > -min(x, y, z*lo)
    if t <= 0:
        factor = lo/(z*lo+t)
    elif j == 3:
        det = hi*(1-hi)
        factor = det*(z+2*t)/(z*z*det+t*(z+t))
    else:
        factor = (1-lo)/(z*(1-lo)+t)
    value = 1 - c*c*factor
    if j != 1:
        value -= a*a/(x+t)
    if j != 2:
        value -= b*b/(y+t)
    return value


def shift(vertex, interval, prices, j, fixed):
    x, y, z = prices
    lower = -min(x, y, z*interval[0])

    def good(t):
        g = slack(vertex, interval, prices, j, t)
        return g > eps if fixed else g >= 0

    assert good(F(1))
    if fixed:
        left, right = (lower*grid)//1, grid
        while right - left > 1:
            mid = (left+right)//2
            if good(F(mid, grid)):
                right = mid
            else:
                left = mid
        chosen = F(right, grid)
    else:
        left, right = lower, F(1)
        for _ in range(22):
            mid = (left+right)/2
            if good(mid):
                right = mid
            else:
                left = mid
        chosen = right
    assert chosen > lower and good(chosen)
    return chosen


def search(vertex, interval, fixed):
    a, b, c, w = vertex
    for prices in triples(vertex, interval[0], fixed):
        assert min(prices) > 0
        shifts = tuple(shift(vertex, interval, prices, j, fixed)
                       for j in range(1, 5))
        R = sum(prices) + sum(shifts)
        assert R > 0
        margin = 2*(1-b+w*b)**6 - (2+w**6)*R**3
        if margin > (F(1, 25000) if fixed else 0):
            return prices, shifts, margin
    return None


def adaptive(vertex, lo=F(0), hi=half, depth=0):
    witness = search(vertex, (lo, hi), False)
    if witness is not None:
        yield (lo, hi), witness
        return
    assert depth < 8
    middle = (lo+hi)/2
    yield from adaptive(vertex, lo, middle, depth+1)
    yield from adaptive(vertex, middle, hi, depth+1)


def squared_grid(vertex):
    for i in range(8):
        interval = (F(i*i, 128), F((i+1)**2, 128))
        witness = search(vertex, interval, True)
        assert witness is not None
        yield interval, witness


def verify(vertex, interval, witness, fixed):
    # Check the accepted data without relying on the search decisions.
    a, b, c, w = vertex
    lo, hi = interval
    prices, shifts, margin = witness
    x, y, z = prices
    assert 0 <= lo < hi <= half and min(prices) > 0
    assert len(shifts) == 4
    slacks = []
    for j, t in enumerate(shifts, 1):
        assert x+t > 0 and y+t > 0 and z*lo+t > 0
        if t <= 0:
            num, den = lo, z*lo+t
        elif j != 3:
            num, den = 1-lo, z*(1-lo)+t
        else:
            num = (hi-hi*hi)*(z+2*t)
            den = z*z*(hi-hi*hi)+t*z+t*t
        assert den > 0
        common = den*(x+t)*(y+t)
        raw = (den-c*c*num)*(x+t)*(y+t)
        if j != 1:
            raw -= den*a*a*(y+t)
        if j != 2:
            raw -= den*b*b*(x+t)
        assert raw >= 0
        if fixed:
            assert grid*raw > common
        g = raw/common
        assert g == slack(vertex, interval, prices, j, t)
        slacks.append(g)
    R = x+y+z+sum(shifts)
    assert R > 0
    # Integer check of (C4') with b = i/e, w = u/v and R = r/s.
    i, e = b.numerator, b.denominator
    u, v = w.numerator, w.denominator
    r, s = R.numerator, R.denominator
    diff = 2*((e-i)*v+i*u)**6*s**3 - (2*v**6+u**6)*r**3*e**6
    assert diff > 0 and F(diff, (e*v)**6*s**3) == margin
    return slacks


def run(fixed):
    vertices = list(visits())
    assert len(vertices) == 44
    assert len({v[:2] for _, v in vertices}) == 23
    assert len({v for _, v in vertices}) == 43
    bands = [0]*11
    gaps, finals, zeros, times = [], [], [], []
    length = F(0)
    cover = squared_grid if fixed else adaptive
    for index, vertex in vertices:
        end = F(0)
        for interval, witness in cover(vertex):
            lo, hi = interval
            assert lo == end
            end = hi
            length += hi-lo
            bands[index] += 1
            prices, shifts, margin = witness
            times.extend(shifts)
            finals.append((margin, vertex, interval))
            values = verify(vertex, interval, witness, fixed)
            gaps.extend(values)
            for j, g in enumerate(values, 1):
                if g == 0:
                    zeros.append((vertex, interval, prices, j, shifts[j-1]))
        assert end == half
    assert length == 22 and len(gaps) == 4*len(finals)
    least, where, span = min(finals)
    if fixed:
        assert bands == [32]*11 and len(finals) == 352
        assert min(gaps) > eps and least > 57*eps and not zeros
    else:
        assert bands == [22, 22, 18, 16, 14, 12, 10, 9, 10, 10, 6]
        assert len(finals) == 149
        assert sum(t > 0 for t in times) == 521
        assert sum(t < 0 for t in times) == 75
        assert zeros == [((half, F(1, 4), F(1, 4), w), (0, F(1, 4)),
                          (F(11, 32), F(5, 48), F(5, 32)), 2, F(1, 32))
                         for w in (F(891, 1000), F(970, 1000))]
        assert where == (F(399, 800), F(1, 800), half, F(7, 20))
        assert span == (F(1, 64), F(1, 32))
        assert least == F(
            4333093087441868019833578757892941293994861993464893,
            86764009686224489822431776667712094208000000000000000000)
        assert least > F(1, 25000)
    print("fixed" if fixed else "adaptive", len(vertices), len(finals),
          len(gaps), len(zeros), length)
    print("minimum column slack", min(gaps))
    print("minimum final slack", least)


run(False)
run(True)
```

The first output line of each run gives the method, the number of vertex visits, the number of eigenvalue intervals, the number of column inequalities, the number of column equalities and the total length with multiplicities. The next two lines report the exact minima.

```text
adaptive 44 149 596 2 22
minimum column slack 0
minimum final slack 4333093087441868019833578757892941293994861993464893/86764009686224489822431776667712094208000000000000000000
fixed 44 352 1408 0 22
minimum column slack 75528294940349119499/75186533860221603636998874
minimum final slack 19232968036961674006227314224042241/335809307344896000000000000000000000000
```

## Related manuscripts and scope

[T] *The exact critical row weight for the three-point right $G_p$ constant at $p=3/2$*, 24 December 2026, Sections 1.1, 1.3 and 1.4. These sections give the row convention, finite tests and Gram criterion. The comparison of absolute values specific to three points is not used here.

[Z] *Adding points of weight zero to the right $G_{3/2}$ problem and the five-point asymptotics*, working paper, 24 December 2026, Sections 2 and 4–6. The four-point results there include the singleton formula, the residual with coefficient $1/64$ and sufficient weight conditions for the pair with two singletons. Theorem 1 removes the weight restrictions in that case.

This paper concerns four points. The mathematical argument for (Q4) and the full English manuscript, including both exact rational certificates, passed independent written audits. Peer review, Lean verification, comparison with external primary sources and an assessment of novelty and priority remain outstanding.
