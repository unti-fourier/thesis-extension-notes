# Three exceptional rows can be necessary for three recurrent weights

**Work in progress (WIP).** The mathematical argument and the full English text have passed an independent written check. Unrefereed. Priority unassessed. The results of this note have not been verified in Lean.

Take the weights $10,11,15$ once each and then repeat $9,12,13$ forever. Removing any one of the first three rows strictly increases the maximum common mass. Even the most restrictive pair of exceptions allows an extra $46/117315$ of mass.

There are two steps to the result. A planar Helly argument bounds the number of necessary exceptions by three. Exact slot configurations and positive dual certificates show that this bound is sharp for the two-sided raw $I$-norm.

## 1. The model and the value

Let the point weights $w_i$ of the countably infinite discrete pair groupoid have finite range $D\cup E$. Each of the three values in $D$ occurs infinitely often. Each value in the disjoint finite set $E$ occurs a positive finite number of times. All weights are positive.

For a finitely supported complex kernel $f$, set $T_{ij}=w_j f(i,j)$. Convolution becomes matrix multiplication. Denote by $A_w$ the completion for the two-sided raw $I$-norm

$$
\|T\|_I=\max\left\{\sup_i\sum_j |T_{ij}|,\quad
\sup_j\frac1{w_j}\sum_i w_i |T_{ij}|\right\}.
$$

The tail cluster set is exactly $D$, since a tail omits all the finitely many exceptional occurrences. Every exceptional weight still supplies an outer row. Identical copies of a constraint have no further effect.

For $c>0$ let $K_c$ be the closed convex downward hull in $\mathbb R_+^D$ of all finite slot vectors

$$
\sum_i \frac{\ell_i^2}{c j_i}e_{j_i},\qquad
j_i\in D,\quad 0\le\ell_i\le j_i,\quad \sum_i\ell_i\le c.
$$

Here $e_j$ is the coordinate vector at $j$. Labels may repeat. The empty list gives zero. Downward closure allows coordinatewise decreases within the nonnegative orthant. With finite $D$ these are precisely the mass coordinates of the weakly closed measure hulls. Each hull is compact since $\ell_i^2/j_i\le\ell_i$ bounds total mass by one.

For $S\subseteq E$ put

$$
K(S)=\bigcap_{c\in D\cup S}K_c,\qquad
M(S)=\max_{x\in K(S)}\sum_{j\in D}x_j .
$$

The [common-measure formula](06-discrete-pair-groupoid-common-measure-constant.md) gives $\mathrm{AM}(A_w)=1/M(E)$, where $\mathrm{AM}$ is the infimum of uniform bounds for approximate diagonals in the projective tensor product. Each subproblem keeps all three recurrent rows and the same three labels. The results below concern optimal common measures and make no uniqueness assertion for approximate diagonals.

## 2. Why three rows suffice for the value

**Proposition.** For every finite $E$ in this model,

$$
M(E)=\min_{\substack{S\subseteq E\\ \lvert S\rvert\le3}}M(S).
\tag{1}
$$

**Proof.** Write $z$ for the right side. Certainly $M(E)\le z$. Let $\Delta_z=\{x\in\mathbb R_+^D\mid\sum_j x_j=z\}$. Consider the following convex sets in its ambient affine plane.

$$
\Delta_z\cap K(\varnothing),\qquad \Delta_z\cap K_c \quad (c\in E).
$$

Every subfamily of at most three of these planar convex sets intersects. Indeed a maximizer for the corresponding exceptional rows also satisfies all recurrent rows and has mass at least $z$. Scaling towards zero gives mass exactly $z$.

For completeness, if the intersection were empty, a minimal empty subfamily would have at least four members. For each of four distinct members choose a point satisfying all the other members of this minimal subfamily. The four planar points are affinely dependent. Splitting a nonzero affine dependence into positive and negative parts and normalizing gives the same point as convex combinations of two disjoint groups of the chosen points. For each member at least one combination uses only points in it. The common point belongs to every member, a contradiction. Thus $M(E)\ge z$.

This is the planar counterpart of the interval argument for [two recurrent weights](06-discrete-pair-two-essential-exceptional-rows.md). Equation (1) preserves the optimum value. It does not assert equality of the underlying feasible sets or of their entire optimal faces.

