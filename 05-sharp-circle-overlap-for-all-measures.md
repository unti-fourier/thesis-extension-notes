# Sharp mean overlap on the circle and all maximizing sets

*Work in progress, 12 December 2026. The sharp bounds and equality arguments have been independently checked on paper. This note has not been peer reviewed or verified in Lean. Priority remains open.*

## The maximum and all equality cases

Choose a shift uniformly on the semicircle opposite zero. How much can a single measurable set overlap its translate on average? For every $0<p<1$, three equally spaced arcs of total length $p$, each of length $p/3$, attain the maximum among sets of measure $p$. They are the only maximizers up to translation and null sets when the set has measure between $1/4$ and $3/4$, inclusive. For smaller positive measures the arcs can break into pieces, subject to an ordering condition. For measures above $3/4$ the same freedom applies to the complement.

Let $m$ be Haar probability measure on $\mathbb T=\mathbb R/\mathbb Z$, put $L=1/4$ and take $d\nu(u)=2\mathbf 1_{[L,3L]}(u)\,dm(u)$. For a measurable set $A$ of measure $p$, write
$$
 M(A)=\int m(A\cap(A+u))\,d\nu(u),\qquad
 B(A)=\int m(A\triangle(A+u))\,d\nu(u)=2[p-M(A)].
$$

**Theorem.** Write $M_{\max}(p)=\max_{m(A)=p}M(A)$ and $z_+=\max(z,0)$. For $0<p\le 1/2$,
$$
 M_{\max}(p)=\frac43p^2-\frac23(p-1/4)_+^2. \tag{1}
$$
For $1/2<p<1$,
$$
 M_{\max}(p)=2p-1+M_{\max}(1-p). \tag{2}
$$
At the endpoints the only possibilities up to null sets are the empty set and the full circle, with $M_{\max}(0)=0$ and $M_{\max}(1)=1$.

**Classification at fixed measure.** For $0<p<1$, put
$$
 A_{3,p}=\{x\in\mathbb T:3x\bmod 1\in[0,p)\}.
$$
This set consists of three arcs of length $p/3$ whose starting points are $1/3$ apart. All descriptions below are up to translation and changes on null sets.

**Small sets ($0<p<1/4$).** The maximizers are exactly the sets
$$
 E_1\cup(L+E_2)\cup(2L+E_3)
$$
with measurable $E_i\subset[0,L)$ satisfying
$$
 |E_i|=p/3\quad (i=1,2,3),\qquad
 \operatorname{ess\,sup} E_i\le \operatorname{ess\,inf} E_{i+1}\quad(i=1,2).
$$
The order refers to the three sets in the same reference interval $[0,L)$. Each may be disconnected. For example, inside the $i$-th third of $[0,L)$ one can choose two separated intervals of length $p/6$ for $E_i$.

**Middle range ($1/4\le p\le3/4$).** The only maximizers are the translates of $A_{3,p}$.

**Large sets ($3/4<p<1$).** The maximizers are exactly the complements of the ordered three-block sets in the first case, with each block of measure $(1-p)/3$.

**Sharp ratio over all measures.** For $0<p<1$,
$$
 \frac{4p(1-p)}{B(A)}\le\frac{12}{5}. \tag{3}
$$
Equality holds exactly at $p=1/2$ for translates, up to null sets, of
$$
 A_{3,1/2}=[0,1/6)\cup[1/3,1/2)\cup[2/3,5/6).
$$

## Complementation and a maximizing example

For every shift,
$$
 m(A^c\cap(A^c+u))=1-2p+m(A\cap(A+u)).
$$
Thus $A$ maximizes $M$ at measure $p$ if and only if $A^c$ maximizes it at $1-p$. This proves (2) and reduces the classification to $p\le1/2$. Also $B(A^c)=B(A)$ and $A_{3,p}^c=p/3+A_{3,1-p}$.

As $u$ runs over $[1/4,3/4]$, the variable $3u$ runs over $[3/4,9/4]$. Modulo one, this covers the circle once and $[-L,L]$ once more. Thus the image law is a mixture of Haar measure with weight $2/3$ and the uniform law on $[-L,L]$ with weight $1/3$. Multiplication by three preserves Haar measure, so we can compute $M(A_{3,p})$ using a single arc of length $p$ and this image law. For $p\le 1/2$ its mean overlap under Haar shifts is $p^2$ and under the centered shifts it is
$$
 4\int_0^L(p-t)_+\,dt=2[p^2-(p-L)_+^2].
