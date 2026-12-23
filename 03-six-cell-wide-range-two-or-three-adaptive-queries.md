# Two or three adaptive queries to identify a negative sample over a wide knot range

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

The two right-knot mass conventions of [R] have the same identifiability threshold over a wide range. They can require different numbers of observations below it. We give the exact minimax counts for $B>d$, the question left open in [R] §5. When the right mass can vary, the end of the common window of strict violations is decisive. When the mass is fixed at its lower endpoint, two queries can still suffice after that window disappears. The second reading can tell us **which of the two queried times to return**. We give an explicit rule and a range where deciding the index before seeing this reading cannot work in two queries.

## 1. The six-cell experiment

The following data are those of [R] §1, [N] §2 and [J] §2. On $[0,6]$ the nonnegative variables satisfy
\[
 \sum_i q_{ji}+d_j=\max(0,1-|t-j|)\quad(0\le j\le6),\qquad
 h-\sum_j d_j=1,\qquad \|(q,d,h)\|_\infty\le1 .
\]
The ball forces $h=1$ and $d_j=0$. Option costs are $4-g_{ji}$ and the auxiliary costs are zero. The triples give $g_{ji}$ at $j-1,j,j+1$. Ignore entries outside the domain, set the other integer values to zero and interpolate affinely.

| Group | Option 1 | Option 2 | Option 3 |
|---|---|---|---|
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-2,2,-1)$ | $(-2,3,-2)$ | $(-5,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

Before the ball and prescriptions the pointwise LP has minimum zero by taking all option masses zero, the $d_j$ equal to the right-hand sides and $h=2$. In the ball the total option mass is one. We test the ceiling 4 separately. The slack is $S(t)=g(t)\cdot q(t)$, and only $S(t)<0$ is a violation.

Put
\[
 \rho=\sqrt2-1,\quad A=1-\rho,\quad C=A/2,\quad \alpha=A/4,\quad
 b_*=\frac4{4+A},\quad 0<\varepsilon\le1/4,\quad d=\rho\varepsilon .
\]
The scalar $d$ and the auxiliaries $d_j$ are distinct. The full vector is affine between consecutive shared knots
\[
 0,\ a,\ 1,\ 1+b,\ 2,\ 3,\ 4,\ 5,\ 6 .
\]
Fix $0<a_{\min}\le A$ and $b_*\le\beta\le1$. The hidden locations satisfy $a_{\min}\le a\le A$, $b_*\le b\le\beta$ and $b<1$. Write
\[
 r=1-b,\quad c=\sqrt{Ar/b},\quad b(c)=\frac A{A+c^2},\quad
 m=\sqrt{A(1-\beta)/\beta},\quad B=C-m .
\]
Thus $c\in[m,C]$ with zero always excluded. We study **$d<B\le C$**.

Prescribe $q_{12}(a)=a\rho$ and $q_{12}(1+b)=r$. Write $Q=q_{22}(1+b)$, $Q_*=b(\rho+2c)$, $\ell=q_{12}(1)$ and $u=q_{22}(2)$. Class $M$ permits $Q_*\le Q\le b$. Class $E$ requires $Q=Q_*$. The prescriptions apply at the stated times only. Allocations at integer times are real and free subject to the structural conditions. At the two extra knots the changes of slope in the infinity norm must satisfy
\[
 J_a=\frac{|\ell-\rho|}{1-a}\ge\varepsilon,\qquad
 J_{1+b}=\max\left\{\frac{1-\ell}{b},\frac{|bu-Q|}{br}\right\}\ge\varepsilon .
 \tag{1}
\]
These expressions follow by differencing the option slopes within the two-option groups. All structural candidates meet the ceiling at every interpolation knot.

**Information and output.** The class, bounds and tolerance $\eta\ge0$ are known. One structural candidate is fixed and unknown. A deterministic strategy queries exact real times, each chosen from the preceding transcript, and sees real readings with $|Y_i-S(t_i)|\le\eta$. Errors may depend on the history. There is no separate sign bit. The strategy must return a queried index with strictly negative true slack for every candidate consistent with the transcript. Let $I$ be the least worst-case number of queries, or $\infty$ if impossible. Merely hitting a violation without identifying it and certifying one from $Y_i+\eta<0$ alone are different tasks. Set $K=2\eta$.

## 2. Exact counts

Define
\[
 \lambda=d/A,\quad k=1+\lambda,\quad \nu=1-\lambda,\quad
 \tau=\sqrt{\lambda/k},\quad W=A\tau,\quad m_0=C-W .
\]
Here $d<W<C$ since $\lambda\le1/(4\sqrt2)$, $\lambda(1+\lambda)<1$ and $\tau<2/5$. For $0\le c\le C$ set
\[
 \begin{aligned}
 F_c(x)&=(x-c)^2-d(x-c^2/A),&
 G_c(x)&=(x-c)^2+d(x-c^2/A),\\
 L(c)&=c+d/2-\sqrt{dc(1-c/A)+d^2/4},&
 U(c)&=c+d/2+\sqrt{dc(1-c/A)+d^2/4}.
 \end{aligned}
 \tag{2}
\]
Use $c=0$ only to take limits. Put
\[
 p=U(m),\qquad q=L(C)=U(m_0)=\frac C{1+\tau}.
\]
Here $q$ on its own denotes a window boundary. When $B\ge W$ we have $p\le q$. In this regime define
\[
 \begin{aligned}
 g_0(x)&=d x\left(1-\frac{x}{A-d}\right),&
 \Gamma&=\max(0,\Gamma_q,\Gamma_p),\\
 \Gamma_q&=\frac{g_0(q)-F_m(q)}{(1+q)^2},&
 \Gamma_p&=\frac{g_0(p)-F_C(p)}{(1+p)^2}.
 \end{aligned}
 \tag{3}
\]

**Theorem 1.** If $K\ge\rho d$ then $I=\infty$ in both classes. For $0\le K<\rho d$ the minimum counts are

| Range | Class $M$ | Class $E$ |
|---|---:|---:|
| $d<B<W$ | 2 | 2 |
| $W\le B\le C$, $K<\Gamma$ | 3 | 2 |
| $W\le B\le C$, $K\ge\Gamma$ | 3 | 3 |

In particular there is no finite minimum of four or more. At $B=W$ the two terms in (3) coincide and are positive. At $B=C$ both are negative. On $[W,C]$ the function $\Gamma$ is continuous and strictly decreasing while positive. It is bounded above by $d(A-d)/4<\rho d$. The two-query inequality is strict. In particular, if $\Gamma=0$, even exact readings require three queries.

The obstruction to two queries for $M$ at and after contact uses the freedom to vary $Q$. For $E$ the positive cutoff in (3) is a supremum of separations as the first probe approaches the excluded interval from outside. Its sufficiency will require a second separation argument.

## 3. Slacks and witnesses

Call $\ell\ge\rho+(1-a)\varepsilon$ the upper case and $\ell\le\rho-(1-a)\varepsilon$ the lower case. By (1) these exhaust the possibilities and $|\ell-\rho|\ge d$. On the left and on the first right piece the table gives
\[
 \begin{aligned}
 S(t)&=\frac{(t-A)^2}{\rho^2}-2(1-t)(t-a)_+\frac{\ell-\rho}{1-a}
 &&(0\le t\le1),\\
 T(x)&=1+\frac1{1+x}=1+s,\qquad P(x)=(1+x)^2 S(T(x)),\\
 P(x)&=x^2+(\ell-Q/b)x+(1-\ell)c^2/A\\
     &=(x-c)^2+(\ell-\rho)(x-c^2/A)-(Q-Q_*)x/b
 &&(x\ge c^2/A).
 \end{aligned}
 \tag{4}
\]
Indeed $q_{12}(t)=\rho t+(\ell-\rho)(t-a)_+/(1-a)$ on the left. For $0<s\le b$ substitute $q_{12}=\ell+(r-\ell)s/b$ and $q_{22}=Qs/b$ into $(1-s)^2+s q_{12}-(1-s)q_{22}$. Both extra knots pass, with slacks $(a-A)^2/\rho^2$ and $r(1-Q)$. Central entries of the table show passage at the integers.

For $b\le s\le1$, $q_{12}=1-s$ and $S=(1-s)(1-q_{22})\ge0$. Since $u\le1$ gives $q_{22}\le Q+(1-Q)(s-b)/r$, in class $E$ we also have
\[
 P(x)\ge\frac{1-Q_*}{r}x^2=(A/c-1)^2x^2\ge x^2
 \qquad(0\le x\le c^2/A).
 \tag{5}
\]
This bound will cover a second probe that can fall beyond the hidden right knot.

For each permitted $c$ take $a=A$, $\ell=\rho\pm d$, $Q=Q_*$, $u=1$ and option 1 at integers 3 through 6. The time-zero mass is forced. These plus and minus witnesses have jumps $\varepsilon$ and at least $(A-d)/b>\varepsilon$. Interpolation preserves all structural constraints on every piece. Their second right slack is $(1-Q)(1-s)^2/r$. The last four unit cells have slacks $2v^2$, $2(1-v)^2$, $v^2$, $(1-2v)^2+v^2$ in local time $v$. These completions also work when $Q$ is increased within class $M$.

At $Q=Q_*$ the plus witness fails only on the left. The minus witness fails precisely at $T(x)$ with $L(c)<x<U(c)$. Indeed $F_c$ is positive at $c^2/A$ and at 1 and negative at $c$, and $G_c$ is nonnegative on the first right piece. Every lower candidate of either class fails throughout its corresponding open window by (4). The endpoints of a witness window pass. The two root functions are strictly increasing, as follows by differentiation for $c>0$ and continuity at zero. Direct substitution gives the formulas for $q$ in §2. We will use
\[
 \alpha<q<\nu C,\qquad q>m_0+d,\qquad q>2d .
 \tag{6}
\]
For example $\lambda=\varepsilon/\sqrt2\le1/(4\sqrt2)$ and $\tau<2/5$. Then $\nu C-q=C\tau(1-2\tau)/(1-\tau^2)>0$, $q-m_0-d=C\tau(1-2\tau)/(1-\tau)>0$ and $q/A>5/14>1/(2\sqrt2)$.

**The existing bounds.** Disjoint plus and minus violations preclude one query. For completeness we recall the bounds of [N] Theorem 2 and [R] §5. At $t_C=(1+A)/2$ the upper and lower slacks lie respectively at least $\rho d/2$ below and above the square in (4). Thus $K<\rho d$ distinguishes the cases. Every upper candidate fails at
\[
 t_L=A+\frac{\rho^2d}{1+2\rho d},
\]
by minimizing the upper bound $(\rho^{-2}+2\varepsilon)v^2-2\rho\varepsilon v$ at $t=A+v$. For a lower candidate, query $3/2$, set $\widehat p=1-4Y(3/2)$ and query and return
\[
 T\left(1-\sqrt{1-\min(3/4,\max(0,\widehat p))}\right).
\]
This lies strictly in the actual negative interval by [N] Lemma 4, since the error in $\widehat p$ is at most $4\eta<2\rho d<d(1-d)$. Here is the needed estimate. The two roots $l,z$ of the lower polynomial satisfy $c^2/A<l<c<z<1$ by the signs at $c^2/A,c,1$. Set $n=l+z\le1$ and $w=z-l$. With $H_0=n-2c=\rho-\ell+(Q-Q_*)/b\ge d$ we have
\[
 w^2=H_0^2+4cH_0-4(\rho-\ell)c^2/A\ge H_0n,\qquad w>d .
\]
The exact scalar $1-P(1)$ lies above $2l-l^2$ by $w(1-l)$ and below $2z-z^2$ by $w(1-z)$. Since the inverse used in the probe is clipped to $[0,1/2]$ and $l<1/2$, the second margin is needed only for $z\le1/2$. The required margins exceed $d(1-d)$ if $w\ge2d$. Otherwise $1<v=w/d<2$, $z\le d(v^2+v)/2$ and $w(1-z)/d\ge v(1-d(v^2+v)/2)>1-d$ by strict concavity and the endpoint values $1-d,2-6d$.

Conversely [N] (13) gives full-interval sup distance $\rho d$ between the plus witness at $C$ and the minus witness at $C-d$, both present for $B>d$. To see this, (4) gives maximum left difference $\rho d$ at $t_C$. On the right vary $c$ from $C-d$ to $C$ with $Q=Q_*$, $u=1$ and $\ell-\rho=2(c-C)+d=\zeta$. This interpolation only compares the endpoint formulas. For fixed $s$ on the first piece the slack derivative in $c$ is $2s^2c(1-c/A-\zeta/A)$, of magnitude at most $A/2+d<\rho$. On the second piece the magnitude is $2A(A-c)(1-s)^2/c^3\le A/2$ since $1-s\le c^2/A$. The pieces agree at the moving join and the later cells are identical. The midpoint display at $K\ge\rho d$ is therefore compatible with both and no time works for both.

Henceforth $K<\rho d$. If $B<W$, then $m>m_0$ and $p>q$. After querying $t_C$ use $t_L$ for the upper case and $T((p+q)/2)$ for the lower case. This proves the first row. If $B\ge W$, the windows of the minus witnesses at $m_0,C$ touch at $q$ without overlapping.

## 4. What the first reading must accomplish

**A two-query information test.** For any attainable first reading at time $t_1$, retain all consistent candidates. A proposed second time $t_2$ works for all of them if and only if
\[
 \begin{aligned}
 |u_1-u_2|&>K\qquad\text{for every }u_1\in\mathcal A,\ u_2\in\mathcal B,\\
 \mathcal A&=\{S(t_2):S\text{ retained},\ S(t_1)\ge0\},\\
 \mathcal B&=\{S(t_2):S\text{ retained},\ S(t_2)\ge0\}.
 \end{aligned}
 \tag{7}
\]
In fact a second display within $\eta$ of any member of $\mathcal A$ forbids returning the first index. A display within $\eta$ of a member of $\mathcal B$ forbids the second. The corresponding unions of closed intervals must be disjoint, which is precisely (7). A common display at equality defeats the strategy. This is a pairwise condition, with no closure added to either union. The second time itself is a common strict violation exactly when $\mathcal B$ is empty. If the first is already known negative one may stop. For a two-query strategy, a valid choice must be possible for every attainable first reading.

In particular, two fixed candidates passing at $t_1$, separated by at most $K$ there and having disjoint violation sets defeat any second query. Give their midpoint reading. The algorithm must choose the same second time in both cases, and one of the two candidates passes at both times. This reasoning respects a fixed hidden candidate.

**Exclusions for $B\ge W$.** No first time $t_1\le1$ works, using the two touching minus witnesses. No $t_1\ge1+b_*$ works, using plus and minus at $C$, whose slacks there are identical and nonnegative. The remaining first times are exactly $T(x)$ with $x>\alpha$, on the first right piece for every candidate.

**Class $M$.** Take $c_0=q/\sqrt\nu$. By (6), $m_0<c_0<C$. In a plus witness there let $Q/b$ range from $\rho+2c_0$ to $\rho+d+2q$. The latter is at most 1 by $q<\nu C$, and $2c_0(1-\sqrt\nu)\le d$ gives the correct order. At the latter mass the scaled slack is exactly
\[
 x^2-2qx+\nu c_0^2=(x-q)^2 .
\]
All intermediate plus witnesses therefore pass everywhere on the right. Their scaled true slacks at $x$ fill $[(x-q)^2,G_{c_0}(x)]$. The standard minus witnesses for $m_0\le c\le C$ also give an interval. Its lower end is at most $F_{c_0}(x)<G_{c_0}(x)$. To see that its upper end is at least $(x-q)^2$, use $F_{m_0}(x)=(x-L(m_0))(x-q)$ for $x\ge q$ and $F_C(x)=(x-q)(x-U(C))$ for $x\le q$. Thus two opposite witnesses have equal nonnegative true readings. No two-query strategy works in $M$, even at zero error.

**Class $E$.** First exclude $p\le x\le q$ with $x>\alpha$. There are minus witnesses with $U(c_1)=x=L(c_2)$ by monotonicity. Both readings are zero and their windows are disjoint. If $m=0$, the missing value $c_1=0$ would require $x=d<\alpha$, already excluded.

Outside $[p,q]$ consider
\[
 D(x)=\frac{\min_{m\le c\le C}G_c(x)-\max_{m\le c\le C}F_c(x)}{(1+x)^2}.
 \tag{8}
\]
At $m=0$ use the limiting extrema. For $m>0$ a necessary condition is $D(x)>K$. Indeed the minus maximum is positive, each plus value is positive, both witness images are intervals, and $F_c(x)<G_c(x)$ at each $c$. If $D(x)\le K$, the two images have nonnegative members within $K$ in true slack units. The fixed-candidate obstruction above applies. At $m=0$ we will have strict overlap, so restricting both witness families to $[\delta,C]$ for sufficiently small $\delta>0$ gives the same obstruction.

The minimizing $c$ for $G_c$ is $x/\nu$ clipped to $[m,C]$. At an interior minimum its value is $g_0(x)$. The maximum of $F_c$ is at $m$ for $x\ge q$ and at $C$ for $x\le p$. This follows from convexity in $c$ and the affine difference $F_m-F_C$, nonnegative at $q$ and nonpositive at $p$.

* For $q\le x\le\nu C$ the numerator of (8) is $2(m+d)x-x^2/\nu-km^2$, strictly decreasing by (6). Beyond $\nu C$ its derivative is $2(d-B)<0$. Thus $D(x)>K$ for some $x>q$ requires $\Gamma_q>K$, since $K\ge0$. When $m=0$, $p=d<\alpha$ and $g_0(q)-F_0(q)=q(2d-q/\nu)<0$. This proves the strict overlap claimed above.
* On $\alpha<x<p$ the normalized gap is strictly increasing. Up to $\nu m$ the numerator is $2(B+d)x+\nu m^2-kC^2$ with negative constant term and $x<1$. From $\nu m$ to $p$ the numerator is $2(C+d)x-x^2/\nu-kC^2$. After division by $(1+x)^2$ the derivative has the sign of $C+d+kC^2-(C+d+1/\nu)x$, positive even at $\nu C$. Thus the required condition on this side is $\Gamma_p>K$. If $p\le\alpha$ the side is absent and $\Gamma_p<0$, since $F_C(p)\ge\alpha^2>d\alpha>g_0(p)$.

This proves the necessity of $K<\Gamma$ for two queries in $E$. A first probe exactly at either available contact fails by the two zero readings. For the width assertions of §2, $F_m(q)$ strictly increases as $m$ decreases from $m_0$ because $m_0<q/k$. The expression for $\Gamma_p$ is strictly increasing in $p$ while $p>\alpha$ by the same derivative computation. Both subtracted $F$ values in (3) are nonnegative and $g_0(x)\le d(A-d)/4$. These facts give all the stated monotonicity and endpoint claims.

## 5. An explicit two-query strategy in class $E$

Suppose $B\ge W$ and $K<\Gamma$. In the following table choose any row with $\gamma>K$.
\[
 \begin{array}{c|c|c|c|c}
 x_0 &\sigma &\gamma & e & H\\ \hline
 q &-1 &\Gamma_q & C-v & v-m\\
 p &+1 &\Gamma_p & v-m & C-v
 \end{array}
 \qquad v=x_0/k .
 \tag{9}
\]
In either case $x_0>\alpha$. Put
\[
 \chi(x)=dx\left(1-\frac{x}{A+d}\right),\quad
 z=\sigma(c-v),\quad g=g_0(x_0),\quad M_0=k(H^2-e^2).
\]
Completing the square yields
\[
 \begin{aligned}
 F_c(x)&=k(c-x/k)^2-\chi(x),& e^2&=\chi(x_0)/k=dv(1-v/A),\\
 F_c(x_0)&=k(z^2-e^2),& -e&\le z\le H .
 \end{aligned}
 \tag{10}
\]
In the first row $v+e=C,\ v-e=m_0$. In the second $v-e=m$ and $v+e\le C$ because $v=p/k\le q/k$ and $v+\sqrt{dv(1-v/A)}$ increases on $[0,q/k]$ to $C$. Thus $H\ge e>0$. The maximum of $F_c(x_0)$ is $M_0$ and the minimum of $G_c(x_0)$ is $g$. In particular $g-M_0=\gamma(1+x_0)^2$.

**Rule.** All its times and thresholds can be calculated before sampling. The choice between the two second times and the output may depend on the readings. Set
\[
 h_1=\min\{(\gamma-K)/16,(x_0-\alpha)/2\},\qquad
 x=x_0-\sigma h_1,\qquad y=k(v+\sigma e),\qquad
 a_2=\frac{k(H-e)^2-\chi(y)}{(1+y)^2}.
 \tag{11}
\]
Query $T(x)$ with reading $Y_1$.

1. If $Y_1>(g+M_0)/(2(1+x)^2)$, query and return $t_L$.
2. Otherwise, if $Y_1<-\eta$, return the first index.
3. In all remaining cases query $T(y)$. Return the second index if $Y_2<a_2+\gamma/2$, and the first otherwise.

**Why the first reading suffices for the split.** On $[\alpha,1]$ the derivative of the scaled polynomial in (4) has absolute value at most 3. Here $\alpha<x<1$ and
\[
 6h_1+K(1+x)^2<g-M_0,\qquad
 6h_1<(\gamma-K)(1+y)^2 ,
 \tag{12}
\]
by (11), $K<1$ and $|(1+x)^2-(1+x_0)^2|\le4h_1$. At $x_0$ every upper polynomial is at least $g$, every lower one at most $M_0$. So the first threshold separates the cases even at the worst errors. The first two return rules are valid.

For a lower candidate reaching step 3, write $\xi=\rho-d-\ell\ge0$. On its first right piece
\[
 P(x')=F_c(x')-\xi(x'-c^2/A).
\]
Since $S(T(x))\ge-K$, we get
\[
 F_c(x_0)\ge P(x_0)\ge-K(1+x)^2-3h_1>M_0-g .
\]
Define positive $R_0,R$ by
\[
 R_0^2=e^2-g/k,\qquad R^2=H^2-g/k .
\]
We have $0<R_0\le R<e\le H<\sqrt2\,e$ because $M_0<g<\chi(x_0)$. Every remaining candidate satisfies $|z|>R$.

**Separation margins.** We need
\[
 \begin{aligned}
 \chi(y)&> k\max\{(H-e)^2,(e-R)^2\},\\
 k(e+R)^2-\chi(y)&>(a_2+\gamma)(1+y)^2 .
 \end{aligned}
 \tag{13}
\]
For $\sigma=-1$ we also need
\[
 y^2>(a_2+\gamma)(1+y)^2 .
 \tag{14}
\]
We prove these in §6. In particular $a_2<0$.

**Which queried index to return.** Suppose first that $z>R$. By (13),
\[
 F_c(y)=k(z-e)^2-\chi(y)<0 .
\]
Since both terms of $F_c(y)$ are nonnegative for $y\le c^2/A$, strict negativity implies $y>c^2/A$, so $P(y)\le F_c(y)<0$ on the correct piece. We sharpen this for candidates passing at the first time.

If $S(T(x))\ge0$ then $F_c(x)\ge0$. This is impossible on $-e\le z\le0$. At $z=-e$ the first probe has moved from $L(C)$ into the window of $C$ or from $U(m)$ into the window of $m$. Each window has width in $x$ at least $d>h_1$. At $z=0$ we have $F_v(x_0)=-ke^2<-3h_1$, so $F_v(x)<0$ by the derivative bound. Convexity of $F_c(x)$ in $z$ proves the exclusion. Hence $z>R$. Also $k(z^2-e^2)=F_c(x_0)\ge-3h_1$. For $0<z\le e$ this gives $k(z-e)^2\le3h_1$ and for $z>e$ we use $z\le H$. Therefore
\[
 S(T(x))\ge0\quad\Longrightarrow\quad
 S(T(y))\le a_2+\frac{3h_1}{(1+y)^2}
 <a_2+\frac{\gamma-K}{2}.
 \tag{15}
\]

Conversely, if $S(T(y))\ge0$ we must have $z<-R$. When $y<c^2/A$ only the first row of (9) is possible, since in the second row $y>x_0>\alpha$. Equations (5) and (14) then give $S(T(y))>a_2+\gamma$. When $y\ge c^2/A$, let $c'=v-\sigma R$. We have $P(x_0)>M_0-g=F_{c'}(x_0)$ and
\[
 P(y)-P(x_0)=(y-x_0)(x_0+y-2c-d-\xi).
\]
For $\sigma=-1$ we have $y<x_0$ and $2c+\xi\ge2c'$ since $c>v+R$. For $\sigma=+1$ we have $y>x_0$ and $c<v-R$. In that case
\[
 \xi(x_0-c^2/A)< k((v-c)^2-R^2)
 \le 2(v-c-R)(x_0-c^2/A).
\]
Indeed $k(v-c+R)\le2k(v-c)\le2(x_0-c^2/A)$. Thus $2c+\xi\le2c'$ in this case. With either sign we obtain $P(y)>F_{c'}(y)=k(e+R)^2-\chi(y)$. By (13) this proves in all cases
\[
 S(T(y))\ge0\quad\Longrightarrow\quad S(T(y))>a_2+\gamma .
 \tag{16}
\]
By (15) the second display must be below $a_2+\gamma/2$ if the first time passes. By (16) it must be above that threshold if the second passes. If both times violate, either choice works. This implements (7) without knowing the hidden parameters or assuming anything about the later integer allocations.

