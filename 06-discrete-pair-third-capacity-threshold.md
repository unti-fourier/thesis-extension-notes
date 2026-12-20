# When a third recurrent weight changes the optimal common measure

**Work in progress (WIP).** The mathematical argument and the full English text have passed an independent written check. It has not been verified in Lean or peer reviewed. Priority is unassessed.

Suppose a weighted discrete pair groupoid has two recurrent weights $a<b$ with $4/3\le b/a\le5/3$. Add a third recurrent weight $b<d<2b$. The old maximizing measure remains optimal for every allowed ratio $b/a$ once $d/b\ge27/20$. This uniform threshold is sharp. Below the threshold for a given pair, the unique maximizer assigns positive mass to all three weights.

## 1. The problem and the answer

Let the point weights $w_i$ on $\mathbb N$ take exactly the values $a,b,d$, each infinitely often. All three weights are positive reals. In matrix coordinates $T_{ij}=w_j f(i,j)$, convolution of finitely supported kernels becomes matrix multiplication. We use the completion $A_w$ in the two-sided raw $I$-norm

$$
\|T\|_I=\max\left\{\sup_i\sum_j|T_{ij}|,
\quad\sup_j\frac{1}{w_j}\sum_i w_i|T_{ij}|\right\}.
$$

Measure lengths, labels and capacities in units of $a$. Write

$$
q=b/a=1+t,\qquad \tfrac13\le t\le\tfrac23,\qquad
r=d/a,\qquad q<r<2q,\qquad D=\{1,q,r\}.
$$

For any real capacity $s>0$, a finite list of slots gives the vector

$$
\sum_j\frac{\ell_j^2}{s c_j}e_{c_j},
\qquad c_j\in D,\quad 0\le\ell_j\le c_j,\quad \sum_j\ell_j\le s.
$$

Here $e_c$ is unit mass at label $c$. Labels may repeat, and the empty list gives zero. Scaling all lengths, labels and capacities by the same factor leaves the masses unchanged. Let $K_s$ be the smallest closed convex set of nonnegative vectors containing the mass vectors of all such lists and closed under coordinatewise decrease within the nonnegative orthant. We use the order $1,q,r$ for coordinates $(X,Y,Z)$. Each $K_s$ is compact since $\ell_j^2/c_j\le\ell_j$ bounds total mass by one.

Put

$$
K=K_1\cap K_q\cap K_r,\qquad
M=\max_{(X,Y,Z)\in K}(X+Y+Z).
$$

The [common-measure formula](06-discrete-pair-groupoid-common-measure-constant.md) gives $\mathrm{AM}(A_w)=1/M$, where $\mathrm{AM}$ is the infimum of uniform bounds for approximate diagonals in the projective tensor product. This identification is the only operator-algebra result used here. The finite optimization is proved below. Uniqueness refers to the maximizing mass vector and hence to its normalization as a probability. We make no uniqueness claim for approximate diagonals.

For the two original weights alone, the normalized values are $1,q$ with $1<q<2$, each occurring infinitely often. [Equation (1) of the two-cluster note](06-discrete-pair-groupoid-two-weight-clusters.md) gives the sharp constant $\min_{0\le\theta\le1}C(\theta)$ with $C(\theta)=\max\{1-\theta+q\theta,(1-\theta)/\lambda+\theta\}$, since $c(1)=1$ and $c(q)=1/\lambda$. The two lines meet at the minimum, where $(1-\theta,\theta)/C(\theta)=(x,y)$. Extending these masses by zero at $r$, we write

$$
A=1+t^2,\qquad \lambda=A/q,\qquad
x=A/2,\qquad y=(1-t)/2,\qquad
\nu=(x,y,0),\qquad M_0=x+y=1-\frac{t(1-t)}2.
$$

The [retained row price note](06-discrete-pair-mass-ratio-and-retained-row-prices.md) treats additional weights at least $2b$. Here we study a single new label and its own capacity strictly between $b$ and $2b$.

