# Finite-arm duals at radius ratio one third

Assume that a single nonnegative Borel probability measure $\mu$ on the arm parameter $b\in[0,1]$, independent of the density $F$, satisfies (1) for **every** nonnegative $F\in L^1([0,3])$, extended by zero.

$$
L_\mu(F)=\int_{[0,1]}J_F(b)\,d\mu(b)\le \theta\int_0^3 F(x)\,dx,
\qquad \theta=\frac{20}{53},\qquad
J_F(b)=\int_b^{1+2b}\min\{F(x),F(x+2-2b)\}\,dx .
\tag{1}
$$

**Theorem.** For each probability measure $\mu$ supported on at most four arm positions, some probability density $F_\mu$ satisfies $L_\mu(F_\mu)>20/53$. A finitely supported measure satisfying (1) would therefore need at least five arms. Its arms other than $0$ and a possible $1/3$ occur in equal-weight pairs $(u_i,1-2u_i)$ with $1/4\le u_i<1/3$. For the shifts $s_i=2(1/3-u_i)$ of these pairs, at least one ratio $s_i/s_j$ must be irrational. Positive homogeneity makes (1) equivalent to testing every probability density.

For the free-group boundary, at test-to-support radius ratio tending to $1/3$, the limiting maximum of the range and unnormalized source defects is $\Gamma=2(1-\sup_{F\ge0,\,\int F=1}\min_{0\le b\le1}J_F(b))$. The density below gives $\Gamma\le66/53$. A measure satisfying (1) would give the reverse inequality. [One-third variational formula](05-free-group-boundary-full-i-defect-one-third-refined.md)

Unrefereed work in progress, 5 December 2026. The proofs were independently checked on paper. They have not been verified in Lean. Priority is undetermined.

## Where a common arm measure can put mass

Let $F_{\ast}$ distribute masses $(7,6,7,5,2,6,7,6,7)/53$ uniformly on the nine successive intervals of length $1/3$. At $b=j/6$, both entries of the minimum are constant on each cell of width $1/6$. Summing the smaller heights times the cell width gives
$\bigl(106J_{F_{\ast}}(j/6)\bigr)_{j=0}^{6}=(40,40,40,40,44,49,66)$. Between consecutive knots the order of the integration endpoints and translated cell boundaries is fixed, so the overlap is affine. Its minimum is $\theta$, attained exactly on $[0,1/2]$. Thus (1) is an equality at $F_{\ast}$ and $\mu([0,1/2])=1$.

On $U=(1,5/3)$ the two heights are $15/53$ and $6/53$. Elsewhere on $[0,3]$ the height is at least $18/53$ almost everywhere. On a contact arm the two coordinates are at least one unit apart. If either lies in $U$, it is the unique smaller one. For a bounded $\psi$ supported in $U$ and $|t|\|\psi\|_\infty<3/53$, the exact change in $L_\mu$ at $F_{\ast}+t\psi$ is $t\int_U k_\mu\psi$, where

$$
k_\mu(x)=\int\bigl(\mathbf1_{\{x\le1+2b\}}+\mathbf1_{\{x\ge2-b\}}\bigr)\,d\mu(b).
$$

Using both signs of $t$ in (1) gives $k_\mu=\theta$ almost everywhere on $U$. For $1<x<3/2$ this function is $\mu([(x-1)/2,1/2])$. Taking limits through points of equality at both ends gives $\mu((0,1/2])=\mu([1/4,1/2])=\theta$. In particular $\mu(\{0\})=33/53$.

The distributional derivative of $k_\mu$ vanishes on $U$, so the pushforwards by $b\mapsto1+2b$ and $b\mapsto2-b$ agree there. For any Borel $E\subset[1/4,1/3)$, evaluating at $1+2E$ gives $\mu(E)=\mu(1-2E)$. This pairs the endpoint atoms at $1/4$ and $1/2$. The position $1/3$ maps to the boundary of $U$ and is counted separately. Adding a small constant of either sign on $[0,3]$ changes each overlap by that constant times $1+b$, giving $\int b\,d\mu=3\theta-1=7/53$.