## 6. Verification of the separation margins

From (10),
\[
 \frac{R_0}{e}=\sqrt{\frac2\nu}\,\frac{e}{A-v}.
 \tag{17}
\]
For $\sigma=+1$, $v+e\le C$ gives $\chi(y)\ge ke^2$. For $\sigma=-1$ we have $e=C\tau$, $v=C-e$, $y=km_0$ and
\[
 \frac{\chi(y)}{ke^2}=1-3\lambda,\qquad
 \frac{R_0}{e}=\frac{\sqrt2\,\tau}{(1+\tau)\sqrt{1-2\tau^2}}>\tau .
\]
For $0<\tau<2/5$, $(2-\tau)(1-\tau^2)>3\tau$, so $1-3\lambda>(1-\tau)^2$. Also $1-3\lambda>(\sqrt2-1)^2$. These estimates and $H<\sqrt2\,e$ prove the first part of (13).

The difference between $k(e+R)^2-\chi(y)$ and $a_2(1+y)^2$ is
\[
 2ke(H+R)-g>g
\]
because $H\ge e$ and $ke^2>g$. This suffices for $\sigma=-1$, where $\gamma(1+y)^2<g-M_0$. For $\sigma=+1$ put $w=ke/(1+x_0)$. Then $(1+y)/(1+x_0)=1+w$. Equation (17) gives $R/e\ge R_0/e>2e>w+w^2/2$ using $k<6/5$ and $e<C<3/10$. Hence the difference exceeds $g(1+2R/e)>g(1+w)^2\ge\gamma(1+y)^2$. This proves the second part of (13).