**Theorem.** The old measure satisfies the following exact criterion.

$$
\boxed{\nu\in K\quad\Longleftrightarrow\quad r\ge\frac{2}{A}
\quad\Longleftrightarrow\quad
\frac{d}{b}\ge\frac{2}{(1+t)(1+t^2)}.\quad}
$$

In this range $\nu$ is the unique maximizer and $M=M_0$. In the remaining range $q<r<2/A$, put

$$
u=r-q,\qquad F=1+(r-1)^2,\qquad
L=\frac Fr+\frac{A-(1-t)u}{q},\qquad
z=\frac{2/r-A}{L}.
$$

Then the unique maximizer and its mass are

$$
\boxed{\quad
\mu_*=\left(x,\ y-\frac rq z,\ z\right),\qquad
M=M_0-\frac uq z<M_0.\quad}
$$

All three coordinates are strictly positive. In particular the sharp amenability constant increases strictly in this range.

The threshold for $d/b$ decreases with $t$, reaching $27/20$ at $t=1/3$. When $t+t^2+t^3\ge1$ we have $q\ge2/A$, so every $r>q$ in the stated range preserves the old optimum.

## 2. What the two original rows force

For $v\ge0$ set

$$
\phi(v)=\lfloor v\rfloor+(v-\lfloor v\rfloor)^2.
$$

For entries in $[0,1]$ of sum $v$, the maximum sum of squares is $\phi(v)$ when enough entries are allowed. Transfer length from the smaller of two fractional entries to the larger until one becomes zero or one. Each step increases the sum of squares and reduces the number of fractional entries. Full entries and at most one remainder attain the bound.

For nonnegative vectors the individual conditions for membership in $K_1$ and $K_q$ are

$$
U=X+qY+rZ\le1,\qquad
V=X/\lambda+Y+(r/q)Z\le1,
$$

respectively. For $U$, the contribution of a list at capacity one is $\sum_j\ell_j^2\le1$. Its three axis vertices $e_1,e_q/q,e_r/r$ are single slots of length one.

For $V$, let $v$ be the total length at label $1$ in a list at capacity $q$. The other two labels have the same coefficient $1/q^2$ per squared length. Thus

$$
V\le\frac{\phi(v)}{A}+(1-v/q)^2,\qquad 0\le v\le q.
$$

The bound is convex on each of $[0,1]$ and $[1,q]$. It equals one at $0,q$ and is $1/A+t^2/q^2<1$ at $1$. The axis vertices $\lambda e_1,e_q,(q/r)e_r$ are attained by lengths $1,t$ at label $1$, a full $q$-slot, and a length $q$ at label $r$, respectively. Both inequalities pass to the hulls by continuity, linearity and nonnegative coefficients. The axis vertices and zero prove the converses.

Since $x+qy=x/\lambda+y=1$, we have the identity

$$
X+Y+Z=yU+xV-\frac{u}{q}Z,\qquad u=r-q>0.
\tag{1}
$$

Consequently the only way to attain $M_0$ is to have $U=V=1$ and $Z=0$. These equations give $\nu$. Compactness ensures a strict loss if $\nu$ fails the third row.

## 3. A mixed configuration and the exact boundary below capacity two

For the rest of the proof set $F=\phi(r)$ and $G=\phi(r-q)$. At capacity $r$ the following two configurations are available.

$$
P=(F/r,0,0),\qquad Q=(G/r,q/r,0).
$$

The first packs only label $1$. The second takes a full slot of label $q$ and packs the remaining length at label $1$. With $\theta=ry/q<1$, the combination $(1-\theta)P+\theta Q$ has second coordinate $y$. Its first coordinate is at least $x$ exactly when

$$
H=F-rx-\frac{ry}{q}(F-G)\ge0.
\tag{2}
$$