## 3. A row test with actual slot realizations

Write $D=\{m,b,d\}$ with $0<m<b<d$. We need only capacities satisfying

$$
m\le c<2m,\qquad cm\le b^2.
\tag{2}
$$

Set $H_c=m^2+(c-m)^2$ and

$$
B_{cj}=
\begin{cases}
j/c,& c\le j,\\
\displaystyle\frac cj\left(1-\frac{(c-j)^2}{H_c}\right),& j<c.
\end{cases}
$$

**Row lemma.** For $x\in K_m$ and $c$ as in (2),

$$
x\in K_c\quad\Longleftrightarrow\quad B_c\cdot x\le1 .
\tag{3}
$$

**Necessity.** All prices are positive. In a slot of label $j$ the price per squared length is $B_{cj}/(cj)\le1/H_c$. For $c\le j$ this follows from $H_c\le c^2$. For $j<c$ use $H_c\le j^2+(c-j)^2$, since $j\ge m>c/2$. Equality holds at the lightest label $m$.

Fill spare capacity with additional slots at $m$. This can only increase the price. With the resulting labels fixed, the price is convex in the lengths and has a maximum at a vertex of the box cut by the total length equality. At most one slot is strictly fractional, since two such slots allow a small transfer either way. There is at most one full slot because $c<2m$. With no full slot, the single positive length $c$ has a label $j\ge c$ and price one. With a full slot of label $j\le c$, the remainder $c-j<m$ contributes at most $(c-j)^2/H_c$. The full slot contributes $1-(c-j)^2/H_c$. The bound extends to the hull by linearity, continuity and positivity.

**Realization.** A list of length $\min(c,j)$ at $j$ followed by length $(c-j)_+$ at $m$ gives the vector

$$
V_{cj}=\frac{\min(c,j)}{\max(c,j)}e_j+
\frac{(c-j)_+^2}{cm}e_m.
$$

Every $V_{cj}$ has price one. In particular $V_{cm}=H_c e_m/(cm)$. At $c=m$ these three vectors and zero generate the simplex $\sum_j j x_j\le m$ in the nonnegative orthant, which by necessity equals $K_m$.

For $j=b,d$ take $\theta_j=x_j\max(c,j)/\min(c,j)$. The multiplier is at most $j/m$ by (2), using $cm\le b^2\le j^2$ when $c\ge j$. Hence $\theta_b+\theta_d\le1-x_m$. Set $\theta_m=1-\theta_b-\theta_d$. The convex combination $\sum_j\theta_j V_{cj}$ has the prescribed coordinates at $b,d$ and price one. Its coordinate at $m$ is at least $x_m$ whenever $B_c\cdot x\le1$. Downward closure proves (3).

The restriction to $K_m$ is important. We use (3) only where the lightest recurrent row is present.

## 4. A sharp example with six integer weights

Take $D=\{9,12,13\}$ and $E=\{10,11,15\}$. The order and positive finite multiplicities of the exceptions are arbitrary. All six capacities satisfy (2) since $15<18$ and $15\cdot9<12^2$. In coordinate order $(9,12,13)$ write the row inequalities as $n_c\cdot x\le h_c$, with $B_c=n_c/h_c$.

| $c$ | $n_c$ | $h_c$ |
|---:|---:|---:|
| 9 | $(9,12,13)$ | 9 |
| 10 | $(450,492,533)$ | 410 |
| 11 | $(1089,1020,1105)$ | 935 |
| 12 | $(72,60,65)$ | 60 |
| 13 | $(117,104,97)$ | 97 |
| 15 | $(585,585,565)$ | 507 |

### Feasible masses

Each proposed vector is $x=v/k$. The last column records all strictly positive residuals $kh_c-n_c\cdot v$ as pairs $(c,\text{residual})$. Every other included row has residual zero.

