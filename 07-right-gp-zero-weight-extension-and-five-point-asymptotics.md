# Adding points of weight zero to the right $G_{3/2}$ problem and the five-point asymptotics

**Extension 7 · English research note in progress · 24 December 2026**

**Status.** The mathematical arguments presented here incorporate the corrections from two independent written checks. **Independent written mathematical audit of the full English manuscript (24 December 2026) — PASS.** There has been no peer review, Lean verification, external source check or assessment of novelty or priority.

## 1. Results and conventions

A point of weight zero contributes nothing to the objective through its output row. Its input column is still available. Adding a zero-weight point can therefore change the optimum while all positive weights remain fixed.

We work at $p=3/2$ with nonnegative row weights. For a partition $\mathcal P$ of $n$ points, $T_{\mathcal P}(h)$ denotes the partition norm defined in Section 2. Throughout this note
$$
 \mathcal C_n(h)=\max_{\mathcal P} T_{\mathcal P}(h)^6,\qquad
 \mathcal D_n(h)=T_{1\mid\cdots\mid n}(h)^6
$$
are **sixth powers**. We take the maximum over all partitions into nonempty blocks, including the one-block partition. We use $n\ge2$ unless we explicitly mention the one-point case.

The main results are as follows.

* **A. Simultaneous attainment.** For each block put $H_I=\max_{i\in I}h_i$. If there are $k$ blocks with positive $H_I$, their individual upper bounds are simultaneously attainable exactly when $n\ge2k$. For a nonnegative linear support functional one counts only the blocks with both a positive coefficient and a positive maximum weight. The empty active set has value zero.
* **B. Extension by zeros.** With $m$ available terms and $k$ positive point weights, the sum of the largest $\min(m,k)$ sixth powers is attained exactly when $n\ge2\min(m,k)$. In particular the value stabilizes after enough zero weights have been appended.
* **C. Four points.** For all four-point weights in decreasing order, $\mathcal D_4(h)=h_1^6+h_2^6$. For any bipartition the answer is the sum of the sixth powers of the two block maxima. We give a sufficient condition for the corresponding formula for a three-block partition.
* **D. Optimal partitions under a small-weight condition.** If $h_1\ge h_2\ge h_3\ge h_4\ge0$ and $h_4\le h_2/2$, then $\mathcal C_4(h)=h_1^6+h_2^6$. Under these hypotheses and $h_2>h_3$, exactly ten partitions maximize. They are the partitions separating points 1 and 2.
* **E. Four points with a zero weight.** If at most three weights are positive, the two largest block maxima give the formula for each partition separately, with zero padding. This yields examples with crossing and interval partitions attaining the same optimum.
* **F. Strict increase with the number of points.** For $(1,1,r)$ with $0<r\le1$, appending one, two and three zeros gives three successive strict increases of the full optimum. Thereafter the value is constant. In particular, with $C_5(r)=\mathcal C_5(1,1,r,0,0)$,
$$
 \mathcal C_3(1,1,r)<2=\mathcal C_4(1,1,r,0)
 <2+\frac{r^6}{8}<C_5(r)<2+r^6
 =\mathcal C_6(1,1,r,0,0,0).
$$
* **G. Five points with three positive weights.** As $r\downarrow0$,
$$
 \boxed{C_5(r)=2+\frac{r^6}{8}+\frac{3r^{12}}{128}+O(r^{18}).}
$$
The loss $2-d_1-d_2$ in the two leading unweighted squared outputs at a maximizer is asymptotic to $r^{12}/128$.
* **H. A uniform estimate.** For $0\le h_5\le h_4\le r$ and $r\downarrow0$, both $\mathcal C_5(1,1,r,h_4,h_5)$ and $\mathcal D_5(1,1,r,h_4,h_5)$ have the two displayed correction terms in G. A common error bound is $O(r^{18}+h_4^2r^{12})$, hence $O(r^{14})$ uniformly on this region.

The finite model and the three-point comparison are those of the companion note [T]. We include the reduction, all dimension arguments, and the four- and five-point estimates. Our proofs in higher dimension do not use entrywise monotonicity of the complex Schur norm.

## 2. The quotient and the finite tests

### 2.1. Row weights and partitions

Let $\pi(a)=\bigoplus_{i=1}^n a(i)I_{K_i}$ act on $\mathcal H=\bigoplus_{i=1}^n K_i$ for $a\in\mathbb C^n$. Each $K_i$ is a nonzero complex Hilbert space. The multiplicities can be unequal or infinite. Write $S=B(\mathcal H)$, $R=\pi(\mathbb C^n)'$ and let $\mathcal V$ consist of the bounded $R$-bimodule maps $S\to S$ vanishing on $R$, with the operator norm. Under the pairing $\langle x\otimes t,L\rangle=\operatorname{Tr}(tL(x))$, use
$$
 E_\pi=(S\widehat\otimes_{\rm proj} S_1(\mathcal H))/\mathcal V_\perp,
 \qquad [x\otimes t]a=[x\otimes t\pi(a)] .
$$
Here $S_1$ is trace class and the tensor norm is the Banach projective norm. The bimodule and vanishing conditions are weak-star closed, so $E_\pi^*=\mathcal V$. Right multiplication by $a$ has adjoint $L\mapsto\pi(a)L$. Thus the weights act on output rows.

With $e_I$ the indicator of $I$, put
$$
 T_{\mathcal P}(h)=\sup_{\|\xi\|\le1}
 \left(\sum_{I\in\mathcal P}\|\xi h e_I\|^{3/2}\right)^{2/3}.
$$
All products involve the same element $\xi$.

If at most $m\ge1$ nonnegative coefficients are allowed with sum at most $h$, the maximum equals the maximum over partitions into at most $m$ nonempty blocks. Indeed, add unused mass to the last coefficient. The old coefficient is then the new one times a positive contraction, so its product norm cannot decrease under this replacement. At a point with $h_i>0$, choose a label with probabilities given by the coefficient entries divided by $h_i$. At a point with $h_i=0$ choose an arbitrary label. The original tuple after filling the budget is the expectation of the resulting partition tuple. For fixed $\xi$, convexity of the tuple norm gives the required bound by a deterministic assignment. Conversely each partition tuple is feasible. Empty labels can be discarded.

### 2.2. A common matrix and a common input

For scalar matrices let $\circ$ denote entrywise multiplication and
$$
 \sigma(Z)=\max_{\|X\|\le1}\|Z\circ X\|.
$$
Write $Z_I$ for the symbol obtained by keeping rows in $I$ and setting all other rows to zero. An admissible test uses complex $n\times n$ matrices $Z,X$ and $\eta\in\mathbb C^n$ with
$$
 Z_{ii}=0,\qquad \sigma(Z_I)\le1\quad(I\in\mathcal P),\qquad
 \|X\|\le1,\qquad \|\eta\|_2=1. \tag{1}