Thus $H\ge0$ suffices for $\nu\in K_r$ by downward closure.

Suppose now that $q<r<2$. Then $F=1+(r-1)^2$ and $G=u^2$. Define

$$
\alpha=\frac rF,\qquad
\beta=\frac{r(F-u^2)}{qF},\qquad
W=\alpha X+\beta Y+Z.
$$

**Row bound.** Every vector in $K_r$ satisfies $W\le1$.

To see this, fill unused capacity, if any, with one extra slot of label $r$. This can only increase $W$. For a fixed finite list of labels, $W$ is a convex quadratic in the lengths. On the box cut by the total length equality it has a maximum at a vertex. Two strictly fractional lengths would allow a small transfer in either direction, so at most one length is fractional at a vertex. At most one slot is full because $r<2$ and every label is at least one.

The coefficients of squared lengths at the three labels are

$$
\frac1F,\qquad \frac{F-u^2}{q^2F},\qquad \frac1{r^2}.
$$

The first is largest since $0<u<1$ implies $F-u^2=A+2tu\le q^2$ and $F\le r^2$. After a full slot of label $1$ or $q$, the remainder is less than one and can be assigned to label $1$ for an upper bound. A full slot of label $r$ exhausts the capacity. A strictly fractional slot alone cannot fill capacity $r$ because every available label is at most $r$. The resulting three test vectors are $P,Q,e_r$, each of price one. This proves the bound on lists and hence on the hull.

In particular $1-W(\nu)=H/F$. The construction in (2) and the row bound give necessity and sufficiency for this target. Substituting $F=A+2tu+u^2$ yields

$$
H=\frac{u}{q}(rA-2).
\tag{3}
$$

At the boundary the combination of $P$ and $Q$ gives $\nu$ exactly. This test concerns the target $\nu$ only. It does not require a description of the entire hull $K_r$ by $W$.

## 4. Why all larger capacities in the range work

Suppose $2\le r<2q$. First take $r\le3$ and write $w=r-2$. Then $F=2+w^2$. The form of $G$ changes when $r-q$ passes one.

**For $2\le r\le2+t$**, we have $G=(1-t+w)^2$. Expansion of (2) gives

$$
\begin{aligned}
qH
&=(2-t+t^2)w^2-\bigl(2t-(1-t)^3\bigr)w+2t^2(1-t)\\
&\ge \tfrac74 w^2-2tw+\tfrac23 t^2
=\tfrac74(w-4t/7)^2+\tfrac{2}{21}t^2>0.
\end{aligned}
$$

**For $2+t\le r\le3$**, we have $G=1+(w-t)^2$. Now

$$
qH=Aw^2-\bigl(q+t(1-t)^2\bigr)w+2t(1-t^2).
$$

The discriminant is negative. Indeed $t(1-t)\le1/4$ and $(1-t)/q\le1/2$, while $t(1-t)\ge2/9$ and $\lambda=A/q\ge3/4$. Hence

$$
\left(\frac{q+t(1-t)^2}{q}\right)^2
\le\frac{81}{64}<\frac43
\le8t(1-t)\lambda=\frac{8At(1-t^2)}{q^2}.
$$

Both ranges give feasibility by (2).

**For $3\le r<2q$**, we have $2\le r-1<2q-1\le2+t$. The construction in (2) uses only labels $1,q$. We can therefore apply the first range with capacity $r-1$ while keeping $D$ fixed. Thus $\nu$ is feasible at both $1$ and $r-1$. In detail, concatenating lists of capacities $s_1,s_2$ gives the vector

$$
\frac{s_1}{s_1+s_2}\mu_1+\frac{s_2}{s_1+s_2}\mu_2
\quad\text{at capacity }s_1+s_2.
$$

Fixing one list, the preimage of the target hull under this affine map in the other variable is closed, convex and downward closed. Extending first one variable and then the other proves the same inclusion for both hulls. Taking $\mu_1=\mu_2=\nu$ gives the result. The auxiliary capacity $r-1$ need not occur in the sequence.

