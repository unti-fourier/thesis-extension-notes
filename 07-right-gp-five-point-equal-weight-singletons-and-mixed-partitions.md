# Five equally weighted points for the right $G_{3/2}$ constant

*The exact singleton value and strict bounds for two mixed partitions*

*Extension 7 · English working paper · 24 December 2026*

**Status.** The mathematical arguments for the singleton value and the two strict comparisons passed an independent written audit with the endpoint convention in (G5). The full English manuscript, including the exact certificate in Appendix A, also passed an independent written mathematical audit. There has been no peer review, Lean verification, external primary-source check or assessment of priority.

**Abstract.** For five equally weighted points, the sixth power of the right $G_{3/2}$ norm for the partition into singletons is $64/25$. A complex conference matrix attains this value. In every maximizing scalar test, twice the test matrix $X$ is a complex conference matrix. The partitions of types $3+1+1$ and $2+1+1+1$ have strictly smaller values. We obtain the upper bounds by normalizing a support function on a simplex. An analytic estimate treats the uniform direction, and an exact integer certificate treats the remaining directions. For a block of several rows, a compression of a complex Gram matrix bounds the sum of its column costs. We explain why assigning those costs individually can fail. A doubly stochastic relaxation for the remaining type $2+2+1$ exceeds $64/25$. Its witness cannot come from a contraction, and the maximum over all partitions remains open here.

## 1. Results

Let $[5]=\{1,2,3,4,5\}$ and let $\mathcal P$ be any partition of $[5]$ into nonempty blocks. We work over the complex numbers with the right module $E_\pi$ of Section 2. For the indicator $e_I$ of a block $I$ and a nonnegative weight vector $h$ define
$$
 T_{\mathcal P}(h)=
 \sup_{\xi\in E_\pi,\ \|\xi\|\le1}
 \left(\sum_{I\in\mathcal P}\|\xi\,h e_I\|^{3/2}\right)^{2/3}.
$$
All blocks use the same $\xi$. Write $D_5(h)$ for the value with five singleton blocks. From now on $h=\mathbf1=(1,1,1,1,1)$. We suppress this argument when using a subscript of block sizes. Permutation invariance follows from the scalar reduction below, including for unequal representation multiplicities.

**Theorem 1 (singletons).** For every choice of the five nonzero Hilbert spaces in Section 2,
$$
 \boxed{D_5(\mathbf1)^6=64/25.} \tag{Q5}
$$
Every maximizing scalar test $(Z,X,\eta)$ of (1) has $d_i=4/5$ and $|\eta_i|^2=1/5$ for all five indices. The matrix $2X$ is a complex conference matrix of order five, meaning that it has zero diagonal, unimodular entries off the diagonal and product with its adjoint equal to $4I_5$. No real $X$ attains this value.

**Theorem 2 (one block of several rows).** For every partition of either indicated type,
$$
 \boxed{T_{3+1+1}^6<64/25,\qquad T_{2+1+1+1}^6<64/25.} \tag{M5}
$$
The estimates hold for arbitrary complex tests satisfying the joint Schur contraction condition on the larger block.

There are 52 partitions of five points. The following table records what the results imply for the equal-weight problem. All comparisons are for sixth powers.

| Block sizes | Count | Conclusion |
|---|---:|---|
| $5$, $4+1$, $3+2$ | $1+5+10$ | At most $2$ by the individual block bounds |
| $3+1+1$ | 10 | Strictly below $64/25$ |
| $2+1+1+1$ | 10 | Strictly below $64/25$ |
| $1+1+1+1+1$ | 1 | Exactly $64/25$ |
| $2+2+1$ | 15 | The exact value and comparison with $64/25$ are unresolved here |

Sections 2 and 3 give the reduction and the normalized dual problem. Section 4 proves the lower bound and the analytic estimate for the singletons. Sections 5 and 6 handle the joint block. Section 7 explains the finite proof, with a complete verifier in Appendix A. Section 8 finishes both theorems. Section 9 examines the limitation of a relaxation for $2+2+1$.

## 2. The right action and its scalar formulation

### 2.1. A common input for the blocks

Let $\mathcal H=\bigoplus_{i=1}^5 K_i$ with each $K_i$ a nonzero complex Hilbert space, possibly infinite dimensional. Let $\pi(a)=\bigoplus_i a(i) I_{K_i}$ for $a\in\mathbb C^5$, put $S=B(\mathcal H)$ and let $\mathcal R=\pi(\mathbb C^5)'=\bigoplus_i B(K_i)$. Write $\mathcal V$ for the space of bounded $\mathcal R$-bimodule maps $L:S\to S$ vanishing on $\mathcal R$, with the ordinary operator norm. For trace-class $t$ use the pairing $\langle x\otimes t,L\rangle=\operatorname{Tr}(tL(x))$. The quotient and its right action are
$$
 E_\pi=(S\widehat\otimes_{\rm proj} S_1(\mathcal H))/\mathcal V_\perp,
 \qquad [x\otimes t]a=[x\otimes t\pi(a)].
$$
Here $\mathcal V_\perp$ is the common kernel of the pairings against $L\in\mathcal V$. The ambient dual of this Banach projective tensor product consists of the bounded maps from $S$ to $S_1(\mathcal H)^*=S$. Testing the bimodule and vanishing identities against trace-class operators shows that $\mathcal V$ is weak-star closed. Thus $E_\pi^*=\mathcal V$. The adjoint action $L\mapsto\pi(a)L$ preserves $\mathcal V$, establishes that the quotient action is well defined and weights the output rows.

On scalar matrices let $\circ$ be the entrywise product and let $\sigma(Z)=\max_{\|X\|\le1}\|Z\circ X\|$ in the Euclidean operator norm. A map in $\mathcal V$ preserves the corners $B(K_j,K_i)$ by bimodularity. Rank-one projections on both sides show that the map acts on a matrix unit by a scalar. Partial isometries identify the scalars throughout each corner, and rank-one compressions determine the matrix coefficients of every operator there. The diagonal scalars vanish. Conversely any zero-diagonal symbol $Z$ gives such a map.

Its norm equals $\sigma(Z)$. Indeed, for input and output testing vectors in $\mathcal H$, choose a unit direction in each summand along the corresponding component, with an arbitrary direction for a zero component. Compressing a contraction between the two resulting isometries from $\mathbb C^5$ gives a scalar contraction. The pairing after applying the map equals the pairing of the Schur product against the two vectors of component lengths. This gives the upper bound. Embedding a scalar contraction along one unit vector in each summand gives the reverse bound.

Let $Z_I$ retain the rows indexed by $I$ and set the other rows to zero. The scalar tests are
$$
 \begin{gathered}
 Z,X\in M_5(\mathbb C),\quad \eta\in\mathbb C^5,\quad
 Z_{ii}=0,\quad \sigma(Z_I)\le1\quad(I\in\mathcal P),\\
 \|X\|\le1,\qquad \|\eta\|_2=1 .
 \end{gathered} \tag{1}
$$
Define
$$
 y=(Z\circ X)\eta,\qquad d_i=|y_i|^2,\qquad
 s_I=\sum_{i\in I}d_i,\qquad p_i=|\eta_i|^2 .
$$
Then
$$
 \boxed{T_{\mathcal P}(\mathbf1)^6=\max_{(1)}\sum_{I\in\mathcal P}s_I^3.} \tag{2}