Write $\eta=\mu|_{[1/4,1/3)}$, $\rho(u)=1-2u$ and $w=\mu(\{1/3\})$. The mass and first moment now give

$$
\mu=\frac{33}{53}\delta_0+w\delta_{1/3}+\eta+\rho_\#\eta,\qquad
w+2\|\eta\|=\theta,\qquad
\int(1/3-u)\,d\eta(u)=\frac{1}{159}.
\tag{2}
$$

Here $\|\eta\|$ is the total mass. The last identity follows from $u+\rho(u)=1-u$ and forces $\eta\ne0$.

## Why finite rational support fails

Suppose all occupied arm positions are rational and finite in number. Let $D$ be their least common denominator and $n_b=Db$. Set $h_D(x)=(-1)^{\lfloor Dx\rfloor}$ on $[0,3)$. The shift in every pair spans $2(D-n_b)$ cells, an even number. Both entries therefore receive the same perturbation, including at ties. For $0<t<6/53$ the two functions $F_{\ast}\pm t h_D$ are admissible in (1). Equality at $F_{\ast}$ forces

$$
\int\!\left(\int_b^{1+2b}h_D(x)\,dx\right)d\mu(b)
=\theta\int_0^3h_D(x)\,dx .
$$

Writing $[k]_2=k\bmod 2$, the primitive at $k/D$ is $[k]_2/D$ for $0\le k\le3D$. Multiplication by $D$ gives
$\mu\{b:n_b\text{ is odd}\}=(1-\theta)[D]_2$.
For even $D$ every occupied numerator is even, contradicting minimality of $D$. For odd $D$ the required odd mass is $33/53$, while the even numerator at $b=0$ already carries $33/53$, leaving at most $20/53$. This excludes finite rational positions for arbitrary positive real weights.

## Deriving the four-arm candidates

For finitely supported $\mu$, let $k$ count the atoms of $\eta$. By (2) there are $1+2k+\mathbf1_{\{w>0\}}$ arms and $k\ge1$. A three-arm measure would have $w=0$ and a single pair of weight $10/53$ each. The moment forces the positions $3/10$ and $2/5$, excluded by the parity argument. In any finite support at least one pair must be irrational, since $\rho$ and its inverse preserve rationality.

With exactly four arms, $k=1$ and $w>0$. The only possible form is

$$
\mu=\frac{33}{53}\delta_0+p(\delta_u+\delta_{1-2u})
       +\left(\frac{20}{53}-2p\right)\delta_{1/3},\qquad
p=\frac{1}{159(1/3-u)},\qquad
u\in(1/4,3/10)\setminus\mathbb Q .
$$

Indeed $w>0$ gives $p<10/53$, hence $u<3/10$, and parity excludes rational $u$, including $1/4$.

## A density that defeats each four-arm candidate

Fix a candidate $\mu_u$ from the preceding section. Write $v=1-2u$, $P=53p=(1-3u)^{-1}$, $\ell=1/3$, $c=2/3$ and $s=c-2u$. The ratio $\alpha=\ell/s=P/2$ lies in $(2,5)$. When $\alpha$ is not an integer, set $n=\lceil\alpha\rceil$ and $r=\ell-(n-1)s$. The inequality $0<r<s$ makes the $n$ half-open intervals defining $B$ disjoint, and the last ends at $\ell$.

$$
B=\bigcup_{j=0}^{n-1}[js,js+r),\qquad
A=B\cup(c+B),\qquad E=A\cup(2+A),\qquad
F_u=\frac{\mathbf1_E}{4nr}.
$$

The four copies of $B$ in $E$ have total length $4nr$, so $F_u$ has mass one. For arm $0$, translation by $2$ pairs all of $A$ with $2+A$. For each positive arm, $2-2b>1$, so a contributing pair must have $x\in A$ and $x-2b\in A$. Conversely, these conditions give $2b\le x<1$, inside the interval $[b,1+2b]$ in (1). As $2b>\ell$, the smaller point $x-2b$ is in $B$ and $x$ is in $c+B$. Subtracting $c$ from $x$ reduces the count to $|B\cap(B+(2b-c))|$. Translating by one or two spacings matches exactly $n-1$ or $n-2$ intervals, respectively.