For (14) we check a separate bound for the part after the moving knot. In the first row,
\[
 y^2+\chi(y)=k m_0(m_0+d),\qquad
 m_0(m_0+d)>e^2(1-\tau^2)>g/k .
 \tag{18}
\]
The last inequality uses $R_0/e>\tau$. For the inequality $m_0(m_0+d)>e^2(1-\tau^2)$ multiply the difference by $(1-\tau^2)/C^2$. The result is
\[
 (1-2\tau)^2-2\tau^4-\tau^6 .
\]
This decreases on $[0,2/5]$. We have $\tau\le1/\sqrt{1+4\sqrt2}<97/250$ by squaring, and at $97/250$ the displayed polynomial equals $350867870071/244140625000000>0$. Finally $k(H-e)^2\le M_0$, so (18) gives
\[
 y^2-a_2(1+y)^2>g-M_0>\gamma(1+y)^2.
\]
This proves (14) and completes the proof of Theorem 1. $\square$

## 7. Why the final reading matters

**Corollary 2.** Fix any permitted $\varepsilon$ and $B=W$ in class $E$. For all $K$ sufficiently close to $\Gamma$ from below, two queries suffice, but two cannot suffice if the output index must be decided before receiving the second reading.

*Proof.* Suppose such restricted strategies exist along $K_n\uparrow\Gamma$. By §4 their first probes have coordinates $x_n>\alpha$, $x_n\ne q$, with $D(x_n)>K_n$. Here $p=q$, and $D$ extended to $[\alpha,\infty)$ has its unique positive maximum $\Gamma$ at $q$ by the strict estimates in §4. It tends to zero at infinity. Thus $x_n\to q$. The two touching minus witnesses at $m_0,C$ have first slacks tending to zero. Since $\Gamma>0$, for large $n$ they can give the same first display. Their strict violation sets are disjoint. Neither returning the first index nor committing to a common second time as the output can succeed. $\square$