$$
Rows within a block are constrained jointly. For a single row the condition is exactly the entrywise bound by one in modulus.

Put
$$
 y=(Z\circ X)\eta,\qquad d_i=|y_i|^2,\quad p_i=|\eta_i|^2,\qquad
 s_I=\sum_{i\in I}d_i,\qquad m_I=\sum_{i\in I}h_i^2d_i.
$$
Then
$$
 \boxed{T_{\mathcal P}(h)^6=\max_{(1)}\sum_I m_I^3.} \tag{2}
$$

For the reduction, the bimodule identities preserve the corners $B(K_j,K_i)$. Compression by rank-one projections determines a scalar action on a matrix unit. Multiplication by partial isometries identifies the scalar on all matrix units of that corner, and rank-one compressions determine the action on arbitrary operators. The diagonal corners vanish. The resulting block Schur multiplier has norm $\sigma(Z)$. To obtain the upper bound, compress a test operator between the component directions of its input and output testing vectors. The resulting scalar matrix has norm bounded by the original operator norm. For the reverse bound embed one unit vector from each $K_i$. This is the argument of [T, Section 1.3] in arbitrary finite dimension.

Dualizing the partition map permits independent Schur contractions on the blocks, with nonnegative multipliers $w_I$ satisfying $\sum_I w_I^3=1$. For a common $X,\eta$ the squared output is $\sum_I w_I^2m_I$. Its maximum over these multipliers is $(\sum_I m_I^3)^{1/3}$ by Hölder duality. This proves (2). All testing sets are compact. In particular the symbols are bounded entrywise by one, as follows by testing a matrix unit. There are only finitely many partitions.

We will use
$$
 0\le d_i\le1-p_i,\qquad s_I\le1,\qquad
 m_I\le H_I^2s_I\le H_I^2 . \tag{3}
$$
The first bound follows by Cauchy–Schwarz with the diagonal entry omitted. The second follows from joint contractivity. Simultaneous permutations of rows, columns, weights, input coordinates and the partition preserve the problem.

For fixed $Z,\eta$, squared output norms and their positive integer powers are convex functions of $X$. Every complex square contraction is a convex combination of unitaries, by writing its diagonal singular-value matrix as a convex combination of diagonal sign matrices. Thus unitary estimates suffice for these convex objectives. We give a separate transfer argument in Section 8 for a bound whose right side depends on $X$.

### 2.3. Gram representation

We use the finite criterion proved in [T, Section 1.4]. A block is Schur contractive exactly when its entries are $R_i^*w_j$ with all the vectors of norm at most one. One can take unit row vectors by adding orthogonal components perpendicular to all the columns. Each block may use its own auxiliary Hilbert space.

Here is the dimension-independent proof. Sufficiency follows by compressing $X\otimes I$ using the column vectors on the input and the row vectors on the output. For necessity, trace duality gives
$$
 \sigma(Z)=\max_{P,Q}\|D_P^{1/2}ZD_Q^{1/2}\|_1 ,
$$
where $P,Q$ are probability vectors, $D_P,D_Q$ are their diagonal matrices and the norm on the right is the trace norm. Indeed, the coordinate phases of the two unit testing vectors can be absorbed into diagonal unitaries before maximizing over $X$.

Consider the diagonals of positive semidefinite matrices with prescribed off-diagonal block $Z$. This convex set is nonempty, upward closed and closed, since bounded diagonals bound all entries. If it omitted the all-ones vector, strict separation would furnish nonnegative diagonal weights $a,b$ for which the infimum of the weighted trace exceeds $\sum a_i+\sum b_j$. Adding a sufficiently small common positive constant permits strictly positive weights. By diagonal congruence the infimum is $2\|D_a^{1/2}ZD_b^{1/2}\|_1$. To see this, factor the scaled off-diagonal block as $UV^*$ and minimize $\|U\|_F^2+\|V\|_F^2$. Trace duality gives the lower bound and splitting the singular values into square roots attains it. When $\sigma(Z)\le1$ this infimum is at most $2\sqrt{(\sum a_i)(\sum b_j)}$, a contradiction. A completion with diagonal one gives the required vectors. Zero padding lets us apply the criterion to any row block.

## 3. Simultaneous saturation and the effect of additional columns

### 3.1. The dimension criterion

Let
$$
 J=\{I\in\mathcal P:H_I>0\},\qquad k=|J|.
$$
Then
$$
 \boxed{
 T_{\mathcal P}(h)^6=\sum_{I\in J}H_I^6
 \quad\Longleftrightarrow\quad n\ge2k .
 } \tag{4}
$$
For $\lambda_I\ge0$ define the support function
$$
 L_{\mathcal P}(\lambda;h)=\max_{(1)}\sum_I\lambda_I m_I,\qquad
 J_\lambda=\{I:\lambda_I H_I>0\}.
$$
It satisfies
$$
 \boxed{
 L_{\mathcal P}(\lambda;h)=\sum_I\lambda_I H_I^2
 \quad\Longleftrightarrow\quad n\ge2|J_\lambda| .
 } \tag{5}
$$
When the relevant active set is empty the corresponding value is zero. The right-hand dimension condition holds automatically. In particular no test direction has to be chosen from an empty set.

For a nonempty active set, equality in the sum requires equality in (3) at every active block. For such a block we have $s_I=1$ and $y_i=0$ on its rows of weight below $H_I$. The same proof therefore applies to (4) and (5). Write $k$ for the number of blocks required to saturate in this proof.

For each active block take a Gram representation with unit row vectors and set
$$
 W_I=\sum_j \eta_j e_j\otimes w_{Ij},\qquad
 Y_I=\sum_{i\in I}y_i e_i\otimes R_{Ii}.
$$
The map from $W_I$ to $Y_I$ is $X\otimes1$ followed by orthogonal projection onto the span of the orthonormal vectors $e_i\otimes R_{Ii}$ for $i\in I$. Since
$$
 1=\|Y_I\|\le\|(X\otimes1)W_I\|\le\|W_I\|\le1,
$$
all those inequalities are equalities. Thus
$$
 (X\otimes1)W_I=Y_I,\qquad
 W_I=(X^*\otimes1)Y_I .
$$
The second identity follows from positivity of $(1-X^*X)\otimes1$. Every $w_{Ij}$ is a unit vector for $j$ in the common input support $S_\eta=\{j:\eta_j\ne0\}$.

Let $V_I$ be the span of the vectors obtained by applying a scalar linear functional in the auxiliary factor of $W_I$. It lies in $\mathbb C^{S_\eta}$. The two identities above imply
$$
 V_I\subseteq\ker(1-X^*X),\qquad
 XV_I\subseteq\mathbb C^{\{i\in I:y_i\ne0\}} .