| Arm $b$ | Weight $53\mu_u(\{b\})$ | Translation used in the count | $J_{\mathbf1_E}(b)$ |
|---|---:|---|---:|
| $0$ | $33$ | $A$ to $2+A$ | $2nr$ |
| $u$ | $P$ | $-s$ in $B$ | $(n-1)r$ |
| $1/3$ | $20-2P$ | $0$ in $B$ | $nr$ |
| $v$ | $P$ | $2s$ in $B$ | $(n-2)r$ |

Weighting the four lengths and dividing by $4nr$ gives

$$
L_{\mu_u}(F_u)-\frac{20}{53}
=\frac{33(2n)+P(n-1)+(20-2P)n+P(n-2)-80n}{53\cdot4n}
=\frac{3}{106}\left(1-\frac{\alpha}{n}\right)>0 .
$$

The witness may depend on $u$. The strict excess tends to zero as $\alpha$ approaches an integer from below. The same construction gives arbitrarily small one-sided perturbations of $F_{\ast}$ for each such $u$. Indeed, $E$ lies where $F_{\ast}$ takes its largest value. Adding $t\mathbf1_E$ for $t>0$ increases a pair's minimum by $t$ exactly when both points lie in $E$. All four arms attain $\theta$ at $F_{\ast}$, so the excess for the perturbed density has the sign of $L_{\mu_u}(\mathbf1_E)-\theta|E|$, even after normalization to mass one.

If $\alpha$ is an integer, the intervals meet end to end and this test gives equality. The only possibilities in $(2,5)$ are $3$ and $4$, corresponding to $u=5/18$ and $u=7/24$. Both have rational support. Their least common denominators are $18$ and $24$, respectively, and the numerators $5$ and $7$ at the positive-weight arm $u$ are odd, contradicting the even-denominator condition above.

## A necessary condition on the shifts of the arm pairs

For a finite measure satisfying (1), let $u_i$ be the distinct atoms of $\eta$ in (2), with $P_i=53\eta(\{u_i\})>0$. Put $\ell=1/3$, $W=53w$ and $s_i=2(\ell-u_i)$. The partner of $u_i$ is $\ell+s_i$. Equation (2) gives

$$
0<s_i\le\ell/2,\qquad
W+2\sum_iP_i=20,\qquad
\sum_iP_i s_i=2\ell .
\tag{3}
$$

Take any Lebesgue measurable $B\subset I=[0,\ell)$ and form the same four copies, $A=B\cup(2\ell+B)$ and $E(B)=A\cup(2+A)$. Write $C_B(t)=|B\cap(B+t)|=C_B(-t)$. Arm $0$ contributes $2|B|$. For every positive support arm, $2-2b\ge1$. Since $A\subset[0,1)$, the contributing pairs are exactly those with $x,x-2b\in A$. They have $2b\le x<1$ and hence lie in the integration range of (1). Again $2b>\ell$ forces $x-2b\in B$ and $x\in2\ell+B$. The overlaps of arms $u_i,\ell,1-2u_i$ are therefore $C_B(s_i),|B|,C_B(2s_i)$, respectively. This includes $u_i=1/4$, whose partner $1/2$ contributes $C_B(\ell)=0$. Since $|E(B)|=4|B|$, the excess in (1), scaled by $53$, is

$$
\Delta(B)=53\bigl(L_\mu(\mathbf1_{E(B)})-\theta|E(B)|\bigr)
=6|B|-\sum_iP_i\bigl(2|B|-C_B(s_i)-C_B(2s_i)\bigr).
\tag{4}
$$