The obstruction concerns a decision based only on the first reading. With the second reading available the strategy in §5 is permitted to identify the first time retrospectively. The argument does not require returning an unqueried time, observing an exact sign, or choosing the hidden candidate after the observations.

## 8. Exact checks from the option table

These checks are finite tests of the formulas. The uniform bounds above use the inequalities in §§3–6. We used arithmetic in $\mathbb Q(\sqrt2)$, comparing opposite-sign terms by squaring their magnitudes. To keep both contacts in the field we set
\[
 \tau\in\{1/40,1/8,1/4,3/8,31/80\},\qquad
 \omega\in\{0,1/20,1/5,1/2,1\},
\]
\[
 \lambda=\frac{\tau^2}{1-\tau^2},\quad
 d=A\lambda,\quad z_0=\frac{\tau}{1-\tau}(1+\omega\tau),\quad
 v_0=\frac{A\lambda}{\lambda+z_0^2},\quad
 m=(1-z_0)v_0,\quad p=kv_0 .
\]
Here $p$ is the larger root for $m$, checked by substitution and $p>m+d/2$. Each of the following open intervals encloses the indicated exact number. Both terms in the maximum (3) can be decisive.

| $\tau$ | $\omega$ | $10^6\Gamma_q/d$ | $10^6\Gamma_p/d$ |
|---|---|---:|---:|
| $1/40$ | $1/20$ | $(79418,79419)$ | $(79446,79447)$ |
| $1/8$ | $1/20$ | $(80772,80773)$ | $(80589,80590)$ |
| $3/8$ | $1/2$ | $(14984,14985)$ | $(-27972,-27971)$ |
| $31/80$ | $1$ | $(-32935,-32934)$ | $(-144823,-144822)$ |