$$
The kernel is a linear space. Consequently $X$ is isometric on the whole sum $\sum_I V_I$. Since the image spaces are pairwise orthogonal, the input spaces are pairwise orthogonal as well. If $r_I=\dim V_I$, then $r_I\ge1$ and
$$
 |S_\eta|\ge\sum_I r_I .
$$

If $r_I=1$, the column vectors $w_{Ij}$ with $j\in S_\eta$ are collinear. This follows by taking the matrix rank of $W_I$ in any basis of its auxiliary space. The identity for $Y_I$ shows that all $R_{Ii}$ with $y_i\ne0$ lie on the same line. Such an $i$ cannot be in $S_\eta$, since then $|R_{Ii}^*w_{Ii}|=1$ would violate the zero diagonal. Each rank-one block therefore uses at least one distinct output row outside $S_\eta$. We conclude that
$$
 n\ge\sum_I r_I+\#\{I:r_I=1\}\ge2k .
$$
This argument also covers nonunitary contractions and ties between the largest weights in a block.

For sufficiency choose a maximizing row $i_a$ in each active block and $k$ distinct columns $j_b$ outside those $k$ rows. Let $F_{ab}=\exp(2\pi\mathrm i ab/k)$ for $0\le a,b<k$. On this rectangle put
$$
 X_{i_a j_b}=F_{ab}/\sqrt k,\qquad
 Z_{i_a j_b}=\overline{F_{ab}},\qquad
 \eta_{j_b}=1/\sqrt k .
$$
All remaining entries vanish. The normalized Fourier matrix is unitary, each block symbol has at most one nonzero row, and the chosen rows all give $d_{i_a}=1$. This proves sufficiency, including $k=1$. Since a maximizing test exists, failure of the dimension condition gives a strict inequality. In dimension one the symbol vanishes, consistently with the criterion.

Scaling the rows of each active block by a separate scalar in $[0,1]$ realizes the whole box $\prod_I[0,H_I^2]$ of squared outputs whenever (4) is saturated.

### 3.2. A fixed number of terms and extension by zeros