| Exceptional set $S$ | $v$ | $k$ | Positive residuals |
|---|---:|---:|---|
| $\{10,11,15\}$ | $(958375,376428,197028)$ | 1759725 | $(9,133650), (12,1188000), (13,303222)$ |
| $\{10,11\}$ | $(1927,1215,180)$ | 3807 | $(11,22842), (12,5076)$ |
| $\{10,15\}$ | $(199219,66042,43992)$ | 355095 | $(9,38484), (12,139932)$ |
| $\{11,15\}$ | $(23375,9924,5499)$ | 44550 | $(12,37125), (13,20976)$ |

All four vectors lie in $K_9$. The mixtures in Section 3 therefore realize each vector in every required row. For example, at capacity $15$ the three configurations are

$$
(13/15,0,0),\qquad (1/15,4/5,0),\qquad (4/135,0,13/15).
$$

For the full problem their coefficients in order are $14158/23463$, $31369/117315$ and $1684/13035$. Their sum is one and their mixture is the first vector $v/k$.

### Matching upper bounds

In the next table $I$ lists three tight rows and $a$ lists positive integer multipliers in that order. Direct multiplication gives

$$
\sum_{c\in I}a_c n_c=L(1,1,1),\qquad \sum_{c\in I}a_c h_c=T.
$$

| $S$ | $I$ | $a$ | $L$ | $T$ | Determinant of the rows $n_c$ in order $I$ |
|---|---|---:|---:|---:|---:|
| $\{10,11,15\}$ | $(10,11,15)$ | $(460,280,2133)$ | 1759725 | 1531831 | 5279175 |
| $\{10,11\}$ | $(9,10,13)$ | $(239,8,81)$ | 15228 | 13288 | 15228 |
| $\{10,15\}$ | $(10,13,15)$ | $(260,840,239)$ | 355095 | 309253 | 355095 |
| $\{11,15\}$ | $(9,11,15)$ | $(115,5,27)$ | 22275 | 19399 | 267300 |

These combinations give $\sum_j x_j\le T/L$, with equality at the corresponding feasible vector. Equality forces all three rows in $I$ to be tight by positivity of the multipliers. The nonzero determinants give uniqueness in each case.

### Strict gaps

| $S$ | $M(S)$ | $M(S)-M(E)$ |
|---|---:|---:|
| $\{10,11,15\}$ | $1531831/1759725$ | $0$ |
| $\{10,11\}$ | $3322/3807$ | $2153/1021075$ |
| $\{10,15\}$ | $309253/355095$ | $5660144/13885989975$ |
| $\{11,15\}$ | $19399/22275$ | $46/117315$ |

Thus

$$
\boxed{\displaystyle
\min_{\substack{S\subset E\\ \lvert S\rvert\le2}} M(S)-M(E)
=\frac{46}{117315}>0.}
$$

Removing further constraints cannot decrease the maximum, so subsystems with fewer than two exceptional rows cannot give a smaller gap. In the full problem all three recurrent inequalities are slack and all three exceptional rows carry positive dual multipliers. The strict mass comparisons show that none of those exceptions can be discarded while preserving the value.

The sharp amenability constant and the unique optimal common probability for the full sequence are

$$
\mathrm{AM}(A_w)=\frac{1759725}{1531831},\qquad
\rho=\frac{(958375,376428,197028)}{1531831}.
$$

All probability mass lies on the recurrent weights. The exceptional weights enter only through the constraints.

## 5. Stability and checks

The example persists under sufficiently small independent perturbations of the six distinct weight values, keeping their multiplicities of the same type. The ordering and the strict bounds $15<18$, $15\cdot9<12^2$ leave room for (2) to hold at every row. The normalized prices $B_c$ vary continuously. In each system, solve the same three tight equations and their transposed system for the objective $(1,1,1)$. Row normalization rescales the dual multipliers by positive factors. Nonsingularity, positive coordinates, positive dual multipliers and strict slack in every other included row persist. Equation (3) still gives feasibility, and the three positive mass gaps persist by continuity.

As a separate rational arithmetic check, I enumerated the slot vertices with at most one full slot and at most one partial slot, including the single-slot cases. I formed the downward convex hulls using coordinate projections, then intersected their supporting half-spaces in the nonnegative orthant. This gave 14 vertices for the full system and 12 for each pair. Maximizing over these vertices gave the four unique vectors above. The tables and the row lemma suffice to verify the result without this enumeration.