**Reconstruction.** For each positive row margin $\gamma$ in (9), including ties, take $K=99\gamma/100$ and the times (11). There were 17 first-row tests and 15 second-row tests. To sample near the conditional boundary $R$, bisect $[0,e]$ fourteen times by comparing the squared midpoint with $H^2-g/k$. Denote the final endpoints by $l_0,l_1$. Use the eleven indexed centers
\[
 m,\ C,\ v,\ v+\sigma e,\ v-\sigma e,\ v-\sigma l_1,\ v-\sigma l_0,\quad
 v+\sigma l_1,\ v+\sigma l_0,\ v+\sigma H,\ (m+C)/2 .
\]
Use $a_{\min}=A/2$, $a\in\{A/2,A\}$, $Q=Q_*$, option 1 at integers 3 through 6, and, writing $D_a=(1-a)\varepsilon$, take
\[
 (\ell,u)\in\{(\rho+D_a,1),(1,0),(\rho-D_a,1),(\rho-D_a,0),
 ((\rho-D_a)/2,1),(0,1)\}.
\]
Coincident choices count separately. We reconstructed every option vector at all knots, checked the group totals, nonnegativity, the ball, passage at the knots and both vector slope jumps. For each tested time we interpolated the option vector and the table entries separately and took their dot product. We used the extremes of the reading intervals to check the decisions.