Order the weights $h_1\ge\cdots\ge h_n\ge0$. Let $\mathcal C_{n,m}(h)$ be the maximum sixth power with at most $m$ blocks, and put $j=\min(m,\#\{i:h_i>0\})$. Then
$$
 \mathcal C_{n,m}(h)\le\sum_{i=1}^j h_i^6,\qquad
 \boxed{\text{equality holds exactly when } n\ge2j.} \tag{6}
$$
Indeed, the positive block maxima come from distinct points. To reach the displayed sum requires $j$ positive blocks if $j>0$, and (4) then applies. Conversely place the first $j$ points in separate blocks and assign the remaining points arbitrarily. If $j=0$, every output has weight zero.

On appending a point of weight zero, every old test extends by zero padding. The new point may be assigned to an existing block. Thus the full optimum and the optimum with at most $m$ terms are nondecreasing. The singleton optimum is also nondecreasing, using an additional singleton. Once (6) becomes an equality, every further extension has the same value. A point of weight zero still counts toward $n$ in (4)–(6).

For example, in dimension two with weights $(1,1)$ the zero diagonal gives $d_1+d_2\le1$. The full sixth power is 1, attained by a single matrix unit. In dimension three with weights $(1,1,0)$ it equals the constant $T$ from [T, Sections 1.2, 1.5–1.6],
$$
 T=\max_{1/2\le u\le8/15}\{(4u(1-u))^3+u^6\}>65/64.
$$
For the singleton upper bound one can decrease the third weight in the unit-weight estimate of [T]. Its triangular witness has zero third-row output and works unchanged. Any partition separating the two positive rows gives at most the singleton value, because only one positive row contributes in each block. Joining them gives at most 1. A second zero weight gives the four-point value 2 by (6). This provides strict changes even at a fixed allowance of two terms, since the triangular witness works for the two separated bipartitions.

## 4. The four-point statements

For each fixed partition order its block maxima as $H_{(1)}\ge H_{(2)}\ge\cdots$, padding with zeros when necessary. Define
$$
 B_{\mathcal P}=H_{(1)}^6+H_{(2)}^6 .
$$
For $n=4$ the preceding Fourier construction with at most two selected blocks always gives $T_{\mathcal P}(h)^6\ge B_{\mathcal P}$. In the two-block case the construction simply uses the two selected rows, the two complementary columns and the sign matrix with rows $(1,1)$ and $(1,-1)$.

We prove
$$
 \boxed{T_{\mathcal P}(h)^6=B_{\mathcal P}} \tag{7}
$$
in the following cases.

1. There are at most two positive blocks.
2. All four blocks are singletons.
3. The block sizes are $2,1,1$ and $\min_i h_i\le H_{(2)}/2$.

In particular (7) covers every partition when a weight vanishes. For an ordered budget satisfying $h_4\le h_2/2$ we will prove the full optimum and the count in D even for a partition with $h_4>H_{(2)}/2$. The latter distinction is relevant when the two largest weights lie together. We leave the general three-block value outside the sufficient conditions in this note open.

## 5. Four rows under entrywise bounds

We first use only the zero diagonal and $|Z_{ij}|\le1$. These conditions hold for every partition under (1). The estimates apply to any specified rows.

### 5.1. Three specified rows

Let $I$ consist of three rows, let $l$ be the remaining index, and put $P=\sum_{i\in I}p_i$ and $r_i=|X_{il}|^2$. Then $\sum_{i\in I}r_i\le1$. By Cauchy–Schwarz,
$$
 \sqrt{d_i}\le\sqrt{(P-p_i)(1-r_i)}+\sqrt{(1-P)r_i}.
$$
Squaring and using the two-dimensional determinant identity gives
$$
 d_i\le1-p_i-
 \left(\sqrt{(1-P)(1-r_i)}-\sqrt{(P-p_i)r_i}\right)^2.
$$
The reverse triangle inequality for the vectors of square roots bounds the sum of the last squares from below by $(\sqrt{2(1-P)}-\sqrt P)_+^2$, where $u_+=\max(u,0)$. Thus
$$
 \boxed{
 \sum_{i\in I}d_i
 \le 3-P-(\sqrt{2(1-P)}-\sqrt P)_+^2
 \le 1+\sqrt2<29/12.
 } \tag{8}
$$
For $P\le2/3$ the middle expression is $1+2\sqrt{2P(1-P)}$. For $P\ge2/3$ it is at most $7/3$. Also $\sum_{i=1}^4d_i\le3$ by (3).

### 5.2. Two specified rows

Take distinct indices $i,j$ and let $K$ be their complement. Write
$$
 \delta=2-d_i-d_j,\qquad P=p_i+p_j\le\delta,\qquad
 R_u=1-\sum_{l\in K}|X_{ul}|^2\quad(u=i,j),\quad R=R_i+R_j.
$$
For row $i$ we have
$$
 \sqrt{d_i}\le\sqrt{p_j R_i}+\sqrt{(1-P)(1-R_i)}.
$$
Subtracting its square from $1-p_i$ leaves at least the square of $\sqrt{(1-P)R_i}-\sqrt{p_j(1-R_i)}$. Apply this also to row $j$ and take the Euclidean norm of the two differences. It follows that
$$
 \sqrt{(1-P)R}\le\sqrt P+\sqrt{\delta-P}.
$$
The same calculation holds with any number of complementary columns. For four points, the two complementary rows use at most $R$ in squared Frobenius norm on the two complementary columns, by the column norm bounds. Their output from columns $i,j$ has norm at most $\sqrt{2P}$. Consequently
$$
 \boxed{\sum_{l\in K}d_l
 \le\big((1+\sqrt2)\sqrt P+\sqrt{\delta-P}\big)^2
 \le(4+2\sqrt2)\delta\le7\delta.} \tag{9}
$$
If the two complementary rows are jointly Schur contractive, their output from columns $i,j$ has norm at most $\sqrt P$, by applying that contraction to the input restricted to the two coordinates. Thus
$$
 \boxed{\sum_{l\in K}d_l\le
       (2\sqrt P+\sqrt{\delta-P})^2\le5\delta.} \tag{10}
$$
The two specified rows need not have the largest outputs. The joint hypothesis in (10) is on the complementary pair.

### 5.3. Four singleton blocks

Order the four outputs as $a\ge b\ge c\ge d$ and put $\delta=2-a-b$. If $0\le\delta\le1/6$, then $a^3+b^3\le1+(1-\delta)^3$ by convexity, $c+d\le7\delta$ by (9), and $c\le5/12+\delta$ by (8). Therefore
$$
 a^3+b^3+c^3+d^3
 \le1+(1-\delta)^3+7\delta(5/12+\delta)^2\le2 .
$$
Indeed $7(5/12+\delta)^2\le343/144<91/36\le3-3\delta+\delta^2$ on this interval.

For $\delta\ge1/6$, the first one, two, three and four partial sums are bounded by those of $(1,5/6,7/12,7/12)$, using (8) and the total bound. The sum of cubes is therefore at most $569/288<2$. For clarity, domination of all decreasing partial sums implies domination of $\sum_i(x_i-t)_+$ for every $t\ge0$, by maximizing the partial sum minus its length times $t$. Integrating with weight $6t$ gives domination of the sums of cubes.

Thus $\sum_i d_i^3\le2$, with equality only for a permutation of $(1,1,0,0)$. For ordered weights,
$$
 \sum_i h_i^6d_i^3
 \le (h_1^6-h_2^6)d_1^3+h_2^6\sum_i d_i^3
 \le h_1^6+h_2^6.
$$
The two-row construction gives the reverse bound. This proves the singleton assertion of (7), including ties and zero weights.

## 6. The four-point partition with one pair

### 6.1. A Gram residual estimate

Relabel so that the singletons are 1 and 2 and the pair is $\{3,4\}$. Put
$$
 A=d_1,\qquad B=d_2,\qquad U=d_3+d_4,\qquad
 \delta=2-A-U,\qquad m=\min(d_3,d_4).
$$
We claim
$$
 \boxed{ A+U+\frac{B^3}{64}\le2. } \tag{11}
$$
Either singleton can play the role of $B$. This time $\delta$ is a deficit of two **blocks**.

It suffices to prove (11) for unitary $X$, since the left side is convex in $X$. There is nothing to prove for $B=0$. Suppose for a contradiction that $B>0$ and $\delta\le B^3/64$. In particular $U>0$ and $\delta\le B/64$.

Use unit Gram rows $R_3,R_4$ and contractive columns $w_j$ for the pair. Set
$$
 c_0^2=1-|R_3^*R_4|^2,\qquad
 W_j=\eta_j w_j,\qquad
 V_j=\sum_{i=3,4}\overline{X_{ij}}\,y_i R_i .
$$
The array $(V_j)_j$ is the orthogonal projection of $(W_j)_j$ onto the span of the orthonormal arrays $(\overline{X_{ij}}R_i)_j$ for $i=3,4$. In particular
$$
 \sum_j\|W_j-V_j\|^2=\sum_j\|W_j\|^2-U\le1-U.
$$
Only the bound $\|w_j\|\le1$ is needed here.

In columns 3 and 4 the vectors $W_j$ are orthogonal to $R_j$. Their combined squared norm is at least $U-p_1-p_2\ge B-\delta$. Project $V_j$ perpendicular to $R_j$ in these two columns. The term indexed by $j$ disappears and the other row vector has projected length $c_0$. The sum of the projected squared norms is at most $c_0^2 U$. The residual estimate therefore gives
$$
 c_0\ge\sqrt{B-\delta}-\sqrt\delta,\qquad c_0^2\ge3B/4.
$$
Next put $Q=|X_{31}|^2+|X_{41}|^2$. We have $|X_{11}|^2\le1-A$ from the first output and
$$
 \sqrt B\le\sqrt{p_1}+\sqrt{1-|X_{21}|^2}.
$$
Since $p_1\le1-A\le\delta\le B$, column unitarity yields
$$
 Q\ge(\sqrt B-\sqrt\delta)^2-\delta
   =B-2\sqrt{B\delta}\ge3B/4.
$$
Apply (9) to row 1 and the larger of the two paired outputs. This gives $B+m\le7(\delta+m)$ and hence $m\ge19B/128$.

Finally $\|V_1\|\le\sqrt{p_1}+\sqrt{1-U}\le\sqrt{2\delta}$. The Gram matrix of $y_3 R_3,y_4 R_4$ has trace $U$ and determinant $m(U-m)c_0^2$. Its smaller eigenvalue is at least the determinant divided by the trace. Consequently
$$
 2\delta\ge\|V_1\|^2\ge m(1-m/U)c_0^2 Q
 \ge\frac{171}{4096}B^3>\frac{2}{64}B^3.
$$
Here $m\le U/2$ was used. This contradiction proves (11) with the stated coefficient.

### 6.2. A light singleton

If the singleton corresponding to $B$ has weight at most half the smaller of the other two block maxima, (11) gives
$$
 A^3+U^3+B^3/64\le2.
$$
Both $A^3$ and $U^3$ are at most one. Multiplying by the sixth power of the smaller of the two maxima and allowing the larger its excess proves the upper bound in (7). This step also works with a common comparison level greater than the smaller actual maximum, provided it bounds all block weights except possibly the largest one and the weight of the singleton corresponding to $B$ is at most half this comparison level.

For comparison, when the entire paired block is light, (10) also gives $A^3+B^3+U^3/5\le2$. It uses $U^3\le U$ and $A^3+B^3\le A+B$.

### 6.3. A light member of the pair

Write $d,f$ for the squared outputs of the two paired rows, with $f$ assigned to a row whose weight is small. We will use the estimate
$$
 \boxed{ A^3+B^3+(d+f/4)^3\le2 .} \tag{12}
$$
Here $d+f\le1$ by joint contractivity. Order **only the three numbers** $A,B,d$ as $x\ge y\ge z$, and in this subsection put $\delta=2-x-y$. By (8) and (9),
$$
 z\le5/12+\delta,\qquad z+f\le7\delta .
$$
In the second inequality the two specified rows are the ones producing $x$ and $y$.

**Range $\delta\ge1/6$.** The three partial sums of $x,y,z$ are bounded by those of $(1,5/6,7/12)$. The sum of the three cubes is therefore at most $2-385/1728$. The extra contribution satisfies
$$
 (d+f/4)^3-d^3\le(3f/4)(1-3f/4)^2\le4/27<385/1728,
$$
where the first bound follows by integrating $3t^2$ and using $d+f\le1$.

**Range $0\le\delta\le1/6$.** Now $x^3+y^3\le1+(1-\delta)^3$. Put $P(\delta)=1-(1-\delta)^3$. If $d$ is among the two leading positions, then $f\le1-d\le\delta$ and the extra contribution is at most $3\delta/4$. It suffices to check
$$
 \min(7\delta,5/12+\delta)^3+3\delta/4\le P(\delta).
$$
If $d$ is the third position, then
$$
 d+f/4\le\min(7\delta,5/16+5\delta/2).
$$
It suffices in this case to check $\min(7\delta,5/16+5\delta/2)^3\le P(\delta)$. Both comparisons cover ties. In both, the difference of the right and left sides is concave on each of the two pieces, with the same breakpoint $5/72$. At $0$ both differences vanish. At $5/72$ they are respectively
$$
 1-(67/72)^3-(35/72)^3-5/96,\qquad
 1-(67/72)^3-(35/72)^3,
$$
and at $1/6$ they are
$$
 1-(5/6)^3-(7/12)^3-1/8,\qquad
 1-(5/6)^3-(35/48)^3.
$$
All four numbers are positive. This proves (12). The estimate $x^3+y^3\le1+(1-\delta)^3$ was needed only in the small-deficit range.

### 6.4. Applying the weights and counting optimal partitions

First take the three-block partition in (7) with $H_{(2)}>0$. If a row of weight at most $H_{(2)}/2$ is a singleton, apply Section 6.2. Otherwise it belongs to the pair. Assign comparison weight $H_{(1)}$ to one block attaining the largest maximum and $H_{(2)}$ to each other block. After dividing each block square by the square of its comparison weight, the paired contribution is at most $d+f/4$ and the singletons are bounded by $A,B$. All three normalized block squares are at most one. Equation (12) bounds the sum of their cubes by two. Allowing the largest block its excess now gives (7). The case $H_{(2)}=0$ was already covered by (4).

In particular, a zero weight suffices for (7) for every partition. Equivalently, when at most three weights are positive, a partition with three positive blocks can have only one positive row per block. Its objective is bounded by the singleton optimum. With fewer positive blocks the dimension criterion applies directly.

Next suppose $h_4\le h_2/2$. The full sixth power is
$$
 \boxed{\mathcal C_4(h)=h_1^6+h_2^6.} \tag{13}
$$
Indeed if $h_2=0$ this follows from (6). Otherwise, in each three-block partition assign comparison weight $h_1$ to the block containing row 1 and $h_2$ to each other block. Row 4 is either a light singleton or the light member of the pair. The argument just given, now with these comparison weights, gives the bound $h_1^6+h_2^6$. All other partitions are covered by (7). Attainment follows by using the first two rows in separate blocks.

Under the hypotheses of (13), suppose in addition that $h_2>h_3$. Every partition separating rows 1 and 2 attains (13). If they are together and there are at most two blocks, the value is at most $h_1^6+h_3^6<h_1^6+h_2^6$. For the three-block partition $12\mid3\mid4$, write $U=d_1+d_2$, $A=d_3$, $B=d_4$. Its score is at most
$$
 h_1^6U^3+h_3^6 A^3+(h_2^6/64)B^3 .
$$
When $A>0$, replacing $h_3^6$ by $h_2^6$ strictly increases this bound, and (11) then gives at most (13). When $A=0$ the score is at most $h_1^6+h_2^6/64$. Thus the number of optimal partitions in this regime is exactly $15-5=10$, since identifying points 1 and 2 leaves five partitions of three objects. Among the ten are four bipartitions, five three-block partitions and the singleton partition.

For example, $(1,1,1/2,1/4)$ admits both the crossing bipartition $13\mid24$ and the interval bipartition $1\mid234$ as maximizers. The example shows that a crossing partition can attain the optimum. It gives no strict advantage over all interval partitions. The strict gap $h_2>h_3$ matters for the count. With $(1,1,1,0)$ every partition placing the three positive points in at least two blocks is optimal, giving thirteen choices.

## 7. A strict hierarchy on three through six points

### 7.1. An explicit five-point test

Let
$$
 h=(1,1,r,0,0),\qquad q=r^6,\qquad 0\le r\le1.
$$
Choose $0\le u\le1$ and put
$$
 \eta=(0,0,\sqrt{1-u},\sqrt{u/2},\sqrt{u/2})^t .
$$
Use the following submatrix of $X$ in rows $1,2,3$ and columns $3,4,5$,
$$
 \begin{pmatrix}
  1/\sqrt2&1/2&1/2\\
 -1/\sqrt2&1/2&1/2\\
  0&1/\sqrt2&-1/\sqrt2
 \end{pmatrix}.
$$
Complete it to a unitary with $X_{41}=X_{52}=1$ and all other entries zero. Let $Z$ be the signs of the displayed submatrix on its nonzero entries and zero elsewhere. In particular $Z_{33}=0$. Any partition placing rows 1, 2 and 3 in three distinct blocks admits this test. Direct multiplication gives
$$
 d_1=d_2=\frac12+\sqrt{u(1-u)},\qquad d_3=u,\qquad d_4=d_5=0.
$$
At $u=1/2$ the two leading outputs saturate and the third is $1/2$. The sixth-power objective on this curve is
$$
 \Phi_q(u)=2\big(1/2+\sqrt{u(1-u)}\big)^3+qu^3.
$$
For $q>0$ we have $\Phi_q'(1/2)=3q/4>0$. Hence $2+q/8$ is a strict lower bound for the maximum. In particular fixing $d_1=d_2=1$ throughout the optimization would lose information.

For any five-point partition with at least three positive block maxima, choose three distinct blocks realizing $H_{(1)},H_{(2)},H_{(3)}$, in that order, resolving ties arbitrarily. Permute the row and column indices simultaneously so that a maximizing row of each selected block occupies position 1, 2 or 3, respectively. Use the remaining two indices as auxiliary columns. The resulting sixth-power score is
$$
 (H_{(1)}^6+H_{(2)}^6)
 \bigl(1/2+\sqrt{u(1-u)}\bigr)^3+H_{(3)}^6u^3.
$$
Its derivative at $u=1/2$ is $3H_{(3)}^6/4>0$. Hence some $u>1/2$ gives a score strictly larger than $H_{(1)}^6+H_{(2)}^6+H_{(3)}^6/8$. Choosing a three-block partition that separates indices of the three largest point weights gives a value strictly above the best two-block value.

### 7.2. The hierarchy

For $(1,1,r,0,0)$ with $0<r\le1$, a partition using at most two positive blocks has sixth power at most 2. A partition separating the three positive points has precisely the singleton optimum. For the upper bound, keep just the positive rows in any test. For the lower bound, set all zero-weight rows of a singleton test to zero. Each relevant block then has just one nonzero row. Consequently
$$
 C_5(r)=\mathcal C_5(1,1,r,0,0)=\mathcal D_5(1,1,r,0,0).
$$
Every maximizing partition separates points 1, 2 and 3. There are seventeen such partitions. The two remaining points can each join one of the three original blocks, exactly one can form a separate singleton while the other joins an original block, or they can be separate from the original blocks in either of two ways. This gives $9+6+2=17$.

By (6), $C_5(r)<2+r^6$ and $\mathcal C_n(1,1,r,0,\ldots,0)=2+r^6$ for every $n\ge6$. At four points (7) gives 2. At three points the singleton sixth power is $T<61/60$ by [T, Sections 1.5–1.6]. A bipartition with two positive blocks cannot reach 2 by (4), and a single block gives at most 1. There are finitely many choices. This proves all the strict inequalities in F. The same successive increases hold for the singleton norms raised to the sixth power. At $r=0$ the five- and six-point values both equal 2, so the strict assertions involving the third positive weight require $r>0$.

The three-point transition has a different role. By [T, Section 1.2] the three-point full optimum coincides with the singleton optimum through the critical weight $r_c$ and strictly exceeds it for $r>r_c$. Both values are still strictly below 2. No determination of the critical weight is needed for the comparison between dimensions.

## 8. A uniform estimate for the last three outputs

On five points consider arbitrary tests with $Z_{ii}=0$ and $|Z_{ij}|\le1$. In this section we require only the zero diagonal and the entrywise modulus bound on $Z$, retaining the contraction and unit-vector conditions on $X,\eta$. Put
$$
 \delta=2-d_1-d_2,\qquad
 f(t)=\frac12+\sqrt{t/2}+24576t \quad(t\ge0).
$$
We claim
$$
 \boxed{d_3+d_4+d_5\le f(\delta).} \tag{14}
$$
The designation of rows 1 and 2 is arbitrary. At $\delta=0$ the bound $1/2$ is attained by Section 7.1. The coefficient of the square root is also sharp to first order.

### 8.1. The unitary decomposition

First suppose $X$ is unitary. It suffices to treat $0\le\delta\le1/8192$, since for larger $\delta$ the right side already exceeds 3. Write
$$
 X=\begin{pmatrix}A&B\\ C&D\end{pmatrix}
$$
in blocks of sizes $2,3$, and put $P=p_1+p_2\le\delta$. The first estimate of Section 5.2, before counting complementary rows, gives
$$
 \sqrt{1-P}\,\|A\|_F\le\sqrt P+\sqrt{\delta-P},\qquad
 \|A\|_F^2\le\frac{2\delta}{1-\delta}.
$$
Choose a **unit** vector $\zeta\in\ker B$. Put $v=D\zeta$ and $E=D-v\zeta^*$. From the orthonormal columns of $X$ and $X(0,\zeta)^t=(0,v)^t$ we have
$$
 \|v\|=1,\quad C^*v=0,\quad D^*v=\zeta,\quad
 v^*E=0,\quad E\zeta=0,\qquad
 \|E\|_F^2=\|D\|_F^2-1=\|A\|_F^2.
$$
The last equality uses $\|A\|_F^2+\|B\|_F^2=2$ and $\|B\|_F^2+\|D\|_F^2=3$. Also $CC^*+EE^*=I-vv^*$. Number the last three row and column coordinates by $J_0=\{3,4,5\}$. The norm of row $E_i$ is bounded by
$$
 \|E_i\|\le\|E\|_F\sqrt{1-|v_i|^2}
          \le2\sqrt\delta\sqrt{1-|v_i|^2}.
$$
Indeed, since $v^*E=0$ one can project the testing basis vector off $v$ before testing that row. The same projection and $\|C\|\le1$ give $\|C_i\|\le\sqrt{1-|v_i|^2}$.

### 8.2. Absolute values and the second largest coefficient

For $i=1,2$ the real unit vectors $(|X_{ij}|)_j$ and $(|\eta_j|)_j$ have inner product at least $\sqrt{d_i}$. For two nonnegative unit vectors $a,b$,
$$
 \sum_j (a_j^2-b_j^2)_+
 =\tfrac12\sum_j|a_j^2-b_j^2|
 \le\tfrac12\|a-b\|_2\|a+b\|_2
 =\sqrt{1-\langle a,b\rangle^2}.
$$
Since $B$ is a contraction killing $\zeta$, we have $B^*B\le I-\zeta\zeta^*$. For $j\in J_0$ this gives
$$
 2p_j+|\zeta_j|^2\le1+e_j,\quad
 e_j=\sum_{i=1,2}(p_j-|X_{ij}|^2)_+,\quad
 \sum_{j\in J_0}e_j\le\sqrt{2\delta}.
$$
Define
$$
 a_j=\sqrt{p_j}\,|\zeta_j|,\qquad
 b_i=\Big(\sum_{j\in J_0\setminus\{i\}}a_j\Big)^2.
$$
Thus $a_j\le(1+e_j)/(2\sqrt2)$, and the largest $b_i$ satisfies
$$
 b_{(1)}\le\frac{(2+\sqrt{2\delta})^2}{8}
 =\frac12+\sqrt{\delta/2}+\frac\delta4 .
$$

We claim $b_{(2)}\le61/128$ for the second largest coefficient. For $\delta\le1/8192$ each $e_j\le1/64$, so $a_j\le g(p_j)$ with $g(x)=\sqrt{x(65/64-2x)}$. Choose $j$ with largest $a_j$. Of the other two positions choose $l$ with larger $p_l$. Then
$$
 p_j+2p_l\ge1-\delta,\qquad
 \sqrt{b_{(2)}}\le a_j+a_l.
$$
The second inequality holds because the second largest pair sum is the largest summand plus the smallest summand. Completing the square in the ellipse defining $g$ gives, for $t\ge0$,
$$
 g(x)+tx\le\frac{65}{256}\big(t+\sqrt{2+t^2}\big).
$$
Apply it with $t=2/7,4/7$ to $p_j,p_l$ respectively. Using $\sqrt{102}<101/10$ and $\sqrt{114}<107/10$ yields
$$
 \sqrt{b_{(2)}}\le
 \frac{65}{256}\frac{268}{70}-\frac27(1-1/8192)
 =\frac{19681}{28672}<\sqrt{61/128}.
$$
The useful gap is $1/2-61/128=3/128$. A uniform positive gap between the largest and second largest coefficients would be false. For example, take $B$ to be two rows of the normalized three-dimensional Fourier matrix, take $\zeta$ to be the adjoint of the remaining row, and put $p_j=1/3$ on $J_0$. The first two rows extend to a unitary, and phases in their symbols make $d_1=d_2=1$. All three $b_i$ then equal $4/9$.

### 8.3. The residual and the transfer to contractions

In the last three rows we have, by the triangle inequality with the diagonal entry omitted,
$$
 \sqrt{d_i}\le |v_i|\sqrt{b_i}+R_i,\qquad
 R_i=\sqrt P\,\|C_i\|+\sqrt{1-P}\,\|E_i\|.
$$
In particular $R_i\le3\sqrt\delta\sqrt{1-|v_i|^2}$. Moreover
$$
 \|R\|_2\le\sqrt{2P}+\sqrt{2\delta/(1-\delta)}
 \le3\sqrt\delta
$$
in the small-deficit range.

Fix $i$ attaining $b_{(1)}$, and let $e=1-|v_i|^2$. Then
$$
 \sum_{j\in J_0}|v_j|^2 b_j
 \le\frac12+\sqrt{\delta/2}+\frac\delta4-\frac{3e}{128}.
$$
Here all coefficients except the designated one are at most $61/128$, even in a tie. Each $\sqrt{b_j}\le1$ by Cauchy–Schwarz. The cross term is at most
$$
 2R_i+2\sqrt e\,\|R\|_2
 \le12\sqrt{\delta e}\le\frac{3e}{128}+1536\delta.
$$
Adding $\|R\|_2^2\le9\delta$ proves (14) for unitaries with room in the coefficient of $\delta$.

For a contraction write $X=\sum_\nu\theta_\nu U_\nu$ as a convex combination of unitaries. Keep $Z,\eta$ fixed. Each $d_i$ is convex in the matrix, so $\delta(X)\ge\sum_\nu\theta_\nu\delta(U_\nu)$. The function $f$ is concave and nondecreasing. It follows that
$$
 \sum_{i=3}^5d_i(X)
 \le\sum_\nu\theta_\nu f(\delta(U_\nu))
 \le f\Big(\sum_\nu\theta_\nu\delta(U_\nu)\Big)
 \le f(\delta(X)).
$$
This completes the proof for arbitrary contractions.

### 8.4. The supporting function at the two-row face

In the test of Section 7.1,
$$
 \delta=1-2\sqrt{u(1-u)},\qquad
 u=\frac{1+\sqrt{2\delta-\delta^2}}{2}
 \quad(1/2\le u\le1).
$$
Together with (14) this shows that the largest possible third output at prescribed small $\delta$, and the largest possible sum of the last three outputs, both have the expansion
$$
 \frac12+\sqrt{\delta/2}+O(\delta)\qquad(\delta\downarrow0) . \tag{15}
$$
Here the tests can be taken in the singleton partition, or in any fixed partition separating the first three points into distinct blocks. The upper bound is valid for every partition.

For $0\le a,b\le1$ put
$$
 S_{a,b}(v)=\max\{d_1+d_2+v(d_3+a d_4+b d_5)\}
$$
over the admissible tests for any fixed partition in which points 1, 2 and 3 lie in three distinct blocks. This includes the singleton partition. The following expansion is uniform in $a,b$ and in the choice of such a partition.
$$
 \boxed{S_{a,b}(v)=2+\frac v2+\frac{v^2}{8}+O(v^3)
                  \qquad(v\downarrow0).} \tag{16}
$$
For positive $v$ small enough that $24576v<1$, (14) bounds the excess above $2+v/2$ by the maximum over $t=\sqrt\delta\ge0$ of
$$
 -(1-24576v)t^2+vt/\sqrt2 .
$$
This maximum is $v^2/(8(1-24576v))$. The lower bound follows from (15) with $\delta=v^2/8$ using the explicit curve. For $v\le0$ the support is exactly 2, since one may saturate the first two rows and set all other symbol rows to zero. Thus (16) is a right-hand expansion only.

## 9. Maximizing the sixth power

### 9.1. Three positive weights

Let $q=r^6$, with $r>0$ tending to zero. By Section 7, $C_5(r)$ is the maximum of $d_1^3+d_2^3+q d_3^3$ over the five-singleton tests. The same formula holds for any partition that separates the three positive points. Taking $u=1/2+q/16$ in $\Phi_q$ gives
$$
 C_5(r)\ge 2+\frac q8+\frac{3q^2}{128}+O(q^3).
$$
Indeed $1/2+\sqrt{u(1-u)}=1-q^2/256+O(q^4)$, and $qu^3=q/8+3q^2/64+O(q^3)$.

At a maximizer, $\delta=2-d_1-d_2\le q$, by $d_i^3\le d_i$ and the lower bound 2. For small $\delta$, (14) gives
$$
 f(\delta)^3=\frac18+\frac{3}{4\sqrt2}\sqrt\delta+O(\delta).
$$
Write $\epsilon_i=1-d_i$ for $i=1,2$. Then $\epsilon_1+\epsilon_2=\delta$ and
$$
 d_1^3+d_2^3\le2-3\delta+3\delta^2.
$$
Comparing with the value $2+q/8$ at $u=1/2$ shows
$$
 3\delta\le3\delta^2+\frac{3q}{4\sqrt2}\sqrt\delta+O(q\delta).
$$
The terms proportional to $\delta^2$ and $q\delta$ can be absorbed for sufficiently small $q$. Hence $\delta=O(q^2)$, including the possibility $\delta=0$ at this stage of the argument.

Put $t=\sqrt\delta$. The remaining upper estimate is
$$
 \begin{aligned}
 C_5(r)
 &\le 2+\frac q8-3t^2+\frac{3q}{4\sqrt2}t+O(q^3)\\
 &=2+\frac q8+\frac{3q^2}{128}
    -3\left(t-\frac{q}{8\sqrt2}\right)^2+O(q^3).
 \end{aligned}
$$
The explicit lower bound proves both
$$
 \boxed{C_5(r)=2+\frac{r^6}{8}+\frac{3r^{12}}{128}+O(r^{18})}
$$
and, for every choice of maximizing tests,
$$
 \sqrt\delta=\frac{q}{8\sqrt2}+O(q^{3/2}),\qquad
 \boxed{\delta\sim q^2/128.}
$$
In particular the optimizing deficit is positive for all sufficiently small positive $r$.

### 9.2. Uniformity over the remaining two weights

Let $h=(1,1,r,h_4,h_5)$ with $0\le h_5\le h_4\le r$. We show that
$$
 \boxed{
 \mathcal C_5(h)=2+\frac q8+\frac{3q^2}{128}
                      +O(q^3+h_4^2q^2).
 }
$$
The same statement holds for $\mathcal D_5(h)$ and for each partition separating the first three points. The constants are independent of the two smaller weights and of the choice of such a partition.

The lower bound of Section 9.1 survives because its fourth and fifth symbol rows vanish. For the upper bound consider a maximizing test for the full problem. If the leading rows are together their block contributes at most 1 and the other blocks contribute at most $3q$, which is insufficient for small $q$. We may therefore assume they are separated. We do not assume that the third row occupies a separate block.

Let $b$ be the largest weight of a light row in either leading block, and $a$ the largest weight outside both leading blocks. Take either maximum to be zero if its index set is empty. Write $m^{(i)}$ for the weighted squared output of the block containing $i=1,2$. By joint contractivity,
$$
 m^{(i)}\le d_i+b^2(1-d_i)=1-(1-b^2)\epsilon_i .
$$
All other blocks together contribute at most $3q$. Their contribution is also at most
$$
 a^6(d_3+d_4+d_5)^3\le a^6 f(\delta)^3,
$$
since the sum of cubes of nonnegative terms does not exceed the cube of their sum. This bound permits any arrangement of the remaining light rows.

First use $(m^{(i)})^3\le m^{(i)}$ and the lower bound 2 to get $(1-b^2)\delta\le3q$. For small $r$ this gives $\delta=O(q)$ uniformly. Expanding the two leading cubes and using (14) now yields
$$
 \sum_I m_I^3
 \le2-3(1-b^2)\delta+3\delta^2
   +a^6\left(\frac18+\frac{3}{4\sqrt2}\sqrt\delta+O(\delta)\right).
$$
Comparison with $2+q/8$ and $a^6\le q$ gives $\delta=O(q^2)$ by the same absorption as before. Completing the square gives the upper bound
$$
 2+\frac{a^6}{8}+\frac{3a^{12}}{128(1-b^2)}+O(q^3).
$$
The placement of row 3 matters at this last step. If it is outside the two leading blocks, then $b\le h_4$. If it is inside one of them, then $a\le h_4$ and $b\le r$. In either case
$$
 b^2 a^{12}\le h_4^2 r^{12}=h_4^2q^2.
$$
For the second case this uses $r^2 h_4^{12}\le h_4^2r^{12}$. As $1-b^2$ is uniformly bounded away from zero for small $r$, the claimed upper bound follows. It dominates the values for each fixed partition. For partitions separating the first three points the same lower test works, completing the proof.

Thus the error is $O(r^{14})$ uniformly when $0\le h_5\le h_4\le r$ as $r\downarrow0$. When $h_4=h_5=0$ it is $O(r^{18})$. For the singleton partition the two leading blocks contain no light rows, so $b=0$ and the same argument gives $O(r^{18})$ throughout the ordered range for that particular partition. The uniform full-partition argument does not require $b=0$.

## 10. Examples, limitations and verification

### 10.1. Why phase information matters

The entrywise comparison for zero-diagonal three-point symbols in [T, Section 1.4] does not extend to all four-point symbols. For example, let
$$
 C=\begin{pmatrix}
 0&1&1&1\\
 1&0&1&-1\\
 1&-1&0&1\\
 1&1&-1&0
 \end{pmatrix}.
$$
Here $CC^*=3I$. Testing on $X=C/\sqrt3$ gives $\sigma(C)\ge\sqrt3$. On the other hand $|C|=J_4-I_4$, with $J_4$ the all-ones matrix, and $\sigma(J_4-I_4)\le3/2$. Indeed the diagonal projection is the average of conjugations by the four powers of $\operatorname{diag}(1,\mathrm i,-1,-\mathrm i)$. Subtracting this projection from the identity gives the claimed bound by the triangle inequality. The higher-dimensional arguments above keep the common matrix and use absolute values only in explicit upper estimates.

### 10.2. A five-point lower bound and an open comparison

Let $\omega$ be a primitive cube root of unity and let $C$ be the circulant matrix with first row $(0,1,\omega,\omega,1)$. The four nontrivial cyclic correlations vanish by $1+\omega+\omega^2=0$, and $CC^*=4I$. For the singleton partition take $X=C/2$, $Z=\overline C$ and $\eta=(1,1,1,1,1)^t/\sqrt5$. Every squared output equals $4/5$, so
$$
 \mathcal C_5(1,1,1,1,1)\ge\mathcal D_5(1,1,1,1,1)
 \ge 5(4/5)^3=64/25>2.
$$
In particular the five-point equal-weight optimum strictly exceeds every bipartition value. This example supplies a lower bound. The small-$r$ expansion in Section 9 does not determine the value at $r=1$. The full equal-weight optimum on five points remains unresolved here, including the comparison with partitions of type $2+2+1$.

The four-point result in (7) retains its hypotheses. In particular this manuscript does not claim that all three-block partitions with four unit weights have sixth power 2. It also makes no general reduction from arbitrary partitions to interval partitions in larger dimensions.

### Reference and scope

**[T]** *The exact critical row weight for the three-point right $G_p$ constant at $p=3/2$*. Companion English working draft, 24 December 2026, independently checked in writing. Sections 1.1–1.4 give the model, the main three-point theorem and the finite Schur facts. Sections 1.5–1.6 prove the triangular formula and the singleton upper bound. We use the three-point value and threshold only for the stated comparisons. The dimension criterion, four-row estimates and five-point asymptotics are proved above.

**Verification status.** Two independent written mathematical checks of the underlying results preceded this version. This English text incorporates their scope and endpoint corrections. **Independent written mathematical audit of the full English manuscript (24 December 2026) — PASS.** This version incorporates the recommended clarifications for results A–H without changing the mathematical claims. The results remain unrefereed and unverified in Lean. External sources, novelty and priority have not been checked.