$$
The mixture gives the right side of (1). For the upper bound we encode each antipodal pair by a signed difference and keep track of the time for which that difference vanishes.

## Antipodal pairs and the endpoint condition

Work with $0<p\le 1/2$. Choose the density $K=d\nu/dm$ to equal $1$ at the two arc endpoints. Then $K(u+2L)=2-K(u)$. For $f=\mathbf 1_A$ set
$$
 s(x)=f(x)+f(x+2L),\qquad g(x)=f(x)-f(x+2L).
$$
Use ordinary length on $H=[0,2L)$. In $M=\iint_{\mathbb T^2} K(x-y)f(x)f(y)\,dx\,dy$, group the four pairings of $x,x+2L$ with $y,y+2L$ for $x,y\in H$. Their sum is
$$
 s(x)s(y)+(K(x-y)-1)g(x)g(y).
$$
Since $\int_H s=p$, the integral of the second term over $H^2$ is $Q=M(A)-p^2$.

Write $\beta=|\{x\in H:s(x)=2\}|$. The function $g$ takes values in $\{-1,0,1\}$ and $\int_H|g|=p-2\beta$. Let
$$
 v(t)=(g(t),g(t+L)),\qquad F(t)=\int_0^t v(u)\,du \quad (0\le t\le L).
$$
For $j=0,1,2$ let $T_j=|\{t\in[0,L):|v_1(t)|+|v_2(t)|=j\}|$. We have
$$
 T_0+T_1+T_2=L,\quad T_1+2T_2=p-2\beta,\quad
 2T_0+T_1=1/2-p+2\beta. \tag{4}
$$
These identities keep track of both complete stops and motion along one coordinate.