$$

To prove this formula, dualize $\xi\mapsto(\xi e_I)_I$ with target $\ell^{3/2}(\mathcal P,E_\pi)$. Its adjoint combines independent symbols on the blocks with nonnegative factors $\omega_I$ satisfying $\sum_I\omega_I^3=1$. Restriction to output rows is contractive and the restricted symbol itself belongs to the dual. A block with multiplier zero may use the zero symbol. With the factors fixed, the squared norm is the maximum of $\sum_I\omega_I^2s_I$ using a single contraction and a single input across the blocks. Hölder duality maximizes this expression over the factors to give $(\sum_I s_I^3)^{1/3}$, proving (2).

Testing matrix units gives $|Z_{ij}|\le1$. The test sets in (1) are compact. Omitting the diagonal in each row and using joint Schur contractivity in each block gives
$$
 0\le d_i\le1-p_i,\qquad 0\le s_I\le1. \tag{3}
$$
For a single row the entrywise modulus bound by one also suffices for Schur contractivity, by taking the Euclidean norm of the row. For several rows the joint condition in (1) is essential.

### 2.2. The Gram criterion

We give the finite-dimensional argument to specify precisely the condition on a joint block. A Schur contraction has a representation
$$
 Z_{ij}=R_i^*w_j,\qquad \|R_i\|=1,\qquad \|w_j\|\le1 \tag{4}
$$
on the rows in that block. Different blocks may use different vector spaces. Conversely, (4) implies contractivity by compressing $X\otimes I$ with the maps sending standard basis vectors to $e_j\otimes w_j$ on the input side and $e_i\otimes R_i$ on the output side.

For necessity, pad the given block by zero rows. Let $D_a$ denote a diagonal matrix with diagonal $a$. Trace duality gives
$$
 \sigma(Z)=\max_{P,Q}\|D_P^{1/2} Z D_Q^{1/2}\|_1 ,
$$
where $P,Q$ range over probability vectors and the norm on the right is the trace norm. To see this, pair the Schur product against two unit vectors and absorb their component phases in diagonal unitaries. Maximizing the resulting linear functional over $X$ gives the trace norm, which is unchanged by transposition and conjugation.

Consider the possible diagonals of positive semidefinite matrices with off-diagonal blocks $Z,Z^*$. This set is nonempty, convex, upward closed and closed, since bounded diagonals bound every entry. If the vector of all ones were absent, strict separation would give nonnegative vectors $a,b$ for which the infimum of the weighted diagonal sum exceeds $\sum a_i+\sum b_j$. Upward closure forces nonnegative coefficients. Increasing them all by a small positive constant preserves the strict gap and permits diagonal congruence.

The infimum then equals $2\|D_a^{1/2} Z D_b^{1/2}\|_1$. Indeed, factoring the scaled off-diagonal block as $UV^*$ reduces the minimum trace to the minimum of $\|U\|_F^2+\|V\|_F^2$, where $\|\cdot\|_F$ is the Frobenius norm. The inequality $2\|UV^*\|_1\le 2\|U\|_F\|V\|_F\le\|U\|_F^2+\|V\|_F^2$ follows by trace duality and Cauchy–Schwarz. Splitting the singular values into square roots attains equality. The trace formula with $\sigma(Z)\le1$ bounds the infimum by $2\sqrt{(\sum a_i)(\sum b_j)}\le\sum a_i+\sum b_j$, a contradiction. A completion with diagonal one gives the Gram vectors. Only the column norm upper bound will be needed.

## 3. Support functions and normalization

For nonnegative dual coefficients $b=(b_I)_{I\in\mathcal P}$ set
$$
 K_{\mathcal P}(b)=\max_{(1)}\sum_I b_I\sqrt{s_I},\qquad
 C_*=(64/25)^{1/6}.
$$
This support function is positively homogeneous and convex in $b$. For any test with some $s_I>0$, choose
$$
 b_I=\frac{s_I^{5/2}}{\sum_J s_J^{5/2}},
 \qquad
 \frac{\sum_I b_I\sqrt{s_I}}{\|b\|_{6/5}}
 =\left(\sum_I s_I^3\right)^{1/6}. \tag{5}
$$
If all blocks have zero output the objective vanishes and no normalization is needed. Thus we seek
$$
 K_{\mathcal P}(b)\le C_*\|b\|_{6/5},\qquad
 b_I\ge0,\qquad \sum_I b_I=1. \tag{6}
$$
For Theorem 2 we seek strict inequality throughout this closed simplex. Compactness of (1) then gives strict inequality for the maximum in (2) by applying (5) to a maximizing test.

For fixed $Z,\eta$, the support objective is a nonnegative sum of norms of linear functions of $X$. Every square contraction is a finite convex combination of unitaries. This follows from a singular value decomposition by writing the diagonal matrix of singular values in $[0,1]$ as a convex combination of diagonal sign matrices. Consequently the support maximum may be taken over unitaries. This step allows signed column coefficients in later estimates. Formula (5) and the equality analysis apply to all contractions.

We use simultaneous permutations of input coordinates, columns, rows and blocks to order coefficients of singleton blocks. For five singletons the whole coefficient vector is ordered. For a single larger block with $n$ singleton blocks, write
$$
 b=(a_1,\ldots,a_n,c),\qquad
 a_1\ge\cdots\ge a_n\ge0,\quad c\ge0,\quad \sum_i a_i+c=1 .
$$
There is no ordering requirement between $c$ and the $a_i$. The support function is always maximized over the full test set, independently of any ordering of the resulting outputs.

Here is the interpolation principle behind the certificate. On each closed subsimplex choose a single nonnegative nonzero vector $w$. Suppose that for every vertex $b$ of this subsimplex we have
$$
 K_{\mathcal P}(b)<C_*\,\frac{w\cdot b}{\|w\|_6}. \tag{7}
$$
The right side is linear in $b$. Convexity extends the strict inequality to every convex combination of the vertices, and Hölder's inequality then gives (6) strictly. This order of the two steps matters because the norm in (6) is itself convex. The proof uses one fixed $w$ per subsimplex. The auxiliary estimates proving (7) may depend on the vertex.

## 4. The five singleton blocks

### 4.1. Attainment

Let $\omega$ be a primitive cube root of unity. Take the circulant matrix $C$ with first row $(0,1,\omega,\omega,1)$, shifting one place to the right on successive rows. Each squared row norm is four. For each nonzero cyclic shift the three nonzero terms of the correlation are $1,\omega,\overline\omega$ in some order. They sum to zero. Hence $CC^*=4I_5$.

Let $J_5$ be the all-ones matrix and use
$$
 X=C/2,\qquad Z=\overline C,\qquad
 \eta=5^{-1/2}(1,1,1,1,1)^t .
$$
Every row of $Z$ satisfies its singleton Schur bound and $Z$ has zero diagonal. The matrix $X$ is unitary and $Z\circ X=(J_5-I_5)/2$. It follows that
$$
 d_1=\cdots=d_5=4/5,\qquad
 \sum_i d_i^3=5(4/5)^3=64/25. \tag{8}
$$

### 4.2. A scalar column inequality

