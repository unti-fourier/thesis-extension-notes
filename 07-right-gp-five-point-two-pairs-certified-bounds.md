# Certified bounds for two pairs and a singleton in the five-point right $G_{3/2}$ problem

**Extension 7 · Independently audited English working draft · 24 December 2026**

**Independent written mathematical audit of the full English manuscript — PASS.** The audit covered all eleven sections and Appendices A–D. It reproduced the certificates for all four regions and all twenty rectangles printed here. This work has not been peer reviewed or verified in Lean. External sources, novelty and priority have not been checked.

## 1. Problem and results

At five points of unit weight, fix the partition
$$
 A=\{1,2\},\qquad B=\{3,4\},\qquad C=\{5\},\qquad
 \mathcal P=\{A,B,C\}.
$$
Write $T=T_{12\mid34\mid5}(3/2,\mathbf 1)$. The two rows in each pair must define a Schur contraction **jointly**. The matrices and Hilbert spaces are complex. All terminating decimals used as bounds or certificate data denote exact rationals.

**Theorem 1.** For each of the fifteen partitions of type $2+2+1$,
$$
 \boxed{2.5100017<T^6<2.67.}
$$
For any admissible test as defined below, let $\Phi$ be its sixth-power score. Put
$$
 \tau(X)=\max\{\|X_{B,A}\|,\|X_{A,B}\|\}.
$$
Then
$$
 \boxed{\Phi<2.559+18\sqrt{2-2\tau(X)}.}
$$
In particular $\tau(X)=1$ gives $\Phi<2.559$, and $\tau(X)\ge1-1/648000000$ gives $\Phi<64/25$. If $X$ is unitary and both $X_{A,A}$ and $X_{B,B}$ are singular, then $\tau(X)=1$.

The proof also gives necessary conditions on a unitary test scoring at least $64/25$. They involve the fifth column, the two Gram matrices and complementary minors. Sections 4 and 8 collect the conditions. Sections 9–11 treat complete transfer and its neighborhood. The appendices give the exact four-region program, its independent check and a separate certificate for twenty rectangles.

The comparison value $64/25$ comes from a singleton test in [F, Section 10.2]. To see its role, let $W$ be circulant with first row $(0,1,\omega,\omega,1)$ for a primitive cube root of unity $\omega$. The four nontrivial cyclic correlations vanish by $1+\omega+\omega^2=0$, so $WW^*=4I$. For five singleton blocks use $X=W/2$, $Z=\overline W$ and $\eta=\mathbf1/\sqrt5$. Each squared output is $4/5$, giving $5(4/5)^3=64/25$. This is a lower bound for the maximum over all partitions. We leave open whether $64/25$ bounds the two-pair score from above. Both the exact two-pair value and the maximum over all 52 partitions remain undetermined here.

### 1.1. Common matrix, common input and block symbols

For a scalar matrix $Z$, let $\circ$ denote the entrywise product and set
$$
 \sigma(Z)=\max_{\|X\|\le1}\|Z\circ X\|.
$$
Matrix norms without a subscript are Euclidean operator norms. The symbol $Z_I$ keeps the rows in $I$ and has zeros elsewhere. An admissible test consists of $5\times5$ matrices $Z,X$ and a vector $\eta\in\mathbb C^5$ such that
$$
 Z_{ii}=0,\qquad \sigma(Z_I)\le1\quad(I\in\mathcal P),\qquad
 \|X\|\le1,\qquad \|\eta\|_2=1.
$$
Define
$$
 p_j=|\eta_j|^2,\qquad
 m_I=\|(Z_I\circ X)\eta\|_2^2,\qquad
 \Phi=\sum_{I\in\mathcal P}m_I^3.
$$
Thus $0\le m_I\le1$. Every symbol entry has modulus at most one by the matrix unit test. The testing set is compact. Simultaneous permutations of input and output labels carry this partition to any of the $5\binom{4}{2}/2=15$ partitions of its type.

Here are the details connecting this finite model to [T, Sections 1.3–1.4] and [F, Section 2]. Let $\pi(a)=\bigoplus_i a(i)I_{K_i}$ with nonzero complex Hilbert spaces $K_i$, $S=B(\bigoplus_i K_i)$ and $\mathcal R=\pi(\mathbb C^5)'$. Let $\mathcal V$ be the bounded $\mathcal R$-bimodule maps on $S$ vanishing on $\mathcal R$. With trace-class operators $S_1$ and pairing $\langle x\otimes t,L\rangle=\operatorname{Tr}(tL(x))$, take the quotient
$$
 E_\pi=(S\widehat\otimes_{\rm proj}S_1)/\mathcal V_\perp,
 \qquad [x\otimes t]a=[x\otimes t\pi(a)].
$$
The bimodule and vanishing conditions are weak-star closed, so $E_\pi^*=\mathcal V$. The adjoint of right multiplication acts on output rows. Bimodularity preserves each corner. Rank-one compressions and multiplication by partial isometries give the same scalar on every matrix unit of that corner, and these compressions determine the map on arbitrary operators. The diagonal scalars vanish. The resulting multiplier has norm $\sigma(Z)$. Indeed, compress an operator of norm at most one between the component directions of its two testing vectors, using arbitrary unit directions for zero components. The compression is a scalar contraction, and the vectors of component lengths test the scalar multiplier. For the reverse bound embed one unit vector from each $K_i$. This also covers unequal and infinite multiplicities.

With $e_I$ the indicator of $I$, the partition norm is the norm of $\xi\mapsto(\xi e_I)_I$ into $\ell^{3/2}(\mathcal P,E_\pi)$. Duality allows one independent contractive symbol per block with nonnegative coefficients $\lambda_I$ satisfying $\sum_I\lambda_I^3=1$. Restricting to a set of output rows is contractive, and a restricted symbol itself is admissible. For the resulting sum of symbols the same $X,\eta$ test every block. Its squared output is $\sum_I\lambda_I^2m_I$, with maximum $(\sum_I m_I^3)^{1/3}$ by Hölder duality. Hence
$$
 T^6=\max_{Z,X,\eta}\Phi.
$$

For fixed $Z,\eta$, each summand of $\Phi$ is the sixth power of the norm of a linear image of $X$, hence convex. In a singular value decomposition of a square contraction write each diagonal singular value as a convex combination of $1$ and $-1$ and take the product distribution. This expresses $X$ as a finite convex combination of unitaries. Thus unitaries suffice for the unrestricted maximum. Conditions involving $X$ itself require additional care. Section 11 gives the transfer argument for $\tau(X)$.

## 2. An exact reduction to two trace-one matrices

### 2.1. The finite Gram criterion

We include a proof to specify precisely the joint constraint. A rectangular block defines a Schur contraction exactly when
$$
 Z_{ij}=R_i^*w_j,\qquad \|R_i\|\le1,\quad\|w_j\|\le1.
$$
The rectangular block norm agrees with the norm obtained by adding zero rows, since coordinate restriction and extension by zero are contractions. The displayed factorization suffices by compressing $X\otimes I$ between the maps on basis vectors given by $e_j\mapsto e_j\otimes w_j$ and $e_i\mapsto e_i\otimes R_i$.

For necessity assume $\sigma(Z)\le1$. Testing on unit input and output vectors, absorbing phases by diagonal unitaries and using trace duality gives
$$
 \sigma(Z)=\max_{P,Q}\|D_P^{1/2}ZD_Q^{1/2}\|_1,
$$
where $P,Q$ are probability vectors on the two index sets, $D_P,D_Q$ are their diagonal matrices and $\|\cdot\|_1$ is the trace norm. Consider the diagonals of positive semidefinite completions of
$$
 \begin{pmatrix}G&Z\\Z^*&H\end{pmatrix}.
$$
They form a nonempty closed convex set stable under coordinatewise increases. Large scalar diagonal blocks give nonemptiness, and bounded diagonals bound all entries of a positive semidefinite matrix, giving closedness. If the all-ones diagonal were missing, strict separation would give nonnegative weights $a,b$ with the infimum of $\operatorname{Tr}(D_aG)+\operatorname{Tr}(D_bH)$ strictly above $\sum a_i+\sum b_j$. Upward closure gives nonnegativity, and a sufficiently small common increase makes the weights positive while preserving strictness. Congruence by the square roots of the weights turns this infimum into $2\|D_a^{1/2}ZD_b^{1/2}\|_1$. Indeed a positive block completion factors with off-diagonal block $UV^*$ and diagonal blocks $UU^*,VV^*$. Its trace is at least $2\|UV^*\|_1$, with equality by splitting the singular values into square roots. The trace formula bounds the infimum by $2\sqrt{(\sum a_i)(\sum b_j)}\le\sum a_i+\sum b_j$, a contradiction. A completion with unit diagonal gives the Gram vectors.

The rows can always be taken unit by adding orthogonal components perpendicular to the columns. Each block may use a separate auxiliary space.

### 2.2. Scalar tests and the zero-diagonal restriction

For $I=A,B$ put $x_{Ij}=X_{I,j}$ and choose $M_I\succeq0$ in $M_2(\mathbb C)$ with $\operatorname{Tr}M_I=1$. Use the local coordinate $e_j$ for $j\in I$ and write $\bar j$ for the other index in the pair. Define
$$
 q_{Ij}=
 \begin{cases}
 \displaystyle\min_{\xi\in\mathbb C}
       (x_{Ij}-\xi e_j)^*M_I(x_{Ij}-\xi e_j),&j\in I,\\
 x_{Ij}^*M_Ix_{Ij},&j\notin I.
 \end{cases}
$$
For the singleton let $q_{Cj}=|X_{5j}|^2$ for $j\ne5$, and $q_{C5}=0$. Write
$$
 V_I=(\sqrt{q_{Ij}})_{j=1}^5,\qquad
 u=(|\eta_j|)_{j=1}^5,\qquad s_I=u\cdot V_I,\qquad
 \Psi=\sum_I s_I^6.
$$
The exact formula is
$$
 \boxed{T^6=\max_{\|X\|\le1,\ M_A,M_B,\ u\ge0,\ \|u\|_2=1}
               \sum_{I=A,B,C}(u\cdot V_I)^6.}\tag{A}
$$
The matrices in this maximum satisfy the trace and positivity conditions above. Restricting $X$ to unitaries gives the same value.