All 4,224 indexed candidates passed the first split. The 1,408 upper cases violated at $t_L$. Of the lower cases, 2,279 had first slack below $-K$. Among the remaining 537, there were 204 passes at the first probe and 206 at the second. Each pass forced the other index by the second threshold even under worst reporting error. Among these 537 candidates, there were 62 instances with the second probe strictly beyond the right knot.

**Tangency check.** For each of the five $\tau$ values at $B=W$ we reconstructed the two touching minus witnesses and the plus witness in $M$ with $c_0^2=q^2/\nu$ and $Q/b=\rho+d+2q$. Only $c_0^2$ is needed for the knot location. The mass bound can be checked by squaring $Q/b-\rho\ge2c_0$. On all 120 closed pieces of these 15 paths, we expanded the direct dot product of the two interpolants and minimized the quadratic using its endpoints and any interior minimum. The only pieces with a negative minimum were $[a,1]$ for the plus witnesses and $[1,1+b]$ for the minus witnesses. All fifteen slacks vanished at $T(q)$.

### Versions used

- [R] [*Identifying a negative sample when a right knot moves over a narrow range*](03-six-cell-narrow-range-negative-sample-identification.md), §§1–2 and 5, the two classes, the narrow-range result and the wide-range question. SHA-256 ae44134fc53aa9985742e628f64c389e4230694593fa0f20812d0cf7214ce43f

- [N] [*Finite precision in adaptive budget tests for a six-cell linear program*](03-six-cell-finite-precision-slack-feedback.md), §§2–5, especially Lemma 4, Theorem 2 and (13), for the adaptive upper bound and the indistinguishable pair. SHA-256 0f87623bf5cf9f0f01a0a1259626d556a304d161e0e059f16bffe528d1842e10

- [J] [*Finite budget tests for moving knots with a minimum slope jump*](03-six-cell-slope-jump-bounds-and-finite-budget-tests.md), §§2–3, the six-cell data, jump conditions and full witness paths. SHA-256 db5b03ebd7c350b0a1ba155468f5e266a995750037138ea32cb57a192f93218e