For the singleton partition write $c=(c_i)_{i=1}^5$ for the dual vector, in decreasing order, and $K_5$ for the support function. The zero diagonal, the entrywise bounds and Cauchy–Schwarz in the input give
$$
 K_5(c)^2\le\max_{X\ {\rm unitary}}
 \sum_{j=1}^5\left(\sum_{i\ne j}c_i |X_{ij}|\right)^2.
$$
Choose real row prices $g_i$ and column shifts $y'_j$ such that
$$
 g_i+y'_j>0\quad\text{for all }i,j,\qquad
 \sum_{i\ne j}\frac{c_i^2}{g_i+y'_j}\le1
 \quad\text{for each }j .
$$
Weighted Cauchy–Schwarz bounds the $j$th square by $\sum_i(g_i+y'_j)|X_{ij}|^2$, adding the nonnegative diagonal term. Summing and using unit row and column norms gives
$$
 \boxed{K_5(c)^2\le\sum_i g_i+\sum_j y'_j.} \tag{C5}
$$
The target in squared form is
$$
 F(c)=C_*^2\|c\|_{6/5}^2=
 4\cdot5^{-2/3}\left(\sum_i c_i^{6/5}\right)^{5/3}.
$$

### 4.3. An analytic neighborhood of the uniform point

Suppose $c_5\ge m_0=3/20$. Then $c_i\in[3/20,2/5]$. Set
$$
 \delta_j=1/5-c_j,\qquad
 t_j=\frac{m_0\delta_j}{4m_0-\delta_j},\qquad
 g_i=\frac45c_i,\qquad y'_j=\frac45 t_j .
$$
Here $-1/5\le\delta_j\le1/20$, $4m_0-\delta_j\ge11/20$ and $t_j\ge-3/80$. In particular every relevant denominator is positive. Even when $t_j<0$, the derivative of $u\mapsto t_j u/(u+t_j)$ is $t_j^2/(u+t_j)^2\ge0$. Hence
$$
 t_j\sum_{i\ne j}\frac{c_i}{c_i+t_j}
 \ge\frac{4t_jm_0}{m_0+t_j}=\delta_j .
$$
It follows that $\sum_{i\ne j} c_i^2/(c_i+t_j)\le 1-c_j-\delta_j=4/5$. This verifies the column hypotheses of (C5). As $\sum_j\delta_j=0$,
$$
 t_j=\frac{\delta_j}{4}
      +\frac{\delta_j^2}{4(4m_0-\delta_j)}
 \quad\Longrightarrow\quad
 K_5(c)^2\le\frac45+\frac4{11}\sum_j\delta_j^2 . \tag{9}
$$

For the reverse comparison, the second derivative of $u^{6/5}$ is $(6/25)u^{-4/5}$. Taylor's inequality about $1/5$ gives
$$
 \sum_i c_i^{6/5}\ge5^{-1/5}+
 \frac3{25}(2/5)^{-4/5}\sum_i\delta_i^2 .
$$
Use the tangent to $v^{5/3}$ at $5^{-1/5}$ in $F$ to obtain
$$
 F(c)\ge\frac45+\frac45\,2^{-4/5}\sum_i\delta_i^2 .
 \tag{10}
$$
The coefficient in (10) exceeds $4/11$, as is seen by raising both positive numbers to the fifth power. Thus (6) is strict throughout this region except at the uniform point.

At $c_i=1/5$ the shifts vanish, every column sum in (C5) equals one and the right side of (C5) is $4/5$. The test in (8) attains this squared support value. This describes equality at the uniform direction. Elsewhere a particular column estimate may be an equality even when the final support comparison is strict.

## 5. A block of two or three rows

Let the first $n$ rows be singletons and let $I=\{n+1,\ldots,5\}$ have size $m=5-n\in\{2,3\}$. Use $(a_1,\ldots,a_n,c)$ as in Section 3. In particular $c$ is now a scalar. Let $X$ be unitary.

### 5.1. The Gram matrix and the diagonal constraint

Take a unit vector $\beta\in\mathbb C^m$ with $|\beta^*y_I|=\|y_I\|_2$. If $y_I=0$ any unit vector works. In the Gram representation (4) for $I$, put
$$
 M_{ik}=\overline{\beta_i}\beta_k R_i^*R_k\quad(i,k\in I),
 \qquad r_j=(\overline{X_{ij}})_{i\in I}.
 \tag{11}
$$
The auxiliary vectors $\beta_iR_i$ have Gram matrix $M\succeq0$ with trace one. The coefficient of $\eta_j$ in $\beta^*y_I$ is the inner product of $\sum_{i\in I}\beta_i\overline{X_{ij}}R_i$ with $w_j$, conjugate linear in the first argument. Its modulus is bounded by $\sqrt{r_j^*Mr_j}$. This keeps the complex off-diagonal phases of $M$.

For $j\in I$ we also know $R_j^*w_j=0$. Projecting the first argument perpendicular to $R_j$ gives the following valid upper bound $\sqrt{r_j^*N_jr_j}$, with $e_j$ now the coordinate vector in the block.
$$
 N_j=
 \begin{cases}
 M-\dfrac{Me_je_j^*M}{M_{jj}},&M_{jj}>0,\\[5pt]
 M,&M_{jj}=0 .
 \end{cases} \tag{12}
$$
When $\beta_j=0$ the second line retains the uncompressed bound, which suffices. It avoids division by zero. Always $0\preceq N_j\preceq M$. Use $N_j=M$ also for $j\notin I$.

### 5.2. Spectral estimate with the rank-one endpoint

Let $\lambda$ be the largest eigenvalue of $M$. For $\lambda>1/2$ choose a unit eigenvector $v$ for $\lambda$ and put $h_j=|v_j|^2$. In this section $h_j$ denotes a squared component of $v$ and all physical row weights remain one. Define
$$
 \boxed{
 \|N_j\|\le U_\lambda(h_j),\qquad
 U_\lambda(s)=
 \begin{cases}
 \dfrac{\lambda(1-\lambda)}
       {1-\lambda+(2\lambda-1)s},&1/2<\lambda<1,\\[6pt]
 1,&\lambda=1,\ s=0,\\
 0,&\lambda=1,\ s>0 .
 \end{cases}
 }\quad(j\in I). \tag{G5}
$$
For $\lambda\le1/2$ we use $\|N_j\|\le1/2$.

To prove (G5), first take $1/2<\lambda<1$. If $M_{jj}=0$ then $h_j=0$ and $U_\lambda(0)=\lambda$. Otherwise (12) has the form $M^{1/2}P_jM^{1/2}$, where $P_j$ is the orthogonal projection perpendicular to $M^{1/2}e_j$. This matrix has the same norm as $P_jMP_j$, since the two products are $B^*B$ and $BB^*$ for $B=P_jM^{1/2}$.

The squared component of $M^{1/2}e_j$ along $v$ is $\lambda h_j$. Its squared component perpendicular to $v$ is at most $(1-\lambda)(1-h_j)$ because all other eigenvalues are at most $1-\lambda$. For a unit vector $z$ in the range of $P_j$ we therefore have
$$
 |v^*z|^2\le1-\frac{\lambda h_j}{M_{jj}}
 \le\frac{(1-\lambda)(1-h_j)}
          {\lambda h_j+(1-\lambda)(1-h_j)} .
$$
Substitute this estimate in
$z^*Mz\le(1-\lambda)+(2\lambda-1)|v^*z|^2$
to obtain the first line of (G5).

If $\lambda=1$ then $M=vv^*$. Formula (12) yields $N_j=0$ for $h_j>0$ and $N_j=M$ for $h_j=0$. Both cases are needed. For example, $M=\operatorname{diag}(1,0)$ at its second index gives $\|N_j\|=1$, while the rational expression in the first line would give $0/0$.

### 5.3. Prices and signed column shifts

Choose nonnegative singleton row prices $x_i$ and a block price $\gamma\ge0$, with $x_i>0$ if $a_i>0$ and $\gamma>0$ if $c>0$. For each column we seek a shift $t$ for which $x_i+t\ge0$ for every singleton and $\gamma M+tI_m\succeq0$. We omit terms with zero coefficient. Whenever a numerator is positive we require a positive denominator.

By the input norm and the triangle inequality, the support objective for the given test satisfies
$$
 \begin{aligned}
 \sum_{i=1}^n a_i|y_i|+c\|y_I\|_2
 &\le \sum_{j=1}^5|\eta_j|L_j,\\
 L_j&=\sum_{\substack{1\le i\le n\\i\ne j}}a_i|X_{ij}|
       +c\sqrt{r_j^*N_jr_j}.
 \end{aligned} \tag{13}
$$
For $t\ge0$ and $N_j\preceq uI_m$, the inequalities $N_j\preceq M$ and $tN_j\preceq tuI_m$ give
$$
 (\gamma u+t)N_j\preceq u(\gamma M+tI_m).
 \tag{14}
$$
If $u=0$ then $N_j=0$ and the block term is zero. If $c=0$ the block term also disappears.

We allow $t<0$ only on a singleton column for $m=2$. In that case $N_j=M$. Use a positive lower bound $u$ on the smaller eigenvalue, so $M\succeq uI_m$. Now $tM\preceq tuI_m$ gives (14) again, and we require $\gamma u+t>0$. The reversal of the spectral bound with the sign of $t$ is essential.

When
$$
 \sum_{\substack{1\le i\le n\\ i\ne j,\ a_i>0}}
       \frac{a_i^2}{x_i+t}
 +\frac{c^2u}{\gamma u+t}\le1 , \tag{15}
$$
with the zero conventions just given, (14) and Cauchy–Schwarz yield
$$
 L_j^2\le
 \sum_{i=1}^n(x_i+t)|X_{ij}|^2+r_j^*(\gamma M+tI_m)r_j .
$$
The summands on the right include the unused nonnegative diagonal term on a singleton column. In a block column the sum in (15) contains all positive singleton coefficients.

Write $t_j$ for admissible shifts for the five actual columns. A second application of Cauchy–Schwarz in (13), followed by $\sum_j r_jr_j^*=I_m$, gives
$$
 \left(\sum_{i=1}^n a_i|y_i|+c\|y_I\|_2\right)^2
 \le\sum_i x_i+\gamma+\sum_{j=1}^5 t_j . \tag{16}
$$
Here the matrix price contributes $\gamma\operatorname{Tr} M=\gamma$. Each shift multiplies a full column of squared norm one. It remains to bound the total of the shifts for $j\in I$ uniformly over the eigenvectors.

## 6. The sum of the block column costs

### 6.1. A scalar function and its two curvature properties

Keep the dual coefficients and row prices fixed. For $t\ge0$ set
$$
 A(t)=\sum_{i:\,a_i>0}\frac{a_i^2}{x_i+t},\qquad
 T(u)=\min\left\{t\ge0:
 A(t)+\frac{c^2u}{\gamma u+t}\le1\right\},\quad u\ge0 .
 \tag{17}
$$
The last fraction is defined to be zero when $c=0$ or $u=0$, including $t=0$. At $u=0$ the compressed quadratic form has vanished. This convention comes from the column estimate. It does not require a joint limit of the fraction as $u,t$ approach zero. In this section $T$ without a partition subscript means the scalar function in (17).

**Lemma 1.** The function $T$ is nondecreasing and concave on $[0,\infty)$. The function $v\mapsto T(1/v)$ is convex on $(0,\infty)$.

**Proof.** For fixed $u$ the feasible set is a nonempty closed ray. The left side of the inequality in (17) is nondecreasing in $u$ for every $t$, so $T$ is nondecreasing. If $c=0$ then $T$ is constant. If $c>0$ and $A(0)+c^2/\gamma\le1$, then $T$ vanishes identically. These cases prove both assertions immediately.

In the remaining case let $t_0=T(0)$, $B(t)=1-A(t)$ and $D_0(t)=c^2-\gamma B(t)$. For every $u>0$ the minimum is a positive root of the equality in (17) and is strictly larger than $t_0$. Indeed the left side is greater than one at $t_0$ and is strictly decreasing to zero for fixed $u>0$. At the root $B>0$ and $D_0>0$. Solving for $u$ and $1/u$ gives
$$
 f(t)=\frac{tB(t)}{D_0(t)}=u,\qquad
 V(t)=\frac{c^2/B(t)-\gamma}{t}=\frac1u .
 \tag{18}
$$
These formulas hold on the interval $t>t_0$ where $D_0(t)>0$. On this interval $B'\ge0$, $B''\le0$ and
$$
 2B'+tB''=2\sum_{i:\,a_i>0}\frac{a_i^2x_i}{(x_i+t)^3}\ge0.
$$
In particular
$$
 \begin{aligned}
 f'&=\frac{B}{D_0}+\frac{tc^2 B'}{D_0^2}>0,\\
 f''&=\frac{c^2(2B'+tB'')}{D_0^2}
      +\frac{2tc^2\gamma(B')^2}{D_0^3}\ge0 .
 \end{aligned} \tag{19}
$$
Its increasing inverse $T$ is concave on the positive half-line. For any $t>t_0$ we have $A(t)<1$, and the block term tends to zero as $u$ decreases to zero. Hence $T(u)\to t_0$, which extends concavity to zero.

For $G=c^2/B-\gamma$, one has $G>0$, $G'\le0$ and
$G''=c^2(2(B')^2-BB'')/B^3\ge0$ on the root interval. Thus
$$
 V'<0,\qquad V''=G''/t-2G'/t^2+2G/t^3>0 .
$$
The inverse of this decreasing convex function is convex, since its second derivative is $-V''/(V')^3$ evaluated at the inverse point. That inverse is $v\mapsto T(1/v)$. This proves the lemma. $\square$

### 6.2. From the top eigenspace to a total bound

Suppose $1/2<\lambda<1$. The actual column $j\in I$ may use $t_j=T(U_\lambda(h_j))$ in (15) by (G5). Since
$$
 \frac1{U_\lambda(s)}=\frac{1-s}{\lambda}+\frac{s}{1-\lambda},
$$
Lemma 1 makes $s\mapsto T(U_\lambda(s))$ convex. The chord joining its endpoint values is an upper bound. Summing the chord inequalities and using $\sum_{j\in I}h_j=1$ yields
$$
 \sum_{j\in I}t_j\le (m-1)T(\lambda)+T(1-\lambda).
 \tag{20}
$$
For $\lambda=1$ at least one $h_j$ is positive. Use $T(0)$ on all indices with $h_j>0$ and $T(1)$ on the others. This gives (20) directly. At $\lambda=1/2$ every column may use $T(1/2)$.

Now fix a closed interval $[\ell,b]$ with $1/2\le\ell<b\le1$. For the singleton columns in Section 5.3 use $u=b$ for nonnegative shifts and $u=1-b$ for negative shifts. The latter can occur only for a two-row block with $b<1$. For $m=2$ the smaller eigenvalue is exactly $1-\lambda$. For the sum of block shifts use
$$
 \begin{array}{c|c}
 \text{block size}&\text{upper bound for }\sum_{j\in I} t_j\\ \hline
 2&T(\ell)+T(1-\ell)\\
 3&2T(b)+T(1-\ell).
 \end{array} \tag{21}
$$
For two rows, $\lambda\mapsto T(\lambda)+T(1-\lambda)$ is concave and symmetric about $1/2$, hence nonincreasing on $[1/2,1]$. For three rows it suffices to use monotonicity term by term in (20).

A three-row block also allows $\lambda<1/2$. Then all columns have the bound $u=1/2$ for nonnegative shifts and the block sum is at most $3T(1/2)$. The first interval in the cover starts at $\ell=1/2$. Its estimate $2T(b)+T(1/2)$ is at least $3T(1/2)$, and its singleton tests with $u=b$ also cover the smaller eigenvalues since their shifts are positive. Thus this first interval covers the entire lower range as well.

### 6.3. Why the bound is on a sum

For each test one first obtains admissible shifts for its actual block columns. Equation (21) bounds their sum. To bound a value $T(u)$ on the right of (21), the certificate may use any nonnegative shift satisfying (17) at that argument. It never needs to identify a physical column whose compressed norm equals that argument.

An individual assignment of the two endpoint costs can fail. Take
$$
 M=\begin{pmatrix}1/2&1/4\\1/4&1/2\end{pmatrix},
 \qquad c=1,\qquad a_i=0,\qquad \gamma=3/4.
$$
This Gram matrix arises from equal components of $\beta$ and two unit row vectors with inner product $1/2$. We have $\lambda=3/4$, $h_1=h_2=1/2$ in local block indices, and both compressions have norm $3/8$. Here $T(u)=u/4$. The smaller cost $T(1-\lambda)=1/16$ cannot be assigned to either column in (14)–(15) to give the required quadratic bound. In fact, for the first column $N_1=\operatorname{diag}(0,3/8)$, and
$$
 \det\left(\tfrac34 M+\tfrac1{16}I_2-N_1\right)
 =\frac7{16}\frac1{16}-\left(\frac3{16}\right)^2
 =-\frac1{128}.
$$
The other case is its coordinate swap. Yet
$$
 2T(3/8)=3/16\le T(3/4)+T(1/4)=1/4 .
$$
The sum in (20) has precisely the quantification needed in (16).

## 7. From a finite certificate to a bound on a continuum

### 7.1. The simplices

Let $r$ be the number of blocks, so $r=5,3,4$ in the order used by the verifier. We have $n=5$ for the singletons and $n=r-1$ in the two mixed cases. The normalized coefficient vector in Section 3 is denoted by $b$ again. For $1\le k\le n$ let $v_k\in\mathbb R^r$ have its first $k$ components equal to $1/k$ and all others zero. The ordered simplex is
$$
 \operatorname{conv}\{v_1,\ldots,v_5\}
 \quad\text{or}\quad
 \operatorname{conv}\{v_1,\ldots,v_n,e_r\}
 \tag{22}
$$
for the singleton and mixed problems, respectively. Indeed, for the ordered singleton entries $a_1,\ldots,a_n$, with $a_{n+1}=0$, the coefficient of $v_k$ is $k(a_k-a_{k+1})$. In the mixed case use the block coefficient $c$ on $e_r$. These coefficients are nonnegative and sum to one. This includes all faces with zero entries.

For a simplex with vertices $V_i,V_j$ and the other vertices fixed, replace $V_i$ in one child and $V_j$ in the other child by their midpoint. Both closed children lie in the parent. If the barycentric coordinates at $i,j$ are $\theta_i\le\theta_j$, use weight $2\theta_i$ at the midpoint and $\theta_j-\theta_i$ at $V_j$. The opposite ordering gives the other child. Thus the two children cover the parent, including the common face, and have disjoint relative interiors. The program chooses a longest edge, breaking ties by the largest ordered pair of indices. Each bisection is exact.

A five-singleton simplex whose vertices all satisfy $c_5\ge3/20$ is certified by Section 4.3 throughout. On every other accepted simplex the program tests (7) at all vertices for a single vector $w$. If this fails it splits the simplex. In particular (7) is never inferred from a collection of unrelated linear functionals at different vertices of the same simplex.

### 7.2. Prices on the integer grid

The verifier represents a vertex by an integer vector $X$ with $b=X/D$. Here $X$ denotes the grid coordinates, distinct from the test operator in (1). The parameters are
$$
 (D,H)=
 \begin{cases}
 (60\cdot 2^{18},20),&r=5,\\
 (60\cdot 2^{20},60),&r=3,4 .
 \end{cases} \tag{23}
$$
The coordinates of every required midpoint are integers, as checked before each split. If the simplex vertices are $X^{(1)},\ldots,X^{(r)}$, the common comparison direction is
$$
 w_i=\left\lfloor
 1024\left(\frac{\sum_{\nu=1}^r X_i^{(\nu)}}{rD}\right)^{1/5}
 \right\rfloor . \tag{24}
$$
Integer comparisons of fifth powers compute these floors. The only properties needed in (7) are that $w$ is fixed on the simplex, nonnegative and nonzero.

For the singleton coordinates write $f_i=X_i$ in decreasing order. In mixed problems put $C=X_r$. A row price is $kf_i/(HD)$, the mixed block price is $gC/(HD)$, and a shift is $t/(HD)$ with integer numerator $t$. For the five singleton blocks $13\le k\le20$. The mixed problems use the ordered list of integer pairs $(k,g)$ in Appendix A.

A positive singleton term in (C5) or (15) becomes
$$
 \frac1D\,\frac{H f_i^2}{k f_i+t}.
$$
For a spectral argument $u=v/64$ the block term becomes
$$
 \frac1D\,\frac{H C^2 v}{gCv+64t}. \tag{25}
$$
Skip zero coefficients and the block term with $v=0$. For a singleton column omit its diagonal singleton entry, and for a block cost query use every positive singleton coefficient. The program rounds each ratio inside the factor $1/D$ **up** to an integer and tests whether their sum is at most $D$. Hence every accepted test implies the unrounded inequality. The verifier also evaluates those inequalities directly with rational numbers.

### 7.3. Spectral intervals and negative shifts

In the mixed problems write the current eigenvalue interval as $[L/64,R/64]$, initially $[32/64,64/64]$. On a singleton column use $v=R$ when $t\ge0$ and $v=64-R$ when $t<0$. The other queries in the record bound the **sum** of the block costs by (21). Their arguments, expressed as integer numerators over 64, are
$$
 (L,64-L)\quad(m=2),\qquad
 (R,R,64-L)\quad(m=3).
$$
A record therefore uses five scalar tests. The last $m$ queries bound the right side of (21) and need no assignment to individual columns.

All searches return an integer strictly above the indicated lower endpoint. With five singleton blocks the lower endpoint is $-k f_n$. For a singleton column with $m=2$ it is
$$
 -\min\left(k f_n,\left\lfloor\frac{gC(64-R)}{64}\right\rfloor\right).
 \tag{26}
$$
All other searches have lower endpoint zero. Thus even with $t<0$ every singleton denominator is positive, including the unused diagonal coefficient in the quadratic majorant, and in the mixed case $gC(64-R)+64t>0$. In particular negative shifts require $C>0$ and $R<64$ in that case. With $R=64$, or a vanishing block coefficient, (26) forces a positive shift. The three-row block uses positive shifts throughout. A zero shift in a five-singleton test requires strictly positive row prices.

At each mixed vertex the verifier accepts a single record for a whole closed spectral interval or bisects that interval and checks both halves, down to units of $1/64$. If any required interval lacks a witness, the vertex test fails for this simplex. At accepted vertices the first left numerator is 32, the last right numerator is 64 and successive endpoints agree. Section 6.2 explains coverage below $1/2$ for the three-row block. The row prices may vary with the vertex and the spectral interval. For every unitary test, an appropriate record is available after choosing a norming vector and locating the largest eigenvalue of its Gram matrix. The reduction in Section 3 then gives the bound for the support maximum over all contractions.

### 7.4. The strict comparison

Let $P$ be the integer cost. It is $k\sum_i f_i$ plus the block term $gC$ when present, plus the five integer shifts, using the queries of Section 7.3. The squared support objective of any test covered by this record is at most $P/(HD)$ by (C5) or (16) and (21). At a mixed vertex one may take the largest of its finitely many such bounds for the full support function.

Set $z=\sum_i w_iX_i$. Every accepted record satisfies
$$
 P>0,\qquad z>0,\qquad
 P^3<
 \left\lfloor\frac{64 H^3 z^6}{25D^3\sum_i w_i^6}\right\rfloor .
 \tag{27}
$$
Consequently
$$
 \left(\frac{P}{HD}\right)^3
 <\frac{64}{25}\frac{(w\cdot b)^6}{\sum_i w_i^6} .
 \tag{28}
$$
The floor in (27) strengthens the sufficient test. The sixth root in (28) gives exactly (7) after taking the finite maximum over spectral records. No floating-point evaluation of a root is required.

### 7.5. Verification results

The complete program in Appendix A generates the witnesses and checks each accepted record over the rationals. It also verifies the midpoint identities, the consecutive spectral endpoints, the fifth-root floors and the integer volume ratios. The count of vertex visits includes repetitions across different simplices.

| Quantity | Five singletons | $3+1+1$ | $2+1+1+1$ |
|---|---:|---:|---:|
| Analytic leaves | 2 | 0 | 0 |
| Leaves using (7) | 60 | 32 | 402 |
| Greatest bisection depth | 13 | 7 | 14 |
| Vertex visits on leaves using (7) | 300 | 96 | 1,608 |
| Accepted records | 300 | 282 | 5,467 |
| Scalar column tests | 1,500 | 1,410 | 27,335 |
| Equalities before rounding | 121 | 19 | 59 |
| Negative shifts | 413 | 0 | 4,107 |
| Zero shifts | 57 | 0 | 0 |
| Total relative volume | 1 | 1 | 1 |

For the five singleton blocks each linear vertex visit uses one record. The other two counts include the spectral subintervals at each vertex. Every equality in the table is allowed in the column test. The comparison (28) is always strict. For the five-singleton linear leaves the right side minus the left side of (28) exceeds $1/6400$ in every record. This is a margin for the finite comparison on those leaves.

For each simplex the absolute determinant of its matrix of vertex rows gives a common multiple of its relative volume. Indeed the vertex rows have fixed coordinate sum $D$, so the cones from the origin to the simplices have the same height. Each depth-$d$ leaf has determinant magnitude $2^{-d}$ times that of its root. The two analytic leaves occupy $1/4096$ of the ordered five-singleton simplex. The recursive covering argument in Section 7.1 proves there are no gaps. The volume sums provide a separate consistency check.

## 8. Completion of the proofs

For the mixed partitions, every leaf satisfies the strict comparison (7) at all its vertices with its own common $w$. By interpolation, (6) is strict in every normalized direction, including the boundary. Equations (2) and (5) now give (M5) for every partition of these two types.

For the five singleton blocks, Section 7 gives strictness on the linear leaves. Equations (9)–(10) give strictness on the two analytic leaves except at the uniform point. Together with (8), these inequalities prove (Q5).

To classify the equality data asserted in Theorem 1, start with any maximizing test in (1). Its dual vector from (5) must be uniform, so the five $d_i$ are equal. Their cubes sum to $64/25$, forcing $d_i=4/5$ for every $i$. Since (3) gives $p_i\le1/5$ and $\sum_i p_i=1$, every $p_i=1/5$. For each row equality must hold throughout
$$
 |y_i|\le\sum_{j\ne i}|X_{ij}|\,|\eta_j|
 \le\left(\sum_{j\ne i}|X_{ij}|^2\right)^{1/2}\sqrt{1-p_i}
 \le\sqrt{1-p_i}.
$$
It follows that the off-diagonal part of the row has norm one and is proportional in modulus to the corresponding input magnitudes. Thus $X_{ii}=0$ and $|X_{ij}|=1/2$ off the diagonal. Since $I_5-XX^*$ is positive semidefinite with zero diagonal, it is zero. In particular this equality argument covers general contractions directly.

Conversely, any conference matrix $C$ of order five gives an attaining test by the choices of Section 4.1. For real $X$ the inner product of two distinct rows would be a sum of three numbers each equal to $\pm1/4$. Such a sum cannot vanish. This proves Theorem 1.

## 9. Two pairs and one singleton

### 9.1. A doubly stochastic relaxation

It remains to compare the type $2+2+1$ with the singleton value. By symmetry take the pairs $\{1,2\}$ and $\{3,4\}$ and singleton 5. For a unitary test the matrix of squared moduli is doubly stochastic. Relax the condition on the test operator to require only that its squared moduli form a doubly stochastic matrix. We keep the zero diagonal of the symbol and the joint Schur constraints.

Set
$$
 P=\frac1{20}
 \begin{pmatrix}
 0&7&6&7&0\\
 10&0&0&0&10\\
 6&7&0&7&0\\
 0&0&10&0&10\\
 4&6&4&6&0
 \end{pmatrix},\qquad
 p=(1/5,1/4,1/5,1/4,1/10).
 \tag{29}
$$
Each row and column of $P$ sums to one, and its diagonal is zero. In the relaxation take $X_{ij}=\sqrt{P_{ij}}$, $\eta_j=\sqrt{p_j}$. Within each pair take orthonormal Gram rows and the testing vector $\beta=(\sqrt{7/10},\sqrt{3/10})^t$. The resulting matrix in (11) is diagonal with entries $7/10,3/10$.

In each column of a given pair at most one entry of $P$ is nonzero. Use the Gram row of that entry as the column vector for the pair, or zero when both entries vanish. This makes the symbol equal to one along the support of the pair and preserves its zero diagonal. It is jointly Schur contractive by (4). Take the singleton symbol to be one off the diagonal and zero on the diagonal.

For each pair the projection onto the specified unit vector, and hence a lower bound for the output norm in the relaxation, is
$$
 \sqrt{3/100}+\sqrt{21/500}
       +2\sqrt{49/800}+\sqrt{3/200}>99/100 .
$$
The singleton output is $2/5+2\sqrt{3/40}>94/100$. Rounding the individual square roots down to multiples of $1/1000$ gives lower bounds $993/1000$ and $946/1000$, respectively. Therefore the relaxed sixth-power objective exceeds
$$
 2(99/100)^6+(94/100)^6
 =\frac{1286415039929}{500000000000}>\frac{64}{25}.
$$

Rows 2 and 4 have only column 5 in common. Whatever phases one assigns, the magnitude of their inner product is $1/2$. A contraction with these squared moduli would have all rows of norm one and so would be unitary. This is impossible. The witness disproves the proposed upper bound for the relaxation. It leaves the original comparison open.

### 9.2. A rank-one reduction for actual tests

There is a useful reduction when one of the two pairs has rank one in (11) for a **norming** vector $\beta$. It is important here to use a vector attaining the output norm. If the pair has zero output we may replace both its rows of the symbol by zero. If one component of a norming vector vanishes and the output is nonzero, the corresponding output component already vanishes, and that row of the symbol may be set to zero.

Otherwise both components of $\beta$ are nonzero. Rank one of the Gram matrix implies that the two unit Gram rows are proportional. The two symbol rows are therefore unimodular multiples of a common row $z$. The zero diagonal forces $z$ to vanish in both columns indexed by this pair. Absorb the two phases into the corresponding rows of $X$ and use the common symbol row on both. Now a unitary acting on just these two rows of $X$ rotates their output vector to a vector with one zero component, since the common row symbol commutes with this mixing of rows. Set the unused symbol row to zero. The new operator is still a contraction, each of the two separate rows is Schur contractive, and the other blocks are unchanged.

Splitting this pair into two singletons now preserves the sixth-power objective and gives a test of type $2+1+1+1$. By Theorem 2 such a test is strictly below $64/25$. Any test reaching or exceeding the singleton value in type $2+2+1$ would therefore require rank two for both pairs in their norming representations. No assertion of attainability in this remaining case is made.

## Appendix A. Exact integer and rational verification

The program below is a single self-contained Python 3.9 or later script using only the standard library. Run it with assertions enabled. It needs no data files or external solvers. It uses integer comparisons to find candidate prices and exact rational arithmetic to verify the accepted inequalities. The search rule only supplies witnesses. The proof uses the verified inequalities and the covering argument, with no assumption that the prices minimize the cost.

The code uses zero-based indices. The variable `r` counts blocks and `n` counts singleton rows. For a mixed partition, `j == n` requests a scalar cost from (17). The last $m$ entries of a mixed record implement (21). The program also checks the circulant correlations by reducing powers modulo $1+\omega+\omega^2$, the negative determinant from Section 6.3, and the rational bounds for (29).

```python
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations
from math import isqrt, prod

if not __debug__:
    raise RuntimeError("Enable Python assertions before running this proof.")

pairs = (
    (45,50),(48,42),(46,44),(48,39),(48,45),(45,42),
    (50,43),(50,47),(51,43),(45,44),(46,38),(48,49),
    (50,40),(51,39),(51,47),(55,46),(55,52),(42,39),
    (45,47),(47,53),(43,50),(43,46),(42,45),(41,43),
    (46,53),(40,42),(47,52),(48,54),(49,55),(43,43),
    (44,50),(40,40),(45,54),(44,47),(46,50),(41,48),
    (39,39),(46,55),(42,37),(42,35),(42,42),(40,37),
    (50,60),(51,50),(50,55),(55,60)
)


def ceil_ratio(a, b):
    assert a >= 0 and b > 0
    return (a+b-1)//b


def first_above(lo, hi, ok):
    # The lower endpoint is excluded. Only the returned upper bound is used.
    assert lo < hi
    while hi-lo > 1:
        mid = (lo+hi)//2
        if ok(mid):
            hi = mid
        else:
            lo = mid
    assert ok(hi)
    return hi


@lru_cache(None)
def shift(X, k, g, j, u):
    # Singletons have indices 0,...,n-1. Index n is a block cost query.
    f = X[:n]
    C = X[-1] if n < 5 else 0
    if n == 5:
        lower = -k*f[-1]
    elif j < n and n == 3:
        lower = -min(k*f[-1], g*C*(64-u)//64)
    else:
        lower = 0

    def valid(t):
        terms = sum(ceil_ratio(H*a*a, k*a+t)
                    for i, a in enumerate(f) if i != j and a)
        v = u if t >= 0 else 64-u
        if C and v:
            terms += ceil_ratio(H*C*C*v, g*C*v+64*t)
        return terms <= D

    return first_above(lower, H*D, valid)


@lru_cache(None)
def trial(X, k, g, L, R):
    cols = [shift(X, k, g, i, R) for i in range(n)]
    cost = k*sum(X[:n])
    if n < 5:
        cost += g*X[-1]
        if n == 3:
            cols += [shift(X, k, g, n, L), shift(X, k, g, n, 64-L)]
        else:
            cols += [shift(X, k, g, n, R)]*2 + [shift(X, k, g, n, 64-L)]
    return cost+sum(cols), k, g, tuple(cols)


def intervals(X, target, L=32, R=64):
    if n == 5:
        best = min(trial(X, k, 0, 0, 0) for k in range(13, 21))
        return [(0, 0, best)] if best[0]**3 < target else None
    for k, g in pairs:
        rec = trial(X, k, g, L, R)
        if rec[0]**3 < target:
            return [(L, R, rec)]
    if R-L == 1:
        return None
    M = (L+R)//2
    left = intervals(X, target, L, M)
    if left is None:
        return None
    right = intervals(X, target, M, R)
    return None if right is None else left+right


def root_simplex():
    S = [(D//i,)*i + (0,)*(r-i) for i in range(1, n+1)]
    if n < 5:
        S.append((0,)*n + (D,))
    assert all(sum(X) == D for X in S)
    return tuple(S)


def cover(S, depth=0):
    if n == 5 and all(20*X[-1] >= 3*D for X in S):
        yield S, depth, None, None
        return
    w = tuple(first_above(0, 1025,
              lambda t: r*D*t**5 > 1024**5*sum(column))-1
              for column in zip(*S))
    assert max(w) > 0 and min(w) >= 0
    factor = 25*D**3*sum(t**6 for t in w)
    data = []
    for X in S:
        z = sum(a*b for a, b in zip(X, w))
        target = (64*H**3*z**6)//factor
        witnesses = intervals(X, target)
        if witnesses is None:
            break
        data.append(witnesses)
    if len(data) == r:
        yield S, depth, w, data
        return
    assert depth < 20
    distance, i, j = max(
        (sum((a-b)**2 for a, b in zip(S[i], S[j])), i, j)
        for i, j in combinations(range(r), 2))
    twice = tuple(a+b for a, b in zip(S[i], S[j]))
    assert distance > 0 and all(t % 2 == 0 for t in twice)
    mid = tuple(t//2 for t in twice)
    for index in (i, j):
        child = S[:index] + (mid,) + S[index+1:]
        yield from cover(child, depth+1)


def volume(S):
    value = 0
    for perm in permutations(range(r)):
        inversions = sum(i > j for p, i in enumerate(perm)
                         for j in perm[p+1:])
        value += (-1)**inversions * prod(row[i] for row, i in zip(S, perm))
    return abs(value)


def verify_record(X, w, L, R, rec, counts):
    # Reconstruct unrounded inequalities at the actual rational prices.
    total, k, g, columns = rec
    assert len(columns) == 5 and total > 0
    if n == 5:
        assert L == R == g == 0 and 13 <= k <= 20
    else:
        assert (k, g) in pairs and 32 <= L < R <= 64
    a = [F(s, D) for s in X[:n]]
    c = F(X[-1], D) if n < 5 else F(0)
    x = [s*k/H for s in a]
    gamma = c*g/H
    bound = sum(x)+gamma
    for j, raw in enumerate(columns):
        t = F(raw, H*D)
        bound += t
        assert all(p+t > 0 for p in x)
        values = [s*s/(x[i]+t) for i, s in enumerate(a) if i != j]
        if n < 5:
            if j < n:
                if n == 2:
                    assert t > 0
                else:
                    assert gamma*(1-F(R, 64))+t > 0
                u = F(R, 64) if t >= 0 else 1-F(R, 64)
            else:
                assert t > 0
                if j == 4:
                    u = 1-F(L, 64)
                else:
                    u = F(L if n == 3 else R, 64)
            assert 0 <= u <= 1 and gamma*u+t > 0
            values.append(c*c*u/(gamma*u+t))
        assert min(values) >= 0 and sum(values) <= 1
        assert sum(-((-v*D)//1) for v in values) <= D
        counts["columns"] += 1
        counts["equalities"] += (sum(values) == 1)
        counts["negative"] += (t < 0)
        counts["zero"] += (t == 0)
    assert bound == F(total, H*D)
    z = sum(i*j for i, j in zip(w, X))
    assert z > 0
    rhs = F(64, 25)*F(z, D)**6/sum(b**6 for b in w)
    assert total**3 < (rhs*(H*D)**3)//1
    assert bound**3 < rhs
    if n == 5:
        assert rhs-bound**3 > F(1, 6400)
    counts["records"] += 1


def run(dimension):
    global r, n, D, H
    r = dimension
    n = 5 if r == 5 else r-1
    D, H = (60*2**18, 20) if n == 5 else (60*2**20, 60)
    trial.cache_clear()
    shift.cache_clear()
    base = root_simplex()
    whole = volume(base)
    assert whole > 0
    counts = Counter()
    size_sum = 0
    central_size = 0
    for S, depth, w, data in cover(base):
        v = volume(S)
        assert v * 2**depth == whole
        size_sum += v
        counts["depth"] = max(counts["depth"], depth)
        for X in S:
            assert sum(X) == D and min(X) >= 0
            assert tuple(sorted(X[:n], reverse=True)) == X[:n]
        if w is None:
            assert n == 5 and all(F(min(X), D) >= F(3, 20) for X in S)
            counts["central"] += 1
            central_size += v
            continue
        counts["linear"] += 1
        assert len(S) == len(w) == len(data) == r
        for t, column in zip(w, zip(*S)):
            assert F(t, 1024)**5 <= F(sum(column), r*D) < F(t+1, 1024)**5
        for X, records in zip(S, data):
            assert records
            counts["visits"] += 1
            end = 32
            for L, R, rec in records:
                if n < 5:
                    assert L == end
                    end = R
                verify_record(X, w, L, R, rec, counts)
            if n < 5:
                assert end == 64
            else:
                assert len(records) == 1
    assert size_sum == whole
    assert F(central_size, whole) == (F(1, 4096) if n == 5 else 0)
    fields = ("central", "linear", "depth", "visits", "records",
              "columns", "equalities", "negative", "zero")
    answer = tuple(counts[key] for key in fields)
    expected = {
        5: (2, 60, 13, 300, 300, 1500, 121, 413, 57),
        3: (0, 32, 7, 96, 282, 1410, 19, 0, 0),
        4: (0, 402, 14, 1608, 5467, 27335, 59, 4107, 0)
    }
    assert answer == expected[r]
    print(r, answer, "volume", F(size_sum, whole))


def examples():
    # Exponents of omega modulo three. None denotes a zero entry.
    row = (None, 0, 1, 1, 0)
    for shift_index in range(5):
        terms = Counter((v-row[(j+shift_index) % 5]) % 3
                        for j, v in enumerate(row)
                        if v is not None and row[(j+shift_index) % 5] is not None)
        assert (terms[0]-terms[2], terms[1]-terms[2]) == (
            4 if shift_index == 0 else 0, 0)
    assert 5*F(4, 5)**3 == F(64, 25)
    assert F(4, 5)**5 > 16*F(4, 11)**5
    # Failure of the individual assignment in the two-row illustration.
    assert F(7, 16)*F(1, 16)-F(3, 16)**2 == -F(1, 128)
    P = ((0,7,6,7,0), (10,0,0,0,10), (6,7,0,7,0),
         (0,0,10,0,10), (4,6,4,6,0))
    assert all(sum(v) == 20 for v in P)
    assert all(sum(v) == 20 for v in zip(*P))
    assert all(P[i][i] == 0 for i in range(5))
    assert [a*b for a, b in zip(P[1], P[3])] == [0,0,0,0,100]
    p = [F(v, 20) for v in (4,5,4,5,2)]

    def lower(terms):
        return sum(isqrt((10**6*q.numerator)//q.denominator) for q in terms)

    for i in (0, 2):
        terms = [u*F(7*x+3*y, 200) for u, x, y in zip(p, P[i], P[i+1])]
        assert lower(terms) == 993
    assert lower([u*F(x, 20) for u, x in zip(p, P[4])]) == 946
    assert 2*F(99, 100)**6+F(94, 100)**6 > F(64, 25)
    print("Exact examples passed")


examples()
for dimension in (5, 3, 4):
    run(dimension)
```

The lines following the example check give the block count, then a tuple and the relative volume. In order, the tuple records analytic leaves, linear leaves, maximum depth, linear vertex visits, accepted records, scalar column tests, unrounded column equalities, negative shifts and zero shifts.

```text
Exact examples passed
5 (2, 60, 13, 300, 300, 1500, 121, 413, 57) volume 1
3 (0, 32, 7, 96, 282, 1410, 19, 0, 0) volume 1
4 (0, 402, 14, 1608, 5467, 27335, 59, 4107, 0) volume 1
```

## Related manuscripts and verification scope

The three manuscripts listed here use the same right action and finite-test convention. The proofs above include the required reductions.

- *The exact critical row weight for the three-point right $G_p$ constant at $p=3/2$*, 24 December 2026, Section 1.3, for the quotient and the partition formula.
- *Adding points of weight zero to the right $G_{3/2}$ problem and the five-point asymptotics*, working paper, 24 December 2026, Section 2, for the common test and block Gram criterion.
- *All fifteen partitions for the four-point right $G_{3/2}$ constant*, working paper, 24 December 2026, Section 6, for the two-row column estimate with complex phases.

The independent written mathematical audit covered (Q5), the two strict bounds (M5) with the stated endpoint corrections, and the obstruction in the relaxation. The full English manuscript passed a separate independent written mathematical audit. The exact value for type $2+2+1$ and the maximum over all 52 partitions of five points remain unresolved in this paper. It has not been peer reviewed or verified in Lean. No external primary-source comparison or assessment of novelty or priority has been made.