Join two points of $I$ by an edge whenever their distance is one of the $s_i$. For a measurable union $B$ of connected components, $|B|-C_B(t)=|B\cap[0,t)|$ for $t=s_i$ or $2s_i$. Indeed, when $x\in B$ and $x\ge t$, the point $x-t$ is reachable in one or two steps inside $I$. Thus, with

$$
H(x)=\sum_iP_i\bigl(\mathbf1_{[0,s_i)}(x)+\mathbf1_{[0,2s_i)}(x)\bigr),
$$

we have $\Delta(B)=\int_B(6-H)$ and $\int_I H=3\sum_iP_i s_i=6\ell$. Applying (1) to the tests from $B$ and $I\setminus B$ makes both excesses nonpositive. Their sum is zero. Hence **every measurable union of components must satisfy $\int_B H=6|B|$.**

### The obstruction for commensurable shifts

Suppose $s_i=k_i h$ for some $h>0$ and positive integers $k_i$. Set $\alpha=\ell/h\ge2\max_i k_i$. If $\alpha$ is not an integer, take $n=\lceil\alpha\rceil$, $r=\ell-(n-1)h\in(0,h)$ and

$$
B=\bigcup_{j=0}^{n-1}[jh,jh+r).
$$

The edges preserve position modulo $h$, so $B$ is a union of components. For $k=k_i$ or $2k_i$ we have $k<n$, and translation by $kh$ matches exactly $n-k$ intervals. Thus $|B|=nr$ and $C_B(kh)=(n-k)r$. Substituting $\sum_iP_i k_i=2\alpha$ from (3) into (4) gives

$$
\Delta(B)=6nr-3r\sum_iP_i k_i=6r(n-\alpha),\qquad
L_\mu\!\left(\frac{\mathbf1_{E(B)}}{4nr}\right)-\theta
=\frac{3}{106}\left(1-\frac{\alpha}{n}\right)>0 .
\tag{5}
$$

If $\alpha$ is an integer, $h=\ell/\alpha$ is rational. All positions $u_i=\ell-k_i h/2$ and $1-2u_i$ are then rational, so the parity argument above applies. For finitely many positive shifts, if every ratio is rational, clearing the denominators of $s_i/s_1$ provides such a common $h$. A single shift also has a common spacing. This proves the necessary irrational-ratio condition.

For example, let $h=\sqrt{2}/30$, $s_1=h$, $s_2=2h$ and $W=0$. Take $P_1=10(2-\sqrt{2})$, $P_2=10(\sqrt{2}-1)$. These positive weights satisfy (3), since $P_1+P_2=10$ and $h(P_1+2P_2)=2/3$. The resulting measure has five arms, all four nonzero positions being irrational. Still, $\alpha=5\sqrt{2}$ and $n=8$ give a strictly positive excess in (5).

### What the irrational rotation leaves open

With common spacing $h$, each component through $x$ lies in the finite set $(x+h\mathbb Z)\cap I$. Now suppose two shifts $s,t$ have irrational ratio. Let $d=s+t\le\ell$. In any $[a,a+d)\subset I$, move by $+s$ on $[a,a+t)$ and by $-t$ on $[a+t,a+d)$. These moves follow edges and give rotation by $s$ on a circle of length $d$. Since $s/d$ is irrational, each orbit is infinite. Such intervals cover $I$, so every component is infinite.

If $B$ is a measurable union of components, its indicator on each such circle is invariant under every power of the rotation. Those powers are dense. Continuity of translations in $L^1$ gives invariance in $L^1$ under every circle translation. Writing $b_a=|B\cap[a,a+d)|$, integrating the $L^1$ difference over one period yields $2b_a(d-b_a)=0$. A finite cover of $I$ by intervals of length $d$ with positive overlap between neighbors then shows that $B$ is null or has full measure in $I$.

Consequently, once there is an irrational ratio, every test restricted to measurable unions of components gives equality in (4). General measurable sets can cut components, and their overlaps in (4) still need to be controlled. Whether any fixed finite measure satisfies (1), and the exact unrestricted value of $\Gamma$, remain open.