Since $2/A<2$, this proves the feasibility criterion together with (3).

## 5. The optimizer when the old measure fails

Assume $q<r<2/A$. Since $r<2$, the price bound $W\le1$ applies. Write

$$
u_*=\frac2A-q=(1-t)-\frac{2t^2}{A},\qquad
L=\frac Fr+\frac{A-(1-t)u}{q}.
$$

A useful identity, obtained by comparing coefficients of $X,Y,Z$, is

$$
W=\alpha\left[uU+\lambda(1-u)V-\frac{uL}{q}Z\right].
\tag{4}
$$

Indeed $F-u^2=A+2tu$ gives the coefficient of $Y$, and $F-ru=A-(1-t)u$ gives the coefficient of $Z$.

### Strict bounds for the three prices

We have $0<u<u_*\le7(1-t)/10\le7/15$, since $2t^2/A\ge1/5$ and $1-t\le2/3$. For $v>0$,

$$
\frac{1+(v-1)^2}{v}=v+2/v-2\ge2\sqrt2-2.
$$

Apply this at $r$ and $q$ and use $(1-t)/q\le1/2$. It follows that

$$
L\ge4(\sqrt2-1)-u/2
>\max\{7/5,\ 2(1-u)/q\}.
\tag{5}
$$

For the first strict bound use $4(\sqrt2-1)-7/30>7/5$. For the second use $4(\sqrt2-1)>3/2$ and $2/q\le3/2$.

Eliminating $Z$ from (1) by (4) now gives

$$
X+Y+Z=p_1 U+p_q V+p_r W,
\qquad
p_1=y-\frac uL,\quad
p_q=x-\frac{\lambda(1-u)}L,\quad
p_r=\frac1{\alpha L}.
\tag{6}
$$

All three multipliers are strictly positive. In fact $yL>7(1-t)/10\ge u_*>u$, $x=\lambda q/2$ gives $xL>\lambda(1-u)$, and $\alpha L>0$. Equation (6) bounds the mass by $p_1+p_q+p_r$. Equality requires all three rows to be tight.

### Simultaneous realization and uniqueness

Solving $U=V=1$ gives $X=x$ and $Y+(r/q)Z=y$, since $q-\lambda=2t/q>0$. On that line, (4) gives

$$
W=W(\nu)-\frac{\alpha uL}{q}Z,\qquad
W(\nu)-1=\frac{u(2-rA)}{qF}.
$$

Thus $W=1$ determines exactly one candidate,

$$
Z=z=\frac{2/r-A}{L}>0,\qquad
Y=y-\frac rq z=y-\frac{\lambda(u_*-u)}L>0.
$$

The last inequality follows from $yL>u_*$ and $\lambda<1$. The candidate belongs to the first two hulls by Section 2. At capacity $r$ take the convex combination

$$
\left(1-z-\frac{rY}{q}\right)P+\frac{rY}{q}Q+z e_r.
$$

The first coefficient is positive because $z+(r/q)Y\le(r/q)y<1$, using $Y+(r/q)z=y$ and $1<r/q<2$. The combination has the required $Y,Z$ and price $W=1$, so its first coordinate is $x$. This proves actual feasibility. Strict positivity in (6) and the unique solution of the three equalities prove uniqueness. Equation (1) gives the stated value of $M$.

## 6. Two exact examples

**At the boundary, pure configurations do not suffice.** Take $(a,b,d)=(15,20,27)$. Then $q=4/3$, $r=9/5=2/A$ and $\nu=(5/9,1/3,0)$. At capacity $r$ the greatest pure masses at labels $1,q$ are $41/45$ and $449/540$, respectively, by the square packing formula. A convex mixture of single-label lists would require total weight at least