Within either quarter of $H$, the kernel $K(x-y)-1$ is $-1$ almost everywhere. Between $t$ and $L+u$ it is $\operatorname{sgn}(u-t)$. Splitting the cross integral at $u=t$ gives
$$
 \begin{aligned}
 Q&=-|F(L)|_2^2+
 2\int_0^L\!\int_0^L\operatorname{sgn}(u-t)v_1(t)v_2(u)\,dt\,du\\
 &=-|F(L)|_2^2+2\int_0^L\det(F,F')\,dt.
 \end{aligned}
$$
Since $F(0)=0$, the determinant integral is twice the signed area obtained by closing $F$ along its chord. The term $-|F(L)|_2^2$ depends on the freely varying endpoint.

Let $J(x_1,x_2)=(x_2,-x_1)$ be the **clockwise** quarter-turn. Set $c=(J-I)^{-1}F(L)$ and $\gamma=c+F$. Then $\det(c,F(L))=-|c|_2^2=-|F(L)|_2^2/2$, so the full endpoint penalty is included in the identity
$$
 \gamma(L)=J\gamma(0),\qquad Q=2D(\gamma),\qquad
 D(x)=\int_0^L\det(x,x')\,dt. \tag{5}
$$
Extending the formula for $v$ to the circle gives $v(t+L)=Jv(t)$, since $g(t+2L)=-g(t)$.

## A polygonal area bound with a rotating endpoint

For $0\le\theta\le1$ define a norm $N$ and its dual under the determinant pairing by
$$
 N(v)=(1-\theta)\|v\|_\infty+\theta\|v\|_1,\qquad
 \rho(x)=\max_{N(e)\le1}\det(x,e)
 =\max\left\{\|x\|_\infty,\frac{\|x\|_1}{1+\theta}\right\}.
$$
Indeed, the unit ball of $N$ is the convex hull of the four signed coordinate vectors and $(\pm1,\pm1)/(1+\theta)$ with independent signs. The polygon $P=\{\rho\le1\}$ is the square $[-1,1]^2$ with four right triangles of leg length $1-\theta$ removed at the corners. Its area is
$$
 S=4-2(1-\theta)^2.
$$

**Area lemma.** Let $w$ be a bounded nonnegative measurable function on $[0,L]$ and let $\ell=\int_0^L w$. Every absolutely continuous path with $x(L)=Jx(0)$ and $N(x')\le w$ almost everywhere satisfies
$$
 2D(x)\le\frac{4\ell^2}{3S}. \tag{6}
$$
If $\ell>0$ and equality holds, the path lies on the boundary of $bP$ with $b=2\ell/(3S)$. Its polar angle is nondecreasing with total advance $3\pi/2$.

**Proof.** Maximize $D$ over all such paths. Each admissible velocity determines its starting point by $x(0)=(J-I)^{-1}\int_0^L x'$. The paths are uniformly bounded and uniformly Lipschitz. Uniform limits preserve $N(x(t)-x(u))\le\int_u^t w$ for $u<t$, hence the derivative constraint by differentiation. Integration by parts gives
$$
 D(x)-D(y)=\int_0^L\det(x-y,x'+y')\,dt,
$$
because $\det(x(L),y(L))=\det(x(0),y(0))$. Thus $D$ is continuous under uniform convergence in this family. Compactness gives a maximizer $x$. It suffices to consider a positive maximum.

The one-sided variation from $x$ toward any admissible $y$ gives
$$
 2\int_0^L\det(x,y'-x')\,dt\le0.
$$
We can choose $y'=we$ with $e(t)$ the first of the finitely many listed vectors maximizing $\det(x(t),e)$. This choice is measurable, and the starting point formula enforces the endpoint condition. Since $\det(x,x')\le w\rho(x)$, the variation forces
$$
 \det(x,x')=w\rho(x)\quad\text{almost everywhere}. \tag{7}
$$

The function $\rho\circ x$ is constant. At a time $t$ of differentiability of $x$ and $\rho\circ x$ where (7) holds and $w(t)>0$, fix $e=x'(t)/w(t)$. The function $u\mapsto\rho(x(u))-\det(x(u),e)$ has minimum zero at $t$. Consequently $(\rho\circ x)'(t)=\det(x'(t),e)=0$. Where $w=0$, the same derivative vanishes almost everywhere by $x'=0$ and the Lipschitz property of $\rho$. Absolute continuity proves the assertion. Write $b>0$ for this constant.

The path lies on the boundary of $bP$ and stays away from the origin. Its polar angle admits an absolutely continuous lift $\varphi$ with $\varphi'=bw/|x|_2^2\ge0$. The net angle is congruent to $-\pi/2$ modulo $2\pi$, hence at least $3\pi/2$. The radial function $r_P$ has period $\pi/2$ and $\int_0^{2\pi}r_P^2=2S$. Therefore
$$
 b\ell=D(x)
 =b^2\int_{\varphi(0)}^{\varphi(L)} r_P(\alpha)^2\,d\alpha
 \ge \frac32 b^2 S .
$$
The change of variable follows by composing an antiderivative of $r_P^2$ with $\varphi$, so stops are allowed. This gives $b\le 2\ell/(3S)$ and proves (6). Any path attaining (6) with $\ell>0$ is itself a positive maximizer. Equality forces the stated scale and the smallest possible positive angle increment. This proof allows measurable velocities throughout. $\square$

## Inserting the measure constraint

For the velocity $v$ obtained from $A$, take $w=N(v)$. By (4),
$$
 \ell=T_1+(1+\theta)T_2
 =(1-\theta)L+\theta p-(1-\theta)T_0-2\theta\beta. \tag{8}
$$
For $0<p\le L$, use $\theta=1$. Then $S=4$ and $\ell=p-2\beta\le p$, giving $Q\le p^2/3$.

For $L\le p\le1/2$, put $d=1/2-p$ and choose $\theta=d/p$. This lies in $[0,1]$ and gives $(1-\theta)L+\theta p=pS/4$. By (5), (6) and (8),
$$
 Q\le\frac{4\ell^2}{3S}\le\frac{p^2 S}{12}
 =\frac1{24}-\frac{d^2}{3}
 =\frac{p(1-p)}6-\frac{d^2}6 . \tag{9}
$$
Adding $p^2$ in the two cases proves (1) by the three-arc construction.

For $0<p<L$, $p^2/3<p(1-p)/6$. For $L\le p\le1/2$, (9) and $B=2[p(1-p)-Q]$ give
$$
 B\ge\frac{5p(1-p)+d^2}{3}.
$$
Hence (3) is strict below half measure and, by complementation, above it. At $p=1/2$ the maximizing overlap is $7/24$, giving $B=5/12$ and ratio $12/5$.

## Recovering every maximizer

Suppose $0<p\le1/2$ and $M(A)=M_{\max}(p)$. Use $\theta=1$ for $p\le L$ and $\theta=(1/2-p)/p$ for $p>L$. Equality must hold in (6) and in the bound on $\ell$ used above. In each case $b=2\ell/(3S)=p/6$. The path follows the boundary of $bP$ counterclockwise through $3\pi/2$, with possible stops.

Extend $\gamma$ to the real line by $\gamma(t+L)=J\gamma(t)$. The pieces join by (5), and $\gamma'=v$ almost everywhere by the rotation rule for $v$. For a continuous lift of the polar angle, $\varphi(t+L)-\varphi(t)$ is continuous and takes values in $-\pi/2+2\pi\mathbb Z$. It is therefore $3\pi/2$ for every $t$. The path makes three circuits in one unit of time. We may start at any time $\tau$ by translating $A$ to $A-\tau$. The associated path is exactly $t\mapsto\gamma(\tau+t)$, since the velocity and the endpoint condition determine its initial point uniquely.

### The square and the ordered blocks, $0<p\le1/4$

For $\theta=1$ the area bound reads
$$
 \frac{p^2}{3}=2D(\gamma)\le\frac{(p-2\beta)^2}{3}\le\frac{p^2}{3}.
$$
Hence $\beta=0$, and the path lies on the boundary of the square $[-b,b]^2$ centered at the origin. Choose $\tau$ with $\gamma(\tau)=(-b,-b)$. Over the next time interval of length $L$ the path traverses the bottom, right and top sides in that order, ending at $(-b,b)$.

The angle is nondecreasing, so within this traversal the times at a given vertex form a point or an interval. The velocity vanishes almost everywhere on those times. In the interior of a side, every nonzero velocity must point forward along that side and have coordinates in $\{-1,0,1\}$. Thus the three successive nonzero directions are $(1,0),(0,1),(-1,0)$. Integrating the displacement along each side gives a moving time of $2b=p/3$ there. The remaining time $L-p$ consists of stops, which can occur on a side as well as at a vertex. No finiteness assumption on the set of stopping times is needed.

For $t\in[0,L)$ write $a_j=f(\tau+t+jL)$ for $j=0,1,2,3$. Since $\beta=0$ and $f(x)f(x+2L)$ has period $2L$, we have $a_0a_2=a_1a_3=0$ almost everywhere. The velocity $(a_0-a_2,a_1-a_3)$ then determines which of the four points belong to $A$.

| Velocity at $\tau+t$ | $(a_0,a_1,a_2,a_3)$ | Set of times $t$ |
|---|---|---|
| $(1,0)$ | $(1,0,0,0)$ | $E_1$ |
| $(0,1)$ | $(0,1,0,0)$ | $E_2$ |
| $(-1,0)$ | $(0,0,1,0)$ | $E_3$ |
| $(0,0)$ | $(0,0,0,0)$ | Remaining times |

In particular the fourth quarter is empty up to a null set. The other three give $A-\tau=E_1\cup(L+E_2)\cup(2L+E_3)$ almost everywhere. The order of traversal gives the two essential order inequalities in the theorem.

**Direct check within the three-block representation.** For this calculation only, assume $A$ has the displayed three-block form after translation, allowing arbitrary measurable $E_i\subset[0,L)$ of lengths $p_i$, with $p=\sum_i p_i\le L$. Put
$$
 V_{ij}=\int_{E_i}\int_{E_j}\mathbf 1_{\{t>u\}}\,du\,dt.
$$
Pairs within one quarter contribute zero. For adjacent quarters the displacement is $L+u-t$, so the kernel is $2$ for $u>t$ and $0$ for $u<t$. The tie set has product measure zero. Between the first and third quarters the displacement $2L+u-t$ always lies in $(L,3L)$. Counting both orientations gives
$$
 \begin{aligned}
 M(A)&=4\sum_{i<j}p_i p_j-4(V_{12}+V_{23}),\\
 \frac43p^2-M(A)&=2\sum_{i=1}^3(p_i-p/3)^2+4(V_{12}+V_{23}).
 \end{aligned} \tag{10}
$$
For positive lengths, $V_{ij}=0$ exactly when $\operatorname{ess\,sup}E_i\le\operatorname{ess\,inf}E_j$. If the order fails, a point between these essential bounds leaves positive measure of $E_i$ to its right and of $E_j$ to its left. Thus (10) proves sufficiency for every ordered triple of the prescribed lengths.

**The endpoint $p=L$.** Here (8) gives no penalty for $T_0$. Instead, the three moving times add up to $L$. The ordered sets fill $[0,L)$ almost everywhere and must be $E_i=[(i-1)L/3,iL/3)$ up to null sets. The three arcs start at $0,4L/3,8L/3$, which are $0,1/3,2/3$, and each has length $1/12$.

### The octagon, $1/4<p<1/2$

Here $0<\theta<1$. Both subtracted terms in (8) have positive coefficients, so equality in (9) forces $T_0=\beta=0$. Thus $w\ge1$ almost everywhere. By (7) the angle increases strictly and the vertices occupy zero time. On an axis-parallel side the moving coordinate has speed one. On a sloping side both coordinates have speed one in absolute value. The side displacements thus give a traversal time of $2b\theta=d/3$ on each axis-parallel side and $b(1-\theta)=(p-L)/3$ on each sloping side, where $d=1/2-p$.

A complete circuit takes $4[d+(p-L)]/3=1/3$. The first coordinate increases on one horizontal side and its two adjacent sloping sides, a single interval per circuit of length
$$
 \frac d3+\frac{2(p-L)}3=\frac p3.
$$
Because $\beta=0$, the set $A$ agrees almost everywhere with $\{g=1\}$. These three intervals give a translate of $A_{3,p}$.

### The diamond, $p=1/2$, and complements

Now suppose $p=1/2$ and $M(A)=M_{\max}(1/2)$. Then $\theta=0$ and equality in (9) gives $\ell=L$. By (8), $T_0=0$, while the coefficient of $\beta$ vanishes. Here $P$ is the diamond $\{|x_1|+|x_2|\le1\}$, $b=1/12$ and $w=1$ almost everywhere. The angle again increases strictly. Every side slopes, so both coordinates of the velocity have absolute value one almost everywhere. This forces $\beta=0$. Each side takes time $1/12$ and the first coordinate increases on two consecutive sides per circuit. Thus $A$ consists of three equally spaced arcs of length $1/6$ up to a null set. This proves the equality claim in (3).

For $1/2<p\le3/4$, complementation reduces equality to the three arcs at measure $1-p\in[1/4,1/2)$. Their complement is a translate of $A_{3,p}$. For $3/4<p<1$, the same bijection gives exactly the complements of ordered triples of total measure $1-p$. The computation for $A_{3,p}$ and the direct check (10) supply attainment in all cases.

## Relation to earlier work

**The three arcs.** Chistikov, Goulko, Kent and Paterson (2020) study a prescribed jump angle on a circle. Their [*Globe-hopping*, §2, Lemma 2.4 and equation (2.6)](https://pmc.ncbi.nlm.nih.gov/articles/PMC7428041/) already give the half-measure three-arc configuration for $q=3$ after rescaling. The configuration itself is therefore known. Here one set is tested against a continuous distribution of shifts, with mean retention probability $M(A)/p$ for a starting point uniform on $A$. The classification identifies exactly when the three arcs are forced and describes the additional maximizers at smaller measures and their complements.

**Dido's problem.** With endpoints and length prescribed, maximizing the signed area between a path and its chord is a classical problem in normed planes. [Breuillard (2014), §9.1, equation (40) in the preprint](https://arxiv.org/pdf/0704.0095v2#page=53) gives the maximal chord area as a two-branch formula in the $\ell^1$ case. [Duchin and Mooney (2014), Lemma 6 in the preprint](https://arxiv.org/pdf/1106.5276v2#page=7) describe maximizing paths by arcs of the isoperimetrix, the rotated polar of the norm ball. This is the geometry of $P$ above. For example, at half measure the change of coordinates $(X,Y)\mapsto((X+Y)/2,(Y-X)/2)$ sends the $\ell^\infty$ speed norm to $\ell^1$.

The circle problem supplies two further constraints. The chord displacement is free and carries the quadratic penalty in (5). Absorbing it into the initial point imposes a clockwise quarter-turn between endpoints, which fixes the minimum positive angular advance. The measure of $A$ also controls the time on which one or both coordinates vanish. The interpolation in (8) uses that information. In the square case, the order of the sides determines the order of the three blocks. The stops account for the gaps inside and between them. The proof of (6) is self-contained.

**Rearrangement and scope of the comparison.** [Christ and Iliopoulou (2022), Theorem 1.1](https://arxiv.org/pdf/1808.08368v2#page=2) compare a three-set convolution integral with centered arcs. Applied to $A,-A,[1/4,3/4]$, rearrangement centers the shift arc too. At half measure it gives $M\le3/8$, leaving a gap to $7/24$ for the prescribed shift law.

This comparison uses the primary passages previously checked for the half-measure problem. The geometric references use preprint numbering. The journal text of Duchin and Mooney was inaccessible in that check. Public-index coverage was limited to selected software documentation on GitHub, an indexed text for Hexagon and search results for Zenodo. The search did not exhaust the literature on the fixed-measure formula or its equality cases. Priority remains undetermined.