For the upper estimate on an actual test, take a unit output testing vector on each pair attaining its norm. If the output vanishes use any unit vector. Write its entries as $r_i e^{\mathrm i\theta_i}$, $r_i\ge0$, and absorb the phases into $R'_i=e^{\mathrm i\theta_i}R_i$. At column $j$ the scalar functional on $w_j$ has representing vector
$$
 L_j=\sum_{i\in I} r_i\overline{X_{ij}}R'_i,\qquad
 (M_I)_{i\ell}=r_i r_\ell(R'_\ell)^*R'_i.
$$
In particular $\|L_j\|^2=x_{Ij}^*M_Ix_{Ij}$. The order of the two row vectors in the last formula for $M_I$ accounts for conjugation in the scalar functional.

At a self column $j\in I$ we require $(R'_j)^*w_j=0$. If $r_j>0$, taking the orthogonal projection of $L_j$ off $R'_j$ gives exactly the minimum defining $q_{Ij}$. Completing the square yields
$$
 q_{Ij}=\frac{\det M_I}{(M_I)_{jj}}|X_{\bar j,j}|^2.
$$
If $r_j=0$, positivity forces the corresponding off-diagonal entries of $M_I$ to vanish. The minimum defining $q_{Ij}$ is then $|X_{\bar j,j}|^2$. It bounds the squared projection residual from above. Equality for an arbitrary existing representation can fail, for instance when $R'_j=R'_{\bar j}$ and $X_{\bar j,j}\ne0$. In all cases the triangle inequality gives $\sqrt{m_I}\le s_I$. For the singleton the entrywise modulus bound gives the same estimate.

Conversely, for any prescribed $M_I$, take $r_i=\sqrt{(M_I)_{ii}}$ and factor $M_I^t$ as the Gram matrix of the vectors $r_iR'_i$. For a zero weight choose its unit row vector orthogonal to the active row. This choice realizes the full residual in the zero-weight case. Use the projected residual for a self column and $L_j$ otherwise. When it is nonzero, take $w_j$ to be its unit direction multiplied by $e^{-\mathrm i\arg\eta_j}$, with arbitrary phase if $\eta_j=0$. For zero residual take $w_j=0$. With the nonnegative output test $r$ and these rows the scalar test attains $s_I$. The output norm is at least this scalar value. The singleton can attain $s_C$ at the same time. All constructions use one common $X,\eta$, since the symbols are chosen independently by blocks.

These two comparisons prove equality of the maxima in (A). They do not require pointwise equality of the output norm with the chosen scalar test for every prescribed Gram matrix. Attainment follows from the compact original testing problem and its upper comparison. For any contraction, $0\le s_I\le\|V_I\|_2\le1$, since the sum before removing the self components is at most $\operatorname{Tr}M_I=1$ for a pair, and at most one for the singleton.

## 3. A relaxation that fails and a feasible complex witness

### 3.1. Squared moduli alone can overestimate the score

Replace the condition $P_{ij}=|X_{ij}|^2$ for a unitary $X$ by double stochasticity in a calculation with diagonal Gram matrices. Consider
$$
 P=\frac1{14}\begin{pmatrix}
 0&5&4&5&0\\7&0&0&0&7\\4&5&0&5&0\\0&0&7&0&7\\3&4&3&4&0
 \end{pmatrix},
 \qquad (p_1,\ldots,p_5)=\frac1{200}(36,59,36,59,10).
$$
All row and column sums are one. Set $M_A=M_B=\operatorname{diag}(4/5,1/5)$. The diagonal entries of $P$ vanish, and the formal vectors of the $q$ values are
$$
 q_A=(1/10,2/7,8/35,2/7,1/10),\quad
 q_B=(8/35,2/7,1/10,2/7,1/10),\quad
 q_C=(3/14,2/7,3/14,2/7,0).
$$
Taking the integer parts of $10^6\sqrt{p_jq_{Ij}}$ and summing gives $988351,988351,973432$. Thus the relaxed score is at least
$$
 \frac{2(988351)^6+(973432)^6}{10^{36}}>2.7150325.
$$
Rows 2 and 4 have exactly one common nonzero column, column 5. Their inner product cannot vanish for any phases. Columns 1 and 5 likewise meet only in row 2. For instance orthogonality would require $2\max_j|X_{2j}X_{4j}|\le\sum_j|X_{2j}X_{4j}|$. Even a square contraction with these squared moduli would have to be unitary, since its five squared singular values are at most one and sum to five. The relaxed feasible set therefore cannot certify the upper bound $2.67$.

### 3.2. A feasible complex witness with entries of $X,M_A,M_B$ in $\mathbb Q(\mathrm i)$ and rational squared input magnitudes $|\eta_j|^2$

An ordered pair below denotes the real and imaginary parts of a Gaussian integer. The vectors are rows.
```text
a =
(114272701,45674448)
(-491925675,299154456)
(-124291005,-556053511)
(439411632,212254034)
(300987074,0)

b =
(-638278883,-49524517)
(87119364,-121034445)
(120803166,242736753)
(292312549,-72665467)
(635347808,0)

c =
(496126728,0)
(498114770,0)
(498114770,0)
(496126728,0)
(107144247,0)
```
Let $\mathcal J$ reverse the first four coordinates and fix the fifth. Set
$$
 X_{\rm int}=\begin{pmatrix}a\\b\\\mathcal J b\\\mathcal J a\\c\end{pmatrix},
 \qquad N=1000000005,\qquad X=X_{\rm int}/N.
$$
For each row of $X_{\rm int}X_{\rm int}^*$ sum the absolute real and absolute imaginary parts of its entries. In order the results are
```text
1000000002545766564
1000000002884939962
1000000002884939962
1000000002545766564
 999999999886328737
```
The spectral radius is bounded by the maximum absolute row sum, which is at most the maximum above. Its gap from $N^2=1000000010000000025$ is at least $7115060063$. Thus $\|X\|<1$.

Use nonnegative input entries with squares
$$
 (p_j)_j=10^{-6}(196977,244426,244426,196977,117194).
$$
The five squared entries sum to one. Use
$$
 M_A=10^{-6}\begin{pmatrix}
 682834&52722+28746\mathrm i\\
 52722-28746\mathrm i&317166
 \end{pmatrix}
$$
and let $M_B$ exchange both rows and columns of $M_A$. Both have trace one and determinant $53241446661/250000000000>0$.

The following entries are $\lfloor10^9\sqrt{p_jq_{Ij}}\rfloor$.

| Block | 1 | 2 | 3 | 4 | 5 | Sum |
|---|---:|---:|---:|---:|---:|---:|
| $A$ | 158678819 | 233247372 | 235578498 | 202754761 | 156898175 | 987157625 |
| $B$ | 202754761 | 235578498 | 233247372 | 158678819 | 156898175 | 987157625 |
| $C$ | 220191414 | 246265240 | 246265240 | 220191414 | 0 | 932913308 |

Each integer $k$ can be verified by $k^2\le10^{18}p_jq_{Ij}<(k+1)^2$ after clearing denominators. An additional check used $G=M_I^t$ and the coefficient vector
$$
 v=\overline{x_{Ij}}-e_j\frac{(G\overline{x_{Ij}})_j}{G_{jj}}
$$
in a self column, with $v=\overline{x_{Ij}}$ elsewhere. Over all ten pair columns the Gaussian integer check after clearing denominators gave $v^*Gv=x_{Ij}^tGv=q_{Ij}$ and $(Gv)_j=0$ at every self column. Factoring $G$ as in Section 2 realizes these residuals by joint Schur contractions. Consequently
$$
 T^6\ge\frac{2(987157625)^6+(932913308)^6}{10^{54}}>2.5100017.
$$
The numerator of the excess over $2.5100017$ at this denominator is
```text
31693116932883273436149851899955847098558229794
```
The witness uses complex entries. No real-only lower bound of the same size is asserted.

## 4. Fifth-column and complementary-minor obstructions

Throughout Sections 4–10 take $X$ unitary unless the contrary is explicit. For the scalar tests in (A) define
$$
 Q_I=q_{I5},\qquad \ell_I=1-\|V_I\|^2,\qquad
 t=|X_{55}|^2,\qquad P=p_5.
$$
Before removing self components, each block has total squared size one by row orthogonality and the trace condition. In particular $\ell_I\ge0$ and $\ell_C=t$. Conditions on the Gram matrices apply to a choice scoring $\Psi\ge64/25$. For an original test with $\Phi\ge64/25$, Section 2 produces such a choice by norming its outputs.

### 4.1. A joint restriction on losses and column mass

We prove
$$
 \boxed{\Psi\ge64/25\ \Longrightarrow\quad
 Q_A+Q_B+\tfrac52(\ell_A+\ell_B)+\tfrac{11}{5}t<\tfrac{23}{50}.}\tag{B}
$$
Put $b_I=s_I^2$. Under this score assumption every $b_I\ge(14/25)^{1/3}>103/125$ because the other two cubes are at most one each. The difference after cubing the last comparison is $1023/1953125$. Also $b_C\le(1-P)(1-t)$, so $P,t\le22/125$.

Splitting off column 5 gives
$$
 b_I\le H(P,Q_I,\ell_I)
 =\big(\sqrt{PQ_I}+\sqrt{(1-P)(1-Q_I-\ell_I)}\big)^2 .
$$
For fixed $P$ this is concave in the last two variables on their triangle. The cross term is a nonnegative multiple of the geometric mean of two nonnegative affine functions. Take $q,\ell$ to be the averages for the two pairs. If the asserted strict bound fails, then
$$
 q+\tfrac52\ell\ge a,\qquad a=23/100-11t/10>P.
$$
Indeed $P(1-t)\le22/125-t$ and
$$
 a(1-t)-22/125+t=0.054-0.33t+1.1t^2>0.
$$
The point $(P,0)$ gives the maximum 1 of $H$. Mixing towards it up to the line $q+5\ell/2=a$ cannot decrease $H$. On that line $0\le q\le a$ and the second square root contains the factor $1-2a/5-3q/5$. The unconstrained maximizing coordinate is $25P(1-2a/5)/(9+6P)$, by Cauchy–Schwarz or differentiation. Clipping it at $a$ gives
$$
 \frac{b_A+b_B}{2}\le h=
 \begin{cases}
 (\sqrt{Pa}+\sqrt{(1-P)(1-a)})^2,&a\le25P/(9+16P),\\
 (1+2P/3)(1-2a/5),&a>25P/(9+16P).
 \end{cases}
$$
Here $1/2<h\le1$ under the score assumption. Convexity on the segment of fixed sum, together with $b_A,b_B\le1$, gives
$$
 \Psi\le1+(2h-1)^3+[(1-P)(1-t)]^3.
$$
On the second branch the right side is convex in $P$ between zero and $9a/(25-16a)$, since the cubed affine quantities are nonnegative there. At the upper endpoint it agrees with the first branch. At $P=0$ it is convex in $t$ and its endpoint values are $4967458/1953125$ and $75519880804/30517578125$, both below $64/25$.

On the first branch put
$$
 \begin{aligned}
 B_0&=1-2(P+a)+4Pa,\qquad R=P(1-P)a(1-a),\\
 C_0&=(1-P)(1-t),\\
 A_0&=39/25-B_0^3-48B_0R-C_0^3,\\
 D_0&=A_0^2-R(12B_0^2+64R)^2 .
 \end{aligned}
$$
Since $2h-1=B_0+4\sqrt R$, it suffices to have $A_0>0$ **before squaring** and $D_0>0$. The following rational certificate covers the entire square $[0,22/125]^2$ with eight equal intervals in $P$ and four in $t$.

| Polynomial | Degree used on each axis | Coefficients tested | Least Bernstein coefficient |
|---|---:|---:|---:|
| $B_0$ | 1 | 128 | $2187/6250$ |
| $A_0$ | 3 | 512 | $397285321/1953125000$ |
| $D_0$ | 6 | 1,568 | $197312041712899/610351562500000000$ |

For a direct way to reproduce all entries, on $[l,r]$ replace each monomial $x^i$ of a polynomial of degree at most $d$ by the list
$$
 b_k=\binom{d}{k}^{-1}\sum_{j=0}^i
       \binom{i}{j} l^{i-j}r^j\binom{d-i}{k-j},\qquad 0\le k\le d,
$$
taking out-of-range binomial coefficients as zero. This is the coefficient of $z^k$ in $(l+rz)^i(1+z)^{d-i}$ divided by $\binom{d}{k}$. Use the outer product of the two lists for a bivariate monomial and sum with its rational coefficients. These are the Bernstein coefficients because $x=(l+rz)/(1+z)$ parametrizes the interval. The Bernstein basis is nonnegative and sums to one. Appendix C gives executable arithmetic for this computation. The strict comparisons contradict the score assumption and prove (B).

### 4.2. Complementary minors

For $I=A,B$ write $\bar I$ for the other pair and set
$$
 Y_I=X_{I,I},\quad f_I=X_{I,5},\quad g_I=X_{5,I},\quad D_I=|\det Y_I|.
$$
If both $Y_I$ and both $M_I$ are invertible define the scalars
$$
 R_I^{\rm min}=g_I(Y_I^*M_IY_I)^{-1}g_I^* .
$$
Then
$$
 \boxed{\Psi\ge64/25\ \Longrightarrow\quad
 R_A^{\rm min}+R_B^{\rm min}>1740/253.}\tag{C}
$$
The superscript distinguishes these scalars from the compressed projections used below. The principal minor on $I\cup\{5\}$ has absolute determinant $D_{\bar I}$ by the complementary-minor identity for $X^{-1}=X^*$. For a direct derivation put $Y_{\bar I}$ first in the block order and denote its Schur complement by $S$. Then $|\det Y_{\bar I}||\det S|=|\det X|=1$ and the other principal block of $X^{-1}$ is $S^{-1}$. Taking absolute determinants gives the stated equality. A Schur complement in $Y_I$ now gives
$$
 \frac{D_{\bar I}}{D_I}
 =|X_{55}-g_IY_I^{-1}f_I|
 \le\sqrt t+\sqrt{Q_I R_I^{\rm min}},
$$
where we inserted $M_I^{-1/2}M_I^{1/2}$ and used Cauchy–Schwarz. The two ratios have product one. Their sum is at least two, hence
$$
 (Q_A+Q_B)(R_A^{\rm min}+R_B^{\rm min})\ge4(1-\sqrt t)^2.
$$
If the asserted lower bound failed, then
$$
 Q_A+Q_B+\tfrac{11}5t\ge
 \tfrac{253}{435}(1-\sqrt t)^2+\tfrac{11}5t\ge\tfrac{23}{50}.
$$
The quadratic has its minimum at $\sqrt t=23/110$. This contradicts (B). In the formal relaxation of Section 3.1 the corresponding scalar for either pair is only $(3/14)/(1/10)+(2/7)/(2/7)=22/7$. There is no assertion of (C) at a singular inverse.

## 5. Converting a quadratic deficit to a sixth-power bound

The vectors $V_I$ have nonnegative entries and norm at most one. Define
$$
 D=3-\tfrac13\|V_A+V_B+V_C\|^2,\qquad
 L=\ell_A+\ell_B+\ell_C .
$$
Then $D-L=\sum_I\|V_I-\tfrac13\sum_J V_J\|^2\ge0$.

**Lemma 2.** In each row of the table, $D-L/8\ge d$ implies $\Psi<G$.

| $d$ | $G$ | Auxiliary lower bound $B_*$ |
|---:|---:|---:|
| $119/1000$ | $2.67$ | $2.8854$ |
| $164/1000$ | $2.559$ | $2.8451$ |

**Proof.** Number the three blocks by $i$. Suppose that $\sum_i s_i^6\ge G$. Each $s_i^6\ge559/1000$ and hence $s_i^5>3/5$, since $(559/1000)^5>(3/5)^6$. Set
$$
 a_i=\frac{3s_i^5}{\sum_j s_j^5}=1+\epsilon_i,\qquad
 \sum_i\epsilon_i=0,\qquad \sum_i\epsilon_i^2=6w^2,\qquad w\ge0 .
$$
The range $\Delta$ of the $a_i$ is at most $3(1-3/5)/2.559=400/853<1/2$, since $\sum s_i^5\ge\sum s_i^6$. For three numbers of range $\Delta$, the sum of squared pairwise differences is at most $2\Delta^2$ by convexity in the intermediate value. It equals $3\sum\epsilon_i^2$. Thus $w\le\Delta/3<1/6$, and $|\epsilon_i|\le2w$ by the zero-sum condition.

Let $\mathcal V_0$ be the matrix with columns $V_i$ and let $P_0$ be the orthogonal projection onto $\mathbf1^\perp\subset\mathbb R^3$. With $a=(a_i)$ define
$$
 \begin{aligned}
 D_a&=3-\tfrac13\|\mathcal V_0 a\|^2\\
 &=\sum_i a_i\ell_i+
 \operatorname{Tr}\big[\mathcal V_0(\operatorname{diag}(a)-aa^t/3)\mathcal V_0^t\big].
 \end{aligned}
$$
The middle matrix kills $\mathbf1$. Its compression to $\mathbf1^\perp$ is the identity plus the compression of $\operatorname{diag}(\epsilon)$ minus $\epsilon\epsilon^t/3$. The diagonal perturbation after compression has trace zero and trace of its square equal to $(1-2/3)\sum\epsilon_i^2=2w^2$, by expanding $P_0=I-\mathbf1\mathbf1^t/3$. It therefore has eigenvalues $\pm w$. The rank-one term has norm $2w^2$. Since $\|\mathcal V_0 P_0\|_{\rm HS}^2=D-L$, we get
$$
 D_a\ge(1-w-2w^2)(D-L)+(1-2w)L
 \ge d\min\left\{1-w-2w^2,\tfrac87(1-2w)\right\}.
$$
The last inequality uses $D-L/8=(D-L)+7L/8$.

On the other hand, $a$ was chosen for equality in Hölder's inequality. Testing $\mathcal V_0 a$ against the unit $u$ gives
$$
 3-D_a\ge\tfrac13\left(\sum_i a_i s_i\right)^2
 \ge\frac{G^{1/3}}3\left(\sum_i a_i^{6/5}\right)^{5/3}.
$$
Taylor's formula at one through degree three has a nonnegative remainder for the power $6/5$ on the positive axis. On the circle of zero sum and squared norm $6w^2$, the maximum of $\sum\epsilon_i^3$ is $6w^3$. Indeed, for $w>0$ the multiplier equation makes the three entries roots of one quadratic, so two are equal and the maximizing triple is a permutation of $(-w,-w,2w)$. The zero case is immediate. Hence
$$
 \sum_i(1+\epsilon_i)^{6/5}
 \ge3+\tfrac{18}{25}w^2-\tfrac{24}{125}w^3
 \ge3+\tfrac{86}{125}w^2 .
$$
The tangent lower bound for the power $5/3$ and $B_*^3<9G$ give
$$
 3-D_a\ge B_*\left(1+\tfrac{86}{225}w^2\right).
$$
Each of the two possible lower bounds for $D_a$ now gives a contradiction. Specifically, the two quadratics
$$
 \begin{aligned}
 &B_*(1+86w^2/225)-3+d(1-w-2w^2),\\
 &B_*(1+86w^2/225)-3+\tfrac87d(1-2w)
 \end{aligned}
$$
have positive leading coefficients. Completing the square gives the following minima on the entire real line.

| $d$ | First quadratic | Second quadratic |
|---:|---:|---:|
| $.119$ | $94697/308880000$ | $1595403/344645000$ |
| $.164$ | $2104763/8543930000$ | $134541027/599462570000$ |

Both entries in each row are positive. This proves the strict claim. $\square$

## 6. Bounds on the contribution of a pair of columns

Let $m,n\in[0,1/2]$ be the smaller eigenvalues of $M_A,M_B$, respectively. Choose associated unit eigenvectors $e,f$ embedded in their disjoint coordinate blocks. At a repeated eigenvalue, any unit eigenvector in the corresponding pair may be chosen. Write $X_j$ for column $j$ of $X$ and put
$$
 x=|e^*X_5|^2,\qquad y=|f^*X_5|^2,\qquad z=x+y,\qquad
 \gamma=1/7,\quad c=1-\gamma=6/7.
$$
For a column $j$ let
$$
 E_j=x_{Aj}^*M_Ax_{Aj}+x_{Bj}^*M_Bx_{Bj}+|X_{5j}|^2,
 \qquad G_j=\tfrac13\left(\sum_I\sqrt{q_{Ij}}\right)^2 .
$$
Unitarity gives $\sum_j E_j=3$, and
$$
 D-\gamma L=\sum_j\left[E_j-G_j-\gamma\left(E_j-\sum_Iq_{Ij}\right)\right].
$$

### 6.1. The fifth column

For a parameter $a\in[1/2,2]$ set
$$
 \alpha=(2-a)/3,\qquad\beta=(2-1/a)/3,\qquad
 \kappa=\min\{\alpha(1-m),\beta(1-n)\},
 \qquad F=\alpha mx+\beta ny+\kappa(1-z).
$$
The contribution at column 5 is
$$
 Q_A+Q_B+ct-\tfrac13(\sqrt{Q_A}+\sqrt{Q_B})^2
 \ge \alpha Q_A+\beta Q_B+ct\ge F+(c-\kappa)t .
$$
The first inequality uses $2\sqrt{Q_AQ_B}\le aQ_A+Q_B/a$. The two remaining eigendirections of the pairs together have fifth-column squared mass $1-z-t$, proving the second inequality. We have $0\le\kappa\le1/3$ because at least one of $\alpha,\beta$ is at most $1/3$.

### 6.2. Choosing the two self-column weights

We give the argument for $A$. Use parameters $X_0,\delta$ with
$$
 0\le X_0<1,\quad Y=X_0(1-n)<1,\quad \delta\ge0,\qquad
 h(w)=3-\frac1{1-wX_0}-\frac1{1-wY},\qquad h(1)>0 .
$$
In particular **both inner denominators** and $h(w)$ are positive for $0\le w\le1$. Write
$$
 \Theta(w)=1/h(w),\qquad H=\Theta(1)-1,\qquad
 p=Y+mH+\delta,\qquad l=Y-X_0n=X_0(1-2n).
$$
The letters $p,l$ in this section are auxiliary coefficients, distinct from the input probabilities $p_j$ and the losses $\ell_I$. Assume $Y<c(1-m)$. When $m>0$ impose
$$
 \boxed{
 \begin{aligned}
 c_1&=\frac1{cm}-\frac1{(c+H)m+Y+\delta},\\
 d_0&=\frac1{(c+H)m}-\frac1{(c+H)m+\delta},\\
 d_1&=\frac1{c(1-m)-Y}-\frac1{(c+H)(1-m)},\\
 c_1+d_0&\ge d_1 .
 \end{aligned}}\tag{D}
$$
Put $W=cM_A+p\,ee^*$ on the pair. There are $w_j\in[0,1]$ for $j\in A$, with $\sum_{j\in A}w_j=1$, such that
$$
 \boxed{(\Theta(w_j)-\gamma)q_{Aj}
     \le x_{Aj}^*(W-w_jYI)x_{Aj}.}\tag{E}
$$

To prove this first take $m>0$. If $b_j$ is the unit coordinate direction of the other row of $A$, the self-column formula reads
$$
 q_{Aj}=\frac{|b_j^*x_{Aj}|^2}{b_j^*M_A^{-1}b_j}.
$$
The two eigenvalues of $W-wYI$ are $(c+H)m+(1-w)Y+\delta$ and $c(1-m)-wY$. Both are positive. Weighted Cauchy–Schwarz makes it sufficient to prove
$$
 b_j^*(W-wYI)^{-1}b_j
 \le\frac{h(w)}{1-\gamma h(w)} b_j^*M_A^{-1}b_j.
$$
The left side is convex as a sum of nonnegative multiples of reciprocals of positive affine functions. On the right, differentiating the two reciprocal terms and applying Cauchy–Schwarz gives
$$
 (h')^2\le (3-h)(-h'')/2,\qquad
 (1-\gamma h)h''+2\gamma(h')^2\le(1-3\gamma)h''\le0.
$$
Thus the right side is concave. At $w=0,1$ the right side minus the left side equals $c_1 b$ and $d_0 b-d_1(1-b)$ respectively, where $b=|b_j^*e|^2$. Linear interpolation proves sufficiency of
$$
 (1-w)c_1 b\ge w[d_1(1-b)-d_0b].
$$
The two values of $b$ sum to one. The constants $c_1,d_0,d_1$ are nonnegative. If one right-hand bracket is nonpositive give that column weight one and the other zero. Otherwise both brackets are positive, $0<b<1$ and $d_1>d_0$. Their product is
$$
 (d_1+d_0)^2 b(1-b)-d_1d_0
 \le (d_1-d_0)^2b(1-b)\le c_1^2b(1-b).
$$
The first inequality uses $4b(1-b)\le1$, and the last uses (D). For a bracket $r>0$ the allowed weights form the interval from zero to $c_1b/(c_1b+r)$. Cross multiplication shows that the product comparison makes the two upper endpoints sum to at least one. This gives the required simultaneous choice.

When $m=0$, the trace condition gives a self column with positive $(M_A)_{jj}$, and its $q_{Aj}$ is zero. Give it weight one. The eigenvalues of $W-YI$ are $\delta$ and $c-Y$. The other weight is zero, and $c q_{Aj}\le c x_{Aj}^*M_A x_{Aj}\le x_{Aj}^*W x_{Aj}$ proves (E) there. This proof uses no continuity at a zero diagonal.

### 6.3. Summing the column estimates

For $j\in A$ write $w=w_j$. The reciprocals of $\Theta(w),1-wX_0,1-wY$ sum to three. Weighted Cauchy–Schwarz gives
$$
 G_j\le \Theta(w)q_{Aj}+(1-wX_0)q_{Bj}+(1-wY)q_{Cj}.
$$
At this column only $A$ can lose mass through the self constraint. The identity
$$
 q_{Bj}=(1-n)\|x_{Bj}\|^2-(1-2n)|f^*X_j|^2
$$
and (E) give
$$
 \begin{aligned}
 G_j+\gamma(E_j-\textstyle\sum_I q_{Ij})-E_j
 &\le p|e^*X_j|^2-wY\|x_{Aj}\|^2-wX_0q_{Bj}-wY|X_{5j}|^2\\
 &=-wY+p|e^*X_j|^2+w l|f^*X_j|^2\\
 &\le-wY+p|e^*X_j|^2+l|f^*X_j|^2 .
 \end{aligned}
$$
Here the column has norm one and $l\ge0$. The argument for $B$ interchanges $m,n$ and $e,f$, with independent price parameters. Write its three coefficients corresponding to $Y,p,l$ as $Z,q,k$. In particular the coefficient on $e$ in a $B$ column is $k$ and the coefficient on $f$ is $q$. The scalar $Z$ in this calculation denotes a price, while the symbol of an admissible test was denoted by the same letter in Section 1.

## 7. Compression of the column projections

Let $R_A,R_B$ now denote the compressions to the ordered basis $(e,f)$ of the orthogonal projections onto the column spaces indexed by $A,B$. Unitarity gives
$$
 R_A,R_B\succeq0,\qquad R_A+R_B=R=I-\nu\nu^*,\qquad
 \nu=(e^*X_5,f^*X_5)^t,\quad (|\nu_1|^2,|\nu_2|^2)=(x,y).
$$
Set
$$
 C_{\rm act}=\operatorname{Tr}\!\left(\operatorname{diag}(p,l)R_A+
                          \operatorname{diag}(k,q)R_B\right),\qquad
 C_*=\max_{0\le P\le R}
 \operatorname{Tr}\!\left(\operatorname{diag}(p,l)P+
                          \operatorname{diag}(k,q)(R-P)\right).
$$
Summing Section 6, using the two weight sums equal to one, yields
$$
 \boxed{
 D-\gamma L\ge F+(c-\kappa)t+Y+Z-C_{\rm act}
 \ge F+(c-\kappa)t+Y+Z-C_* .}\tag{F}
$$
The cost $C_*$ depends on the fifth-column coordinates only through $x,y$, since diagonal unitary conjugation removes their phases.

For $d=p-k\ge0,\ e'=q-l\ge0$ one has
$$
 \boxed{
 \begin{aligned}
 2C_*={}&(p+k)(1-x)+(q+l)(1-y)\\
 &+\sqrt{[d(1-x)-e'(1-y)]^2+4de'(1-z)} .
 \end{aligned}}\tag{G}
$$
Indeed write $P=R^{1/2}SR^{1/2}$ with $0\le S\le I$, using the inverse on the support if $R$ is singular. The maximum of the variable part is the trace of the positive part of $R^{1/2}\operatorname{diag}(d,-e')R^{1/2}$. Diagonalize this Hermitian matrix and choose its positive spectral projection for $S$. The Hermitian matrix has trace $d(1-x)-e'(1-y)$ and its determinant is $-de'(1-z)$. The larger eigenvalue is nonnegative and the smaller nonpositive, which gives (G), also when the determinant vanishes.

If the ordering fails, an upper bound follows by replacing both $p,k$ by $\max(p,k)$ and both $q,l$ by $\max(q,l)$. The primary program uses this replacement only to bound the cost at an individual point.

### 7.1. Why the four eigenvalue corners suffice

Fix $x,y$ and the parameters $a$ and $(X_0,\delta)$ for each of the pairs. The weights $w_j$ establish existence in (E) and no longer occur in (F). For fixed $R$ the exact cost $C_*$ is the supremum of linear functions of the four coefficients with nonnegative slopes. It is convex and nondecreasing in each coefficient. On the positive-denominator range $H$ is increasing and convex as a function of $Y$, since $h(1)$ is positive, decreasing and concave in $Y$, and its reciprocal is increasing and convex there. Consequently $p=Y+mH+\delta$ is affine in $m$ with $n$ fixed and convex in $n$ with $m$ fixed. The analogous statement holds for $q$ after exchange. Both $l,k$ are affine. Thus $C_*$ is separately convex in $m,n$. The term $F$ is separately concave by the minimum of its two affine coefficients and $1-z\ge0$. The prices $Y,Z$ are affine.

It follows by successive interpolation on the two axes that the minimum of $F+Y+Z-C_*$ on any admissible eigenvalue rectangle occurs at a corner. For each fixed $x,y$ we interpolate the **exact** cost bound. Even if the ordering changes inside the rectangle, the four corner estimates suffice. No convexity claim about the program's piecewise price replacement is needed.

### 7.2. Uniform admission of a price on a box

A nonzero trial price uses $X_0=i/100$ for $1\le i\le44$ and $\delta=j/200$ for $0\le j\le60$. The choice $(0,0)$ is always available. Check $h(1)>0$ and $Y<c(1-m)$ at the largest $m$ and smallest $n$, where $Y,H$ are largest. For (D), $c_1$ decreases in $m$ and increases in $H,Y,\delta$. For example
$$
 \partial_m c_1=-\frac1{cm^2}
 +\frac{c+H}{((c+H)m+Y+\delta)^2}\le0.
$$
Also $d_0=\delta/(((c+H)m)((c+H)m+\delta))$ decreases in $m,H$ and increases in $\delta$. The derivative of $d_1$ in $m$ is
$$
 \frac{c}{(c(1-m)-Y)^2}-\frac1{(c+H)(1-m)^2}\ge0 ,
$$
and $d_1$ increases in $H,Y$. Thus use the upper endpoint of $m$ throughout, the lower endpoints of $Y,H$ for $c_1$ and their upper endpoints for $d_0,d_1$. This is a sufficient test on the entire box for positive $m$. The upper endpoint in every box tested is positive. Section 6.2 covers its possible zero lower endpoint directly. Interchange the roles of $m,n$ for the second pair.

### 7.3. Checking the two remaining coordinates

Use a cap $K$ on $x+y$ and set $y=(K-x)w$ for $0\le w\le1$, $0\le x\le K$. This covers also $x=K,y=0$. The new coordinate $w$ is independent of the self-column weights. At an eigenvalue corner, after any price replacement, let
$$
 \begin{aligned}
 H_0&=2(F+Y+Z-d_*)-(p+k)(1-x)-(q+l)(1-y),\\
 J_0&=d(1-x)-e'(1-y).
 \end{aligned}
$$
To bound $F+Y+Z-C_*$ below by $d_*$, the program checks
$$
 H_0\ge0,\qquad H_0^2-J_0^2-4de'(1-x-y)\ge0 .
$$
The first test precedes squaring. The first polynomial is affine in each of $x,w$ separately, so its four corners suffice. The second has degree at most two in each variable. On either rescaled unit interval, values $A,B,C$ at $0,1/2,1$ give twice the quadratic Bernstein coefficients $(2A,4B-A-C,2C)$. Applying this on both axes gives a positive multiple of all nine coefficients. Their nonnegativity proves the required comparison on the closed box.

## 8. Four rational certificates and their consequences

The following are bounds on $F+Y+Z-C_*$ for admissible choices of the auxiliary parameters, which may vary from box to box. The bound is independent of $t$.

| Region | $d_*$ | $m_{\max}$ | $x_{\max}$ | $K$ | Additional box restriction |
|---|---:|---:|---:|---:|---|
| Full | $.119$ | $1/2$ | 1 | 1 | $m\le n$ |
| $\min(m,n)\le1/80$ | $.164$ | $1/80$ | 1 | 1 | $m\le n$ |
| $z\le1/5$ | $.164$ | $1/2$ | $1/5$ | $1/5$ | $m\le n$ |
| $3x+2m\le.216$ | $.164$ | $.108$ | $.072$ | 1 | $3x+2m\le.216$ |

The other axes satisfy $0\le n\le1/2$ and $0\le w\le1$. All lower endpoints are zero. In the first three rows interchange the two pairs, including $x,y$, to arrange $m\le n$. The fourth row imposes no ordering of $m,n$ and also applies after exchanging the two pairs.

For each box the program chooses $a=v/100$, $50\le v\le200$, maximizing $F$ at the center in the four box coordinates, then chooses prices using Section 7.2 and a center comparison of $Y+Z-C_*$ with the indicated price majorant. These choices serve only to find a certificate. Acceptance requires the box-wide hypotheses and all the inequalities of Section 7.3 at all four eigenvalue corners. An undecided box is bisected in each of four coordinates, producing sixteen children. Appendix A gives the complete deterministic calculation.

**Boundary coverage.** In the first three rows boxes with lower $m$ at least upper $n$ are skipped. In the fourth row boxes with $3x_{\rm low}+2m_{\rm low}\ge.216$ are skipped. Thus the tested boxes cover the respective strict sides. Each strict side is dense in its indicated closed domain within the initial box. This holds also at zero and at the extreme corners by taking segments to an interior point of the strict side. The accepted boxes are closed and finite in number. Their union therefore includes the equality boundary. All the hypotheses were checked on whole accepted boxes. No continuity of a Gram minimum as a diagonal entry tends to zero is being used.

Here are the counts of accepted leaves by depth. The last two columns count accepted and skipped leaves over all depths.

| Region | 0 | 1 | 2 | 3 | 4 | 5 | 6 | Accepted | Skipped |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Full | 0 | 1 | 36 | 1,365 | 4,313 | 1,580 | 0 | 7,295 | 356 |
| Small eigenvalue | 0 | 0 | 19 | 3,105 | 10,383 | 9,716 | 448 | 23,671 | 0 |
| Small $z$ | 0 | 6 | 53 | 340 | 384 | 0 | 0 | 783 | 208 |
| One-sided constraint | 0 | 1 | 80 | 846 | 835 | 261 | 36 | 2,059 | 372 |

The check of the recursion includes the integer volume identity $\sum_k(A_k+S_k)16^{9-k}=16^9$ in each row, where $A_k,S_k$ are the two leaf counts at depth $k$. The split rule and exclusion inequalities establish coverage. The identity checks the accounting. Appendix B records a second proof of all 135,232 corner comparisons by a different integer test on the 33,808 accepted leaves.

Combining (F) with $c-\kappa\ge11/21$, we obtain in each region
$$
 D-L/8\ \ge\ D-L/7\ \ge\ d_*+\tfrac{11}{21}t .
$$
In the full domain Lemma 2 yields $\Psi<2.67$. The compact maximum and Section 1 now give the strict upper bound in Theorem 1. In each smaller region $\Psi<2.559$. The same stronger conclusion holds if $t\ge189/2200$ because
$$
 119/1000+\tfrac{11}{21}\tfrac{189}{2200}=164/1000 .
$$
Consequently every unitary Gram test scoring at least $64/25$ must satisfy (B), also (C) whenever its inverses exist, and
$$
 \boxed{
 \begin{gathered}
 \min(m,n)>1/80,\qquad x+y>1/5,\qquad t<189/2200,\\
 3x+2m>.216,\qquad 3y+2n>.216 .
 \end{gathered}}
$$
The argument applies to every choice of the smaller-eigenvalue directions at multiplicity two. These are necessary conditions. They do not determine the maximum on the remaining set.

## 9. Complete transfer between the two pairs

We prove for a unitary $X$ that
$$
 \boxed{\|X_{B,A}\|=1\quad\Longrightarrow\quad\Psi<2.559.}\tag{H}
$$
The opposite orientation follows by exchange. Complete transfer means that some unit input direction supported on $A$ has its entire image in $B$.

### 9.1. Orthogonal decomposition

Choose an orthonormal basis $K,R$ of the input pair $A$ with $XK=B_0$ a unit vector of the output pair $B$. Choose unit directions $E\in\mathbb C^A$ and $B_1\in\mathbb C^B$ with $B_1\perp B_0$ so that
$$
 XR=\sqrt\omega\,E+\sqrt h\,B_1+\sqrt v\,e_5,\qquad
 \omega+h+v=1,\quad \omega,h,v\ge0 .
$$
One may fix the phase of $R$ using its image in the fifth row, then absorb the other phases into $E,B_1$. At a zero coefficient take an arbitrary compatible unit direction. Write
$$
 a^2=E^*M_AE,\qquad b^2=B_1^*M_BB_1,\qquad 0\le a,b\le1 .
$$
In Sections 9–10 the letters $a,b$ have this meaning. The other three columns are orthogonal to $B_0$. Let $U,W$ be the rows $B_1^*X,e_5^*X$ restricted to those columns, indexed locally by $1,2,5$ with $1,2$ the two $B$ columns. By subtracting the contributions of $K,R$ from the unit row norms and row inner product,
$$
 \|U\|^2=1-h,\qquad \|W\|^2=1-v,\qquad
 |\langle U,W\rangle|=\sqrt{hv}.
$$
The self blocks $Y_A,Y_B$ both have rank at most one. Conversely if both self blocks of a unitary are singular, choose unit vectors in their respective kernels. Their images are orthogonal and belong to $B\oplus C$ and $A\oplus C$, respectively. Their only possible common coordinate is the one-dimensional $C$, so at least one fifth component vanishes. One orientation of complete transfer follows. This converse uses unitarity. The zero contraction already shows why singularity alone is insufficient for general contractions.

### 9.2. A large value of $b$

Suppose $b>.945$ and $\Psi\ge2.559$. The Gram matrix of $V_B,V_C$ has diagonal entries at most one and off-diagonal entry at most $\sqrt{1-Q_B}$ because $V_{C5}=0$. Its largest eigenvalue bounds $s_B^2+s_C^2$, so
$$
 s_B^2+s_C^2\le1+\sqrt{1-Q_B}.
$$
If $Q_B\ge.46$, concentrating this sum in two coordinates of size at most one gives $\Psi\le2+.54^{3/2}<2.559$. Thus $Q_B<.46$.

Use $m,x$ for the smaller eigenvalue and associated squared fifth-column coordinate **of $B$** after exchanging the names of the pairs in Section 8. We have $m\le1-b^2<4279/40000<.108$. The fifth column in $B$ is $U_5B_1$. Thus $Q_B=b^2|U_5|^2$, and the eigenvector decomposition of $B_1$ gives
$$
 x=|U_5|^2\frac{1-m-b^2}{1-2m}
 \le\frac{.46}{.945^2\cdot.786}(.108-m)
 <\tfrac23(.108-m).
$$
Indeed $1-2m>.786$ and the displayed coefficient is $9200000/14038353<2/3$. Hence $3x+2m<.216$, excluded by the fourth certificate in Section 8.

### 9.3. A small or moderate value of $b$

For $b\le.945$ we will prove
$$
 \boxed{\|V_A+V_B+V_C\|^2+gL<8.508,\qquad g=3/8.}\tag{I}
$$
This is equivalent to $D-L/8>.164$. The rest of Section 9 reduces (I) to positive definiteness on rectangles. Section 10 proves the finite inequalities.

For a self block of rank at most one, write its columns as $E r_j$ for a fixed unit vector $E$ in that pair. The corresponding entries of its $V$ vector are $\chi_j|r_j|$, where
$$
 0\le\chi_j\le a,\qquad
 \chi_j\le\sqrt{(M_A)_{\bar j\bar j}}\,|E_{\bar j}|,\qquad
 \chi_1+\chi_2\le1 .
$$
Here $\chi_j$ is obtained by using $E$ in the minimum of Section 2.2, even if $r_j=0$. Taking the removed coordinate to be $E_j$ proves the second bound, and Cauchy–Schwarz proves the third. The $B$ version uses $B_1,b,M_B$.

At a self column the score in (I) has quadratic coefficient $(1-g)|r_j|^2\ge0$ in $\chi_j$, and its linear coefficient is nonnegative. Its loss contribution is $g(a^2-\chi_j^2)|r_j|^2$ for an $A$ column. We may maximize over the enlarged polygon $0\le\chi_j\le a,\ \chi_1+\chi_2\le1$. Monotonicity puts the maximum on the upper boundary, and convexity gives an endpoint there. Thus, up to the order of the two columns, use
$$
 \chi_1=a,\qquad\chi_2=\min(a,1-a).
$$
For $a\le1/2$ these are both $a$. The same argument applies separately to the $B$ columns with $b$ in place of $a$. Our estimates allow both orders and do not need the extremal coefficients to arise from the original matrices.

### 9.4. The two input columns in $A$

Index the columns in the order just chosen, and put $o_i=|R_i|^2$, where $R_i$ denotes the coordinate of the input basis vector $R$. Then $o_1+o_2=1$ and $|K_1|^2=o_2$, $|K_2|^2=o_1$. Here $(\chi_1,\chi_2)$ is a vertex of the enlarged polygon in Section 9.3 that maximizes the total contribution of the two $A$ columns. For the upper estimate we replace the self entries $V_{Ai}$ by $\widetilde V_{Ai}$ and keep the singleton entries $V_{Ci}$ unchanged. Thus we use
$$
 \widetilde V_{Ai}=\chi_i\sqrt{\omega o_i},\qquad V_{Ci}=\sqrt{vo_i}.
$$
Write $T_i=V_{Bi}$. Summing the quadratic forms of $M_B$ over the two $A$ input columns in the basis $K,R$ gives
$$
 T_1^2+T_2^2=1-b^2+b^2 h.
$$
The triangle inequality for the seminorm from $M_B$ gives
$$
 T_1\le b\sqrt{ho_1}+\sqrt{(1-b^2)o_2}.
$$
For $d_1\ge d_2>0,\ \xi>0$ define
$$
 k_i=1+1/d_i,\quad t_1=q_2=0,\qquad
 t_2=(d_1-d_2)(1-b^2)(1+1/\xi),\quad
 q_1=(d_1-d_2)b^2(1+\xi).
$$
These coefficients are local to the rectangle calculation. The total contribution of the $A$ columns to (I) is bounded above by
$$
 \begin{aligned}
 &(1+d_2)(1-b^2+b^2h)\\
 &\quad+\sum_{i=1}^2 o_i\big[
 k_i(\chi_i\sqrt\omega+\sqrt v)^2
 +g(a^2-\chi_i^2)\omega+t_i+q_i h\big].
 \end{aligned}
$$
Indeed apply $(T_i+S_i)^2\le(1+d_i)T_i^2+k_i S_i^2$ with $S_i=\sqrt{o_i}(\chi_i\sqrt\omega+\sqrt v)$. The remaining $(d_1-d_2)T_1^2$ is at most $o_1q_1h+o_2t_2$ by the analogous inequality with parameter $\xi$.

### 9.5. The two input columns in $B$ and column 5

In the remainder of this estimate $r,u$ are positive scalar parameters, separate from the input vector in (A). Define
$$
 \begin{gathered}
 L_r=1+r,\qquad J=1+1/r,\qquad\lambda=g/J,\qquad c_0=(2b-1)_+,\\
 k=(1-\lambda)c_0,\qquad
 \alpha=(2u-k)^2/(8u),\qquad\beta=1+1/(2u).
 \end{gathered}
$$
Assume
$$
 \boxed{2u\ge k,\qquad4\alpha(\beta-\lambda)\ge\beta^2c_0^2.}\tag{J}
$$
We claim that this group of three columns contributes at most
$$
 \boxed{L_r(1-a^2\omega)+J\big[(b^2+\alpha)(1-h)
                +\beta(1-v+c_0\sqrt{hv})\big].}\tag{K}
$$

For the proof, the sum of the squares of $V_A$ in these columns is $1-a^2\omega$ by unitarity. There is no $A$ self loss here. Use $(V_A+V_B+V_C)^2\le L_r V_A^2+J(V_B+V_C)^2$ componentwise. Inside the $J$ term the losses now carry weight $\lambda$.

Put
$$
 q=|U_5|^2,\qquad t=|W_5|^2,\qquad
 Y=1-h-q,\qquad w=1-v-t,\qquad
 D_0=|U_1W_1|-|U_2W_2| .
$$
Thus $Y,w$ are the sums of the first two squared moduli of $U,W$. Column 5 contributes $b^2q+\lambda t$ inside the $J$ term. In the two $B$ columns use the two extreme coefficients $b,\min(b,1-b)$ from Section 9.3. When $b\ge1/2$, the second squared coefficient drops from $b^2$ by $2b-1$ and the lost part is weighted by $\lambda$. The cross terms have coefficients $1+c_0,1-c_0$. When $b\le1/2$ both cross coefficients are $2b\le1$, and $c_0=k=0$. Thus in both cases the entire inner sum is at most
$$
 b^2(1-h)+w+\lambda t+c_0D_0+
 |U_1W_1|+|U_2W_2|-k|U_2|^2 .
$$
By row orthogonality and the reverse triangle inequality for the first two complex products,
$$
 D_0\le\big|\overline U_1 W_1+\overline U_2 W_2\big|
 \le\sqrt{hv}+\sqrt{qt}=:D_+.
$$
Cauchy–Schwarz applied to $(|U_1|,|U_2|)$ and $(|W_1|+k|U_1|/2, |W_2|-k|U_2|/2)$ bounds the last three terms by
$$
 -kY/2+\sqrt{Y(w+kD_0+k^2Y/4)} .
$$
The radicand is a product of two nonnegative squared norms. Replace the signed $D_0$ in both occurrences by the nonnegative $D_+$ **before increasing any coefficient of this residual**. Using $2\sqrt{YQ}\le uY+Q/u$ with $Q=w+kD_++k^2Y/4$ bounds the last display by
$$
 \alpha Y+w/(2u)+kD_+/(2u).
$$
Now $c_0+k/(2u)\le\beta c_0$. By (J) and $\beta>\lambda$,
$$
 \beta c_0\sqrt{qt}\le\alpha q+(\beta-\lambda)t .
$$
The $q,t$ terms cancel upon substituting $Y=1-h-q$ and $w=1-v-t$, leaving exactly (K). This argument includes zero values of $Y,w,q,t$.

## 10. A twenty-rectangle certificate for (I)

### 10.1. The matrix to be checked

Since $o_1+o_2=1$, it suffices to bound the sum of the common term in Section 9.4, the bracket for one index $i$ and (K), separately for each $i$. Use the order $(\sqrt\omega,\sqrt v,\sqrt h)$ and homogenize constants by $\omega+v+h=1$. Set
$$
 M=8.508,\qquad
 D_i=(1+d_2)(1-b^2)+t_i+L_r+J(b^2+\alpha+\beta).
$$
The difference between $M$ and this upper estimate is the quadratic form of the real symmetric matrix $P$ given by
$$
 \begin{aligned}
 P_{11}&=M-D_i+(L_r-g)a^2-(k_i-g)\chi_i^2,\\
 P_{22}&=M-D_i+J\beta-k_i,\\
 P_{33}&=M-D_i+J(b^2+\alpha)-(1+d_2)b^2-q_i,\\
 P_{12}&=-k_i\chi_i,\qquad P_{13}=0,\qquad P_{23}=-J\beta c_0/2.
 \end{aligned}
$$
For example the negative mixed term in $\sqrt{hv}$ is $-J\beta c_0\sqrt{hv}$, accounting for the factor $1/2$ in $P_{23}$. Strict positive definiteness for both indices proves (I), since the vector of square roots has norm one.

On a rectangle confined to one side of $a=1/2$ and one side of $b=1/2$, all entries are polynomials in $b$ of degree at most two for fixed $a$. The seven nonempty principal minors have degree at most six. For $\chi_i=a$, each principal minor is affine in $a^2$ because $P_{13}=0$ and $P_{12}$ enters only through its square. Both $a$ endpoints suffice. For $i=2,\ a\ge1/2$, $P_{11}$ increases and $|P_{12}|$ decreases with $a$. The other upper-triangular entries are independent of $a$. The positive lower $2\times2$ block together with
$$
 \det P=P_{11}(P_{22}P_{33}-P_{23}^2)-P_{12}^2P_{33}
$$
shows that positivity at the left endpoint suffices in this case. The check includes both endpoints in every case.

### 10.2. Data and provenance

Each row gives $a_{\min},a_{\max},b_{\min},b_{\max},r,u,d_1,d_2,\xi$ in that order. Divide every integer by 1000. The rectangles are closed. Rows 1–15 are the complete rows available in the earlier candidate. The original last five rows were unavailable in full to the independent auditor. Rows 16–20 below were constructed and checked independently to cover the remaining rectangle $[.960,1]\times[.900,.945]$. The proof uses precisely the table printed here. The unavailable part of the earlier table has not been verified.

```text
0 500 0 500 1355 831 1120 1120 1102
500 515 0 500 1340 819 1011 1000 4160
515 560 0 500 1343 804 1050 977 4380
560 630 0 500 1357 795 1103 892 6143
630 700 0 500 1388 777 1261 879 4109
700 1000 0 500 1432 709 1527 860 4928
0 500 500 800 1447 821 1123 1123 1203
500 610 500 800 1468 819 1225 1136 8571
610 700 500 800 1474 802 1353 1034 1067
700 1000 500 800 1534 902 1502 944 1000
0 500 800 945 1474 1256 1123 1123 1056
500 700 800 945 1502 1256 1477 1456 821
700 1000 800 900 1558 1215 1595 1137 296
700 860 900 945 1537 1283 1516 1087 169
860 960 900 945 1562 1287 1587 1089 156
960 1000 900 930 1563 1268 1605 984 193
960 1000 930 936 1564 1298 1624 923 162
960 1000 936 940 1566 1288 1620 930 145
960 1000 940 943 1567 1289 1616 908 140
960 1000 943 945 1568 1293 1618 904 135
```

The data block in UTF-8 with one space between entries and a final LF has 781 bytes and 20 LF characters. Its SHA-256 is
```text
2dc42bb13dc098402d8db33c4072ff03fb7e388e96a051ad2b6519cbe63424e2
```

The two sets of distinct endpoints in integer units are
$$
 \begin{aligned}
 &(0,500,515,560,610,630,700,860,960,1000),\\
 &(0,500,800,900,930,936,940,943,945).
 \end{aligned}
$$
Each of the $9\cdot8=72$ elementary rectangles is contained in exactly one listed rectangle as a whole. Their boundaries are included. Equivalently the listed rectangles have disjoint interiors and total integer area $945000$ in the enclosing $1000$ by $945$ rectangle.

### 10.3. Exact positivity checks

For both inequalities in (J) take degree-six Bernstein coefficients in $b$ once per rectangle. For the seven principal minors use the same degree at both endpoints of $a$ for each of the two indices. This gives
$$
 20\cdot 2\cdot 7+20\cdot 2\cdot 2\cdot 7\cdot 7=4200
$$
coefficients. The exact minima over this table are as follows.

| Quantity | Least coefficient |
|---|---:|
| $2u-k$ | $1407773/1237000$ |
| $4\alpha(\beta-\lambda)-\beta^2c_0^2$ | $1008591022467780937/477758431614945280000$ |
| $P_{11}$ | $15827669/30026800$ |
| $P_{22}$ | $177063/383500$ |
| $P_{33}$ | $21035006983/63455500000$ |
| $P_{11}P_{22}-P_{12}^2$ | $20775366906900740639/42503421560760000000000$ |
| $P_{11}P_{33}$ | $116090745043290787515217/307430946667087500000000$ |
| $P_{22}P_{33}-P_{23}^2$ | $78681087090822800414132778023/11376054838009542561425781250000$ |
| $\det P$ | $1423105964229923618633754881/2294700225275247336000000000000$ |

All entries are strictly positive. One calculation expanded in the polynomial variable $b$ and used the monomial transform of Section 4.1. Appendix C supplies this check. A second calculation evaluated the two original column bounds on vectors, recovered the symmetric matrix by polarization, formed the principal determinants and interpolated at seven rational nodes. More explicitly, take a real vector $x=(x_1,x_2,x_3)$ and $s=\|x\|^2$. For a fixed index $i$ form the gap directly as
$$
 \begin{aligned}
 Q(x)={}&Ms-(1+d_2)\big[(1-b^2)s+b^2x_3^2\big]\\
 &-k_i(\chi_i x_1+x_2)^2-g(a^2-\chi_i^2)x_1^2-t_i s-q_i x_3^2\\
 &-L_r(s-a^2 x_1^2)\\
 &-J\big[(b^2+\alpha)(s-x_3^2)+\beta(s-x_2^2+c_0 x_2x_3)\big].
 \end{aligned}
$$
Write $P_{jk}$ for the entries of this matrix with $i$ fixed. Polarization gives
$$
 P_{jk}=\big(Q(e_j+e_k)-Q(e_j)-Q(e_k)\big)/2 .
$$
At the rescaled nodes $j/6$ solve for the seven Bernstein coefficients by the rational matrix with entries $\binom{6}{k} j^k(6-j)^{6-k}/6^6$ for $0\le j,k\le6$, with $0^0=1$. Invertibility follows from uniqueness of degree-six interpolation. Clearing the positive denominators gives integer sign tests. The two computations gave the same nine minima and strict positivity of every coefficient.

This proves (J) and the required positive definiteness over the full region $0\le a\le1,\ 0\le b\le.945$. Hence (I) holds. By Lemma 2 and the large-$b$ argument, (H) follows.

## 11. General contractions and a neighborhood of complete transfer

Fix the original admissible $Z,\eta$ and write $\Phi(X)$ for their score. First consider $\tau_1(X)=\|X_{B,A}\|$. For a unitary $U$ choose a unit $K$ in $A$ attaining $\tau_1(U)$ and write $v=UK$. If its projection on $B$ is nonzero, let $w$ be that projection normalized. Otherwise choose any unit vector in $B$. Then $v^*w=\tau_1(U)$ is real and nonnegative.

There is a unitary rotation $S$ with $Sv=w$ and $\|S-I\|=\sqrt{2-2\tau_1(U)}$. For $v=w$ take the identity. Otherwise in the orthonormal basis consisting of $v$ and the normalized part of $w$ perpendicular to $v$, use the real rotation with cosine $\tau_1(U)$, extended by the identity on the orthogonal complement. Its difference from the identity has the asserted norm. Now $SU$ has complete transfer. For any two contractions $X,X'$ and any block $I$, joint contractivity gives
$$
 \left|\|(Z_I\circ X)\eta\|-\|(Z_I\circ X')\eta\|\right|\le\|X-X'\|.
$$
Each norm lies in $[0,1]$, where the sixth power is 6-Lipschitz. Summing the three bounds and applying (H) to $SU$ gives
$$
 \Phi(U)<2.559+18\sqrt{2-2\tau_1(U)}.
$$
For a finite unitary decomposition $X=\sum_j\theta_jU_j$ with positive coefficients summing to one, use convexity of $\Phi$, concavity of the square root and $\tau_1(X)\le\sum_j\theta_j\tau_1(U_j)$ to get
$$
 \begin{aligned}
 \Phi(X)&\le\sum_j\theta_j\Phi(U_j)\\
 &<2.559+18\sqrt{2-2\sum_j\theta_j\tau_1(U_j)}
 \le2.559+18\sqrt{2-2\tau_1(X)}.
 \end{aligned}
$$
In particular $\tau_1(X)=1$ forces $\tau_1(U_j)=1$ throughout the decomposition. Exchanging the pairs gives the bound for $\tau(X)$ in Theorem 1. Since $18^2\cdot2/648000000=10^{-6}$, the strict estimate excludes $64/25=2.560$ even at $\tau(X)=1-1/648000000$. The bound $2.559$ itself is asserted at complete transfer. This proves Theorem 1. $\square$

### 11.1. Scope

The main score bounds use the joint Schur norm on each pair, a common complex matrix, a common input and equal weights at $p=3/2$. The fifth-column and Gram conditions in Sections 4 and 8 are for unitary tests and their scalar representations. The extension in Section 11 applies to the original score for contractions. No maximizer is classified by these necessary conditions. The value $64/25$ remains a comparison lower bound from another partition. This work leaves the global $64/25$ upper bound for type $2+2+1$, its exact optimum and the maximum over the 52 set partitions of five points unresolved. The partition count follows, for example, from the counts $1,15,25,10,1$ for one through five blocks via the recursion $S(n,k)=S(n-1,k-1)+kS(n-1,k)$ with $S(0,0)=1$ and zero outside the admissible range.

## Appendix A. Full exact program for the four regions

The program uses Python 3 and the standard library. Run with assertions enabled. The source in this block, excluding the Markdown fences and including the final LF, is 3,514 UTF-8 bytes with 138 LF characters. Its SHA-256 is
```text
9548246f32e18894bb19ba1ab7cd7f30fe8db6f13a5551c98b5f252b6ae0bb47
```

```python
from fractions import Fraction as Q
from functools import lru_cache as cache
from itertools import product
from hashlib import sha256

L = 1024000
W = L*L
c = Q(6,7)

@cache(None)
def H(i,n):
    x = Q(i,100)
    y = x*(1-Q(n,L))
    v = 3-1/(1-x)-1/(1-y)
    return (y, 1/v-1 if v>0 else None)

@cache(None)
def choices(m,n,N):
    M = Q(m,L)
    out = [(0,0)]
    for i in range(1,45):
        Y,T = H(i,n)
        if T is None or Y>=c*(1-M):
            continue
        y,t = H(i,N)
        A,B = c*M,(c+t)*M+y
        C,D = c*(1-M)-Y,(c+T)*(1-M)
        E = (c+T)*M
        rhs = 1/C-1/D-1/A-1/E
        j,k = -1,61
        while k-j>1:
            mid=(j+k)//2
            d=Q(mid,200)
            if 1/(B+d)+1/(E+d)<=-rhs:
                k=mid
            else:
                j=mid
        if k<61:
            out.append((i,k))
    return out

@cache(None)
def row(m,n,opt):
    i,j=opt
    a=H(i,n)[1]
    d=a.denominator
    Y=2*i*(L-n)*d
    return Y,Y+200*m*a.numerator+j*L*d,Y-2*i*n*d,d

@cache(None)
def pair(m,n,i,j):
    Y,p,l,d=row(m,n,i)
    Z,q,k,e=row(n,m,j)
    p,l,k,q=p*e,l*e,k*d,q*d
    if p<k or q<l:
        p=k=max(p,k)
        l=q=max(l,q)
    return 2*(Y*e+Z*d),p+k,q+l,p-k,q-l,200*L*d*e

def score(t,X,Y):
    b,p,q,d,e,S=t
    A,B=W-X,W-Y
    return b*W-p*A-q*B,(d*A-e*B)**2+4*d*e*W*(W-X-Y),S

def better(a,b):
    x,r,p=a
    y,s,q=b
    D=x*q-y*p
    R,S=r*q*q,s*p*p
    if D>=0:
        h=D*D+S-R
        return h>0 or 4*D*D*S>h*h
    h=D*D+R-S
    return h<0 and 4*D*D*R<h*h

def F(m,n,v,X,Y):
    a,b=v*(200-v),100*(2*v-100)
    return a*m*X+b*n*Y+min(a*(L-m),b*(L-n))*(W-X-Y)

def B(a,b,c):
    return (2*a,4*b-a-c,2*c)

def check(m,n,x,u,w,t,K,g,v,i,j):
    r=pair(m,n,i,j)
    V=300*v*L
    rows=[]
    for a in [x,(x+u)//2,u]:
        mrow=[]
        for b in [w,(w+t)//2,t]:
            X,Y=a*L,(K-a)*b
            s,R,S=score(r,X,Y)
            h=s*V+2*S*(F(m,n,v,X,Y)-g*(V//1000)*W)
            if h<0:
                return False
            mrow.append(h*h-V*V*R)
        rows.append(B(*mrow))
    return all(min(B(*z))>=0 for z in zip(*rows))

def run(g,mi,xi,ki):
    K=ki*L//2000
    accepted=[0]*10
    skipped=[0]*10
    digest=sha256()
    def visit(l,a,x,w,h,k):
        u,b,y,t=l+mi*h,a+1000*h,x+xi*h,w+2000*h
        if (3*x+2*l>=216*L//1000 if mi==216 else l>=b):
            skipped[k]+=1
            return
        m,n=(l+u)//2,(a+b)//2
        xx,ww=(x+y)//2,(w+t)//2
        X,Y=xx*L,(K-xx)*ww
        v=max(range(50,201),key=lambda v:F(m,n,v,X,Y)*100000//v)
        best=None
        for i,j in product(choices(u,a,b),choices(b,l,u)):
            tmp=score(pair(m,n,i,j),X,Y)
            if best is None or better(tmp,best):
                best,I,J=tmp,i,j
        if all(check(M,N,x,y,w,t,K,g,v,I,J)
               for M,N in product((l,u),(a,b))):
            accepted[k]+=1
            digest.update((str((l,a,x,w,h,v,I,J))+'\n').encode('ascii'))
            return
        if h<=2:
            raise ValueError((l,a,x,w,h,v,I,J))
        h//=2
        for ends in product((l,l+mi*h),(a,a+1000*h),(x,x+xi*h),(w,w+2000*h)):
            visit(*ends,h,k+1)
    visit(0,0,0,0,512,0)
    assert sum((a+b)*16**(9-k) for k,(a,b) in
               enumerate(zip(accepted,skipped)))==16**9
    print((g,mi,xi,ki),accepted,skipped,digest.hexdigest(),flush=True)

for args in [(119,1000,2000,2000),(164,25,2000,2000),
             (164,1000,400,400),(164,216,144,2000)]:
    run(*args)
    pair.cache_clear()
    row.cache_clear()
    choices.cache_clear()
```

### A.1. Arithmetic conventions

In the program `L` is the coordinate denominator $1024000$, unrelated to the loss $L$ in the proof, and `W` is its square. Eigenvalue and coordinate endpoints are integers in units of $1/\texttt{L}$. The last three arguments in each initial call encode the coordinate caps in units of $1/2000$, with initial step $512$. At the depths used all midpoints are exact integers. The variables `X,Y` in the score calculation encode $x,y$ in units of $1/\texttt{W}$. The second coordinate uses $y=(K-x)w$. The parameter `g` encodes the target $d_*=g/1000$.

The function `H` returns the price $Y$ and the value $H$ of Section 6.2 if defined. In `choices`, the arguments are the upper endpoint of $m$ and the lower and upper endpoints of $n$. With the local names in that function, the uniform test (D) is
$$
 \frac1{B+\delta}+\frac1{E+\delta}
 \le\frac1A+\frac1E-\frac1C+\frac1D .
$$
It is monotone in $\delta$, so a binary search finds the first admissible grid point or discards the trial. The zero pair of prices is included. If $H=N/D$ in reduced form, `row` returns numerators for $Y,p,l$ over $200\,\texttt{L}\,D$ together with $D$. The two prices share a denominator in `pair`. The cost used in `score` includes the upward replacement in Section 7 when necessary. Its three returned integers $s,R,S$ represent $2(Y+Z-C_{\rm bound})$ as $(s-\sqrt R)/(S\,\texttt{W})$.

To compare two such quantities, `better` tests $D+\sqrt S>\sqrt R$ after cross multiplication, with local variable names. If $D\ge0$, write $h=D^2+S-R$. The comparison is $h>0$ or $4D^2S>h^2$ when $h\le0$. If $D<0$, compare $\sqrt S$ with $\sqrt R-D$ and obtain $h=D^2+R-S<0$ and $4D^2R<h^2$. This accounts for both signs before squaring. For the fifth-column choice, `F` gives the numerator over $300v\,\texttt{L}\,\texttt{W}$ at $a=v/100$. Distinct numerator-to-$v$ ratios differ by at least $1/40000$, so multiplying by $100000$ and taking floors preserves their order. Ties keep the first candidate. The center comparisons affect which certificates are tried. All accepted boxes pass the full interval test.

In `check`, $V=300v\,\texttt{L}$ is divisible by 1000. With `F` denoting the integer numerator, the sign test is on
$$
 h=sV+2S(\texttt{F}-g(V/1000)\texttt{W}).
$$
The polynomial to be checked after this sign test is $h^2-V^2R$. The two applications of `B` give the nine Bernstein coefficients up to a common positive factor. Section 7.3 explains their sufficiency.

### A.2. Reproduction record

The following four SHA-256 digests were obtained in the order of the calls. Each input to the digest is the concatenation, in traversal order, of the ASCII representation of the accepted tuple `(l,a,x,w,h,v,I,J)` followed by one LF for each accepted leaf. The source hash above and these leaf digests describe different data.

```text
d9b0830e705c594eb855bb31212d68673930e69109403542a744074e1d351dfa
6c49afd029c78cbc4c57088c6b7e731cfcb17494d56c9867985d30c978122535
7a410d68fde0a108ae61630e65b6b12386a51cd4eee5551c61611dd59a7caefe
2455cd5dd10375d82e89e257a254fa96629786264e7a728d84760595e5ed8da0
```

The skipped counts by depth, with trailing zeros suppressed, are $(0,4,28,144,112,68)$, all zero, $(0,4,16,60,128)$ and $(0,4,32,116,136,72,12)$. The accepted counts are in Section 8. During the independent written audit the search and acceptance logic above was run with the additional checks in Appendix B. All four digests matched the original calculation. The subsequent independent audit of the full English text reproduced all four digests and the counts at each depth. It verified all 33,808 accepted leaves, 135,232 eigenvalue corners and 736,839 product coefficients. For the full region and the small-eigenvalue region, the audit limited the sizes of three memoization caches. The traversal order, arithmetic and acceptance tests were unchanged.

## Appendix B. Independent integer verification of the accepted leaves

This check reuses the proposed boxes and prices. It verifies their sufficiency without the primary program's midpoint interpolation, radical comparison or price clipping. The two methods share the search tree and use separate mathematical tests for its accepted leaves.

For each eigenvalue corner let
$$
 \begin{aligned}
 U&=F+Y+Z-d_*-p(1-x)-l(1-y),\\
 V&=F+Y+Z-d_*-k(1-x)-q(1-y),\\
 d&=p-k,\qquad e'=q-l.
 \end{aligned}
$$
These are the margins for assigning all of $R$ to one pair or the other. Require $U,V\ge0$. If $de'\le0$, one of the two diagonal coefficient matrices dominates the other, so these two tests suffice. If $de'>0$, exchange the two extreme assignments if necessary to make both differences positive. In (G) the quantity outside the square root after moving terms is $U+V$, and the squared linear term is $(V-U)^2$. The remaining condition is exactly
$$
 UV\ge de'(1-x-y).
$$
Each of $U,V,1-x-y$ is affine separately in $x,w$. Index the four corners by $i\in\{0,1\}^2$ and put $g_i=1-x_i-y_i$. For a bidegree $(2,2)$ index $r\in\{0,1,2\}^2$, the Bernstein coefficient of the difference, up to the positive factor $\binom{2}{r_1}\binom{2}{r_2}$, is
$$
 \sum_{i+j=r}(U_i V_j-de'g_i).
$$
Indeed, multiply the degree-one Bernstein basis functions on each axis and represent $1-x-y$ as its product with the constant one. This uses corner convolution and only integer comparisons after clearing denominators. The price check independently uses
$$
 H=\frac{X_0+Y-2X_0Y}{1-2X_0-2Y+3X_0Y}
$$
and the single-fraction forms of the three differences in (D).

The following code is the added verifier. Its UTF-8 source with final LF has 2,227 bytes, 71 LF characters and SHA-256
```text
bc897f5713a3a742018633656090b28dc9890294a37780cc985186c8db8dbf1e
```

```python
from math import gcd
from collections import Counter
@cache(4096)
def ind_price(M,N,choice):
    i,j=choice
    u=Q(i,100)
    v=u*(1-N)
    den=1-2*u-2*v+3*u*v
    assert den>0 and 0<=v<=u<1
    h=(u+v-2*u*v)/den
    assert h>=0
    return (v,h,v+M*h+Q(j,200),u*(1-2*N))

@cache(4096)
def ind_admissibility(him,lon,hin,choice):
    m,n,N=map(lambda t:Q(t,1024000),(him,lon,hin))
    assert 0<m<=Q(1,2) and 0<=n<=N<=Q(1,2)
    Y,H,_,_=ind_price(m,n,choice)
    y,h,_,_=ind_price(m,N,choice)
    assert 0<=h<=H and 0<=y<=Y<Q(6,7)*(1-m)
    q=Q(6,7)
    delta=Q(choice[1],200)
    lower1=(h*m+y+delta)/(q*m*((q+h)*m+y+delta))
    lower2=delta/((q+H)*m*((q+H)*m+delta))
    upper=(H*(1-m)+Y)/((q*(1-m)-Y)*(q+H)*(1-m))
    assert lower1+lower2>=upper
    return True

@cache(12288)
def ind_coeff(g,mt,nt,v,I,J):
    m=Q(mt,1024000)
    n=Q(nt,1024000)
    a=Q(v,100)
    assert Q(1,2)<=a<=2
    z1,z2=(2-a)/3,(2-1/a)/3
    Y,_,p,l=ind_price(m,n,I)
    Z,_,q,k=ind_price(n,m,J)
    kap=min(z1*(1-m),z2*(1-n))
    assert 0<=kap<=Q(1,3)
    a0=kap+Y+Z-Q(g,1000)
    a1=z1*m-kap
    a2=z2*n-kap
    vals=(a0-p-l, a1+p, a2+l, a0-k-q, a1+k, a2+q, p-k, q-l)
    D=1
    for b in vals:D=D*b.denominator//gcd(D,b.denominator)
    return tuple(b.numerator*(D//b.denominator) for b in vals)

combos=tuple(tuple((i,j) for i in range(4) for j in range(4) if (i//2+j//2,i%2+j%2)==(r,s)) for r,s in product(range(3),repeat=2))
def verify_leaf(g,mi,xi,ki,l,a,x,w,h,v,I,J):
    mR,nR,xR,wR=l+mi*h,a+1000*h,x+xi*h,w+2000*h
    assert ind_admissibility(mR,a,nR,I) and ind_admissibility(nR,l,mR,J)
    unit=1024000**2
    coords=[(i*1024000,(ki*512-i)*j) for i in (x,xR) for j in (w,wR)]
    gaps=[unit-P-R for P,R in coords]
    assert min(gaps)>=0
    for M,N in product((l,mR),(a,nR)):
        c1,b1,a1,c2,b2,a2,d,e=ind_coeff(g,M,N,v,I,J)
        U=[c1*unit+b1*P+a1*R for P,R in coords]
        V=[c2*unit+b2*P+a2*R for P,R in coords]
        assert min(U+V)>=0
        cnt['coeff_corners']+=1
        cnt[(d<0,e<0)]+=1
        if d*e>0:
            D=d*e*unit
            for H in combos:
                assert sum(U[i]*V[j]-D*gaps[i] for i,j in H)>=0
            cnt['product']+=1
        else:cnt['sign']+=1
    cnt['leaves']+=1

cnt=Counter()
```

For exact reconstruction, let `base` and `extra` be the two fenced Python source strings in Appendices A and B, each including its final LF. The following three substitutions reproduce the instrumented program. The added calls preserve the original acceptance order and digest.

```python
program = base.replace("def run(", extra + "\ndef run(")
program = program.replace(
    "            accepted[k]+=1",
    "            verify_leaf(g,mi,xi,ki,l,a,x,w,h,v,I,J)\n            accepted[k]+=1")
program = program.replace(
    "    pair.cache_clear()",
    "    print(dict(cnt),pair.cache_info(),flush=True)\n    cnt.clear()\n    pair.cache_clear()")
```

The resulting program has 5,860 UTF-8 bytes, 213 LF characters and SHA-256
```text
810c2c473511109cb4f0fc5ead46ae1ea948a50a33f43400e5b0cfc47b2255a6
```

| Region | Eigenvalue corners | $de'>0$ | $de'\le0$ |
|---|---:|---:|---:|
| Full | 29,180 | 21,711 | 7,469 |
| Small eigenvalue | 94,684 | 55,025 | 39,659 |
| Small $z$ | 3,132 | 0 | 3,132 |
| One-sided constraint | 8,236 | 5,135 | 3,101 |
| Total | 135,232 | 81,871 | 53,361 |

All checks passed, including $9\cdot81871=736839$ product coefficients. These are finite arithmetic checks. The arguments in Sections 6–8 establish why they suffice for complex unitary matrices and for all the points inside the accepted boxes.

## Appendix C. Short rational check of Sections 4 and 10

Supply `table` as the exact text block of Section 10.2, including its final LF. The program checks its digest. It then uses the monomial transform for the $8\times4$ square subdivision and for the twenty rectangles. The two polynomial variables `P,T` stand for the two axes in Section 4. The rectangle part uses `P` alone for $b$. Its output gives the index of each quantity from zero through eight in the order of Section 10.3, its minimum and a row attaining it. Run with assertions enabled.

```python
from fractions import Fraction as Q
from math import comb
from itertools import product
class Poly(dict):
    def __init__(self,c):
        if isinstance(c,dict):super().__init__({k:v for k,v in c.items() if v!=0})
        else: super().__init__({(0,0):Q(c)} if c else {})
    def __add__(self,o):
        o=Poly(o)
        return Poly({k:self.get(k,0)+o.get(k,0) for k in self.keys()|o.keys()})
    __radd__=__add__
    def __neg__(self):return Poly({k:-v for k,v in self.items()})
    def __sub__(self,o):return self+-Poly(o)
    def __rsub__(self,o):return -self+o
    def __mul__(self,o):
        o=Poly(o)
        d={}
        for (i,j),b in self.items():
            for (u,v),a in o.items():
                k=(i+u,j+v);d[k]=d.get(k,0)+a*b
        return Poly(d)
    __rmul__=__mul__
    def __pow__(self,k):
        q=Poly(1)
        for i in range(k):q=q*self
        return q
    def __truediv__(self,q):
        return self*Q(1,q)
P=Poly({(1,0):Q(1)})
T=Poly({(0,1):Q(1)})
from functools import lru_cache
@lru_cache(2048)
def weights(d,i,lo,hi):
    R=[0]*(d+1)
    for j in range(i+1):
        c=comb(i,j)*lo**(i-j)*hi**j
        for k in range(d-i+1):R[j+k]+=c*comb(d-i,k)
    return [Q(v,comb(d,k)) for k,v in enumerate(R)]
def bern(A,d,e,x,X,y=0,Y=0):
    A=Poly(A)
    mat=[[0]*(e+1) for _ in range(d+1)]
    for (i,j),v in A.items():
        assert i<=d and j<=e
        for u,c in enumerate(weights(d,i,x,X)):
            for l,h in enumerate(weights(e,j,y,Y)):
                mat[u][l]+=v*c*h
    return sum(mat,[])

from hashlib import sha256
assert sha256(table.encode("ascii")).hexdigest() == "2dc42bb13dc098402d8db33c4072ff03fb7e388e96a051ad2b6519cbe63424e2"
a=Q(23,100)-Q(11,10)*T
B=1-2*(P+a)+4*P*a
R=P*(1-P)*a*(1-a)
C=(1-P)*(1-T)
A=Q(39,25)-B**3-48*B*R-C**3
D=A**2-R*(12*B**2+64*R)**2
q=Q(22,125)
def blocks(nx,ny):
    for df,de in [(B,1),(A,3),(D,6)]:
        L=[]
        for i,j in product(range(nx),range(ny)):
            L.extend(bern(df,de,de,i*q/nx,(i+1)*q/nx,j*q/ny,(j+1)*q/ny))
        assert min(L)>0
        print('square',de,len(L),min(L))
blocks(8,4)

def allcheck(raw):
    rows=[list(map(int,l.split())) for l in raw.strip().splitlines()]
    aa,bb=[sorted({v for row in rows for v in row[h:h+2]}) for h in (0,2)]
    assert aa[0]==bb[0]==0 and aa[-1]==1000 and bb[-1]==945
    miss=[]
    for a,A in zip(aa,aa[1:]):
        for b,B in zip(bb,bb[1:]):
            nr=sum(i<=a<A<=j and k<=b<B<=l for i,j,k,l,*_ in rows)
            assert nr<=1
            if not nr: miss.append((a,A,b,B))
    assert len(rows)==20 and not miss and (len(aa)-1)*(len(bb)-1)==72
    g=Q(3,8)
    M=Q(8508,1000)
    mm=[[] for _ in range(9)]
    for nr,row in enumerate(rows,1):
        a,A,b,B,r,u,d1,d2,xi=(Q(p,1000) for p in row)
        assert (A<=Q(1,2) or a>=Q(1,2)) and (B<=Q(1,2) or b>=Q(1,2))
        assert d1>=d2>0 and min(r,u,xi)>0
        L=1+r
        J=1+1/r
        lamb=g/J
        c=Poly(0) if B<=Q(1,2) else 2*P-1
        k=(1-lamb)*c
        alpha=(2*u-k)**2/(8*u)
        beta=1+1/(2*u)
        def add(h,f):
            vals=bern(f,6,0,b,B)
            mm[h].extend((v,nr) for v in vals)
            assert min(vals)>0
        add(0,2*u-k);add(1,4*alpha*(beta-lamb)-beta**2*c**2)
        for t in (a,A):
            for i,d in enumerate((d1,d2)):
                chi=t if i==0 else min(t,1-t)
                K=1+1/d
                s=(d1-d2)*(1-P**2)*(1+1/xi) if i else 0
                q=(d1-d2)*P**2*(1+xi) if not i else 0
                D=(1+d2)*(1-P**2)+s+L+J*(P**2+alpha+beta)
                aa=M-D+(L-g)*t**2-(K-g)*chi**2
                bb=M-D+J*beta-K
                cc=M-D+J*(P**2+alpha)-(1+d2)*P**2-q
                dd=K*chi
                ff=J*beta*c/2
                values=[aa,bb,cc,aa*bb-dd**2,aa*cc,bb*cc-ff**2,aa*(bb*cc-ff**2)-dd**2*cc]
                for h,f in enumerate(values,2):add(h,f)
    assert sum(len(z) for z in mm)==4200
    for i,s in enumerate(mm):
        v,j=min(s)
        print('rectangle',i,v,j)
allcheck(table)
```

## Appendix D. Gaussian integer verification of the witness

This independent short program checks the original score lower bound, the relaxed comparison and the projection identities of Section 3. Coordinates printed for the two orthogonality failures use zero-based indices. The integer square-root assertions bracket each term individually. Run with assertions enabled.

```python
from fractions import Fraction as Q
from math import isqrt
from itertools import product
a=[(114272701,45674448),(-491925675,299154456),(-124291005,-556053511),(439411632,212254034),(300987074,0)]
b=[(-638278883,-49524517),(87119364,-121034445),(120803166,242736753),(292312549,-72665467),(635347808,0)]
c=[(496126728,0),(498114770,0),(498114770,0),(496126728,0),(107144247,0)]
def rev(l):return l[3::-1]+l[4:]
X=[a,b,rev(b),rev(a),c]
N=1000000005
H=10**6
p=[196977,244426,244426,196977,117194]
assert sum(p)==H
def mul(x,y):
    a,b=x;c,d=y
    return (a*c-b*d,a*d+b*c)
def add(x,y):return x[0]+y[0],x[1]+y[1]
def bar(x):return x[0],-x[1]
def ab(x):return x[0]**2+x[1]**2
def prod(V,W):
    t=(0,0)
    for x,y in zip(V,W):t=add(t,mul(x,bar(y)))
    return t
def rows(X):
    return [sum(abs(a)+abs(b) for a,b in [prod(V,W) for W in X]) for V in X]
print('row-bounds',rows(X),N*N-max(rows(X)))
print('column-bounds',rows(list(zip(*X))),N*N-max(rows(list(zip(*X)))))
assert max(rows(X))<N*N
A=[[(682834,0),(52722,28746)],[(52722,-28746),(317166,0)]]
B=[row[::-1] for row in A[::-1]]
def q(M,ii,j):
    w=[X[k][j] for k in ii]
    det=M[0][0][0]*M[1][1][0]-ab(M[0][1])
    assert det>0 and M[0][0][0]+M[1][1][0]==H and M[1][0]==bar(M[0][1])
    def form(x,y):
        s=(0,0)
        for u,v in product(range(2),repeat=2):
            s=add(s,mul(mul(bar(x[u]),M[u][v]),y[v]))
        return s
    t=form(w,w)
    assert t[1]==0
    u=Q(t[0],H*N*N)
    if j in ii:
        k=ii.index(j)
        R=[(int(i==k),0) for i in [0,1]]
        u-=Q(ab(form(R,w)),form(R,R)[0]*H*N*N)
        assert u==Q(det*ab(w[1-k]),M[k][k][0]*H*N*N)
    return u
print('det',Q(682834*317166-52722**2-28746**2,H*H))
v=[[q(M,ii,j) for j in range(5)] for M,ii in [(A,[0,1]),(B,[2,3])]]+[[Q(ab(x),N*N) for x in c[:4]]+[Q(0)]]
def fl(x,L):
    k=isqrt(x.numerator*L*L//x.denominator)
    assert k*k*x.denominator<=x.numerator*L*L<(k+1)**2*x.denominator
    return k
def score(v,p,L):
    z=[[fl(a*b,L) for a,b in zip(w,p)] for w in v]
    print('floors',z,'sum',list(map(sum,z)))
    return sum(sum(z0)**6 for z0 in z)
r=score(v,[Q(k,H) for k in p],10**9)
print('exact numerator',r,'difference',r-25100017*10**47)
assert r>25100017*10**47
P=[[0,5,4,5,0],[7,0,0,0,7],[4,5,0,5,0],[0,0,7,0,7],[3,4,3,4,0]]
assert all(sum(b)==14 for b in P+list(zip(*P)))
vv=[[Q(4*i+j,70) for i,j in zip(P[k],P[k+1])] for k in (0,2)]+[[Q(i,14) for i in P[4]]]
p2=[Q(k,200) for k in (36,59,36,59,10)]
print('relaxed vectors',vv)
s=score(vv,p2,10**6)
print('relaxed numerator',s,'difference',s-27150325*10**29)
assert s>27150325*10**29
print('R0',sum(vv[2][j]/vv[0][j] for j in (0,1)))
print('P-conjugacy failures', [i for i,(x,y) in enumerate(zip(P[1],P[3])) if x*y], [i for i,u in enumerate(P) if u[0]*u[4]])

def scale(b,w):
    return (b*w[0],b*w[1])
def mdot(M,p):
    return [add(mul(r[0],p[0]),mul(r[1],p[1])) for r in M]
nc=0
for k,inblock,base in [(0,[0,1],A),(1,[2,3],B)]:
    # H0 is 10**6 times the transposed Gram matrix.
    H0=list(zip(*base))
    for j in range(5):
        w=[X[h][j] for h in inblock]
        x=[bar(i) for i in w]
        d=1; t=x.copy()
        if j in inblock:
            h=inblock.index(j)
            d=H0[h][h][0]
            t=[scale(d,s) for s in x]
            t[h]=add(t[h],scale(-1,mdot(H0,x)[h]))
        u=mdot(H0,t)
        if j in inblock:assert u[inblock.index(j)]==(0,0)
        norm=prod(u,t)
        pairing=prod(u,x)
        assert norm[1]==0 and norm[0]>0
        assert norm==scale(d,pairing)
        assert Q(norm[0],H*d*d*N*N)==v[k][j]
        for i in range(2):assert ab(u[i])<=H0[i][i][0]*norm[0]
        nc+=1
print('joint Gram residual norm, pairing, diagonal and Cauchy checks',nc)
assert nc==10
```

## References and verification scope

**[T]** *The exact critical row weight for the three-point right $G_p$ constant at $p=3/2$*. Independently checked English working draft, 24 December 2026, Sections 1.3–1.4. The model, duality and Gram criterion are used here. The three-point critical value is not needed. SHA-256 of the reference version
```text
4c01f4e9752ae54c14f3e3d3725d40a321a4d52a2cabfb551b91de7c3cebe786
```

**[F]** *Adding points of weight zero to the right $G_{3/2}$ problem and the five-point asymptotics*. Independently checked English working draft, 24 December 2026, Sections 2 and 10.2. The common test formula and the equal-weight singleton comparison are used here. SHA-256 of the reference version
```text
b2d475264b3c7965ce23d9a9867f0cad908c6cd494f27d76626cd50c089eea9a
```

The earlier working copy of [F] was also compared for the finite-model conventions. Its SHA-256 is
```text
13fb7c35f824fcdcd56bcfcdea83489d960bd338167b8d03d81a8e603dc62c68
```

**Status at 24 December 2026.** The independent written mathematical audit of the full English text, including (A)–(K) and the extension to general contractions, returned **PASS**. In addition to the four-region checks in Appendix A.2, rational interpolation confirmed all 2,208 coefficients in Section 4.1 and all 4,200 coefficients in Section 10.3. The latter check covered rows 1–15 and the five independently constructed replacement rows 16–20. **HOLD.** The unavailable final five rows of the earlier table remain unverified. The full-domain $64/25$ upper bound for type $2+2+1$, the exact two-pair value and the maximum over all 52 partitions of five points remain open. The manuscript is unrefereed and unverified in Lean. External sources, novelty and priority have not been checked.