$$
\frac{5/9}{41/45}+\frac{1/3}{449/540}
=\frac{25}{41}+\frac{180}{449}
=\frac{18605}{18409}>1.
$$

A pure third-label list contributes nothing to the first two coordinates. The mixed list $Q$ resolves the obstruction. Explicitly,

$$
P=(41/45,0,0),\qquad Q=(49/405,20/27,0),\qquad
\frac{11}{20}P+\frac9{20}Q=\nu.
$$

**Below the boundary, all three labels are necessary.** With $(a,b,d)=(15,20,24)$ the maximizing measure and the multipliers in (6) are

$$
\mu_*=(5/9,7/31,25/279),\qquad
(p_1,p_q,p_r)=(5/31,5/31,17/31).
$$

Both sums equal $27/31<8/9$. The sharp amenability constant increases from $9/8$ to $31/27$.

## 7. A separate cutoff estimate

Choose a threshold $a\le B<b$ in the original units. Keeping the three labels while retaining only capacities at most $B$ gives $K_B^{\mathrm{ret}}=K_1$ in normalized units. Define

$$
M_B=\max_{\mu\in K_1}|\mu|,\qquad
\kappa=\max\{c\in[0,1]\mid cK_1\subseteq K\},
$$

where $|\mu|$ denotes total mass. This relaxation concerns rows only. We make no identification of $1/M_B$ with an amenability constant for a reduced groupoid.

**Proposition.** Throughout the range of the theorem,

$$
M_B=1,\qquad
\kappa=\min\{\lambda,\phi(r)/r\},\qquad
\boxed{\frac{M}{M_B}-\kappa\ge\frac1{45}.}
$$

The last bound is sharp.

**Proof.** The vector $e_1$ gives $M_B=1$. For any $s\ge1$, write $s=n+v$ with $n=\lfloor s\rfloor$. Take $n$ copies of a list at capacity one and a further copy with lengths multiplied by $v$. This gives $\phi(s)/s$ times the original vector at capacity $s$. The preimage of $K_s$ under the scaling is closed, convex and downward closed, so the inclusion holds on $K_1$. Applying it at $q$ and $r$ gives the lower bound on $\kappa$. Conversely the first coordinate at capacity $s$ never exceeds $\phi(s)/s$ by square packing, even in the presence of the other labels. Testing $e_1$ gives the matching upper bound.

When $\nu$ is feasible,

$$
M-\kappa\ge M_0-\lambda
=\frac{t(1-t)^2}{2(1+t)}.
$$

This expression decreases on $[1/3,2/3]$ because its derivative is $(1-t)(1-3t-2t^2)/(2(1+t)^2)<0$. At $t=2/3$ it is $1/45$. Equality is realized, for example, at $t=2/3,\ r=2$, where $\phi(r)/r=1$.

When $\nu$ fails, we have $t+t^2+t^3<1$. The left side is increasing and exceeds one at $5/9$, so $t<5/9$. Now $A<q<r$, $L>7/5$ by (5), and $u(u_*-u)\le u_*^2/4$. Combining these bounds with $u_*\le7(1-t)/10$ gives

$$
M_0-M=\frac{uA(u_*-u)}{qrL}
<\frac{5u_*^2}{28q}
\le\frac{7(1-t)^2}{80q}.
$$

Using $\kappa\le\lambda$ gives

$$
M-\kappa>
g(t)=\frac{(t-7/40)(1-t)^2}{2(1+t)}.
$$

This positive function is log-concave on $[1/3,5/9]$, since

$$
(\log g)''=-\frac1{(t-7/40)^2}-\frac2{(1-t)^2}+\frac1{(1+t)^2}<0.
$$

Its minimum on this closed interval occurs at an endpoint. The two values $19/720$ and $137/5670$ both exceed $1/45$. This proves the proposition.

The theorem and the cutoff estimate concern a single additional recurrent label in $(b,2b)$. This note does not address several such labels acting together.
