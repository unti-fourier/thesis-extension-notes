# Two transport problems for a fixed Borel dual at radius ratio one third

Consider the limiting free-group boundary problem when the test radius divided by the support radius tends to $1/3$. For the full $I$-defect, which takes the maximum of the range and unnormalized source defects, a nine-interval probability density gives least overlap $\theta=20/53$. A fixed Borel dual at this threshold would bound the average overlap of every probability density by $\theta$. The central arm and the reflected pairs together fill the capacity at heights 2 and 5. Heights 6 and 7 each require a transport with prescribed marginals. Their edge measures agree in interval coordinates, and their marginal requirements differ.

## The overlap and the arm law

Give $X=[0,3]$ Lebesgue measure. For an arm $b\in[0,1]$ put $D_b=[b,1+2b]$ and $T_bx=x+2-2b$. A fixed Borel dual is one Borel probability measure $\mu$ on $[0,1]$ satisfying

$$
L_\mu(F):=\int_{[0,1]}\int_{D_b}\min\{F(x),F(T_bx)\}\,dx\,d\mu(b)
\le \theta\int_X F\,dx
\qquad\text{for every nonnegative }F\in L^1(X).
\tag{1}
$$

Let $H$ take the successive heights $(7,6,7,5,2,6,7,6,7)$ on nine intervals of width $1/3$. The density $3H/53$ has mass one. For every fixed dual at $\theta$, equality at $H$ gives a representation by reflected pairs. With $a=33/53$ it takes the form

$$
\begin{aligned}
\mu &= a\delta_0+w\delta_{1/3}+u_\#\Pi+v_\#\Pi,\\
u(s)&=(2-s)/6,\qquad v(s)=(1+s)/3=1-2u(s),\\
P&=\Pi((0,1/2]),\qquad w+2P=\theta,\qquad
S=\int_{(0,1/2]}s\,d\Pi(s)=2/53 .
\end{aligned}
\tag{2}
$$

Here $w\ge0$ and $\Pi$ is a finite nonnegative Borel measure on $(0,1/2]$. Each pushforward in (2) has mass $P$. An endpoint allocation splits each edge's mass between its two endpoints. For a dual satisfying (1), a measurable allocation exists with load at most $\theta\,dx$. Equation (2) gives $\int b\,d\mu=(w+2P)/3+S/6=7/53$. Since the total edge mass is $\int(1+b)\,d\mu=3\theta$, the load equals $\theta\,dx$. Equality at $H$ forces each unequal-height edge to send its entire mass to its lower endpoint, almost everywhere. The companion note proves these contact and allocation statements. [Residual cuts and the central atom](05-free-group-boundary-one-third-central-atom.md)

## The criterion

Fix $w,\Pi$ satisfying (2). Use $z=3x$, $I=(0,1)$ and bands $B_j=j+I$ for $0\le j\le8$. Edge mass and length are both multiplied by three, so the capacity density is still $\theta$. For $r\in\{1/2,1,2\}$ set $A_r(t)=\Pi\{s:t<rs\}$. Write $c=2\theta-a=7/53$ and $\delta=a-\theta=13/53$.

For every bounded Borel test function $\varphi$, define the edge measure $K$ on $I^2$ by

$$
\int\varphi\,dK
=w\int_I\varphi(t,t)\,dt+
\int_{(0,1/2]}
\left(\int_0^{1-s}\varphi(t,t+s)\,dt+
      \int_{2s}^1\varphi(t,t-2s)\,dt\right)d\Pi(s).
\tag{3}
$$

The two coordinates label the left and right endpoints. Their marginal densities and the total edge mass are

$$
d_L(t)=\theta-A_1(1-t)-A_2(t),\qquad
d_R(t)=\theta-A_1(t)-A_2(1-t),\qquad
K(I^2)=w+2P-3S=14/53 .
$$

**Theorem.** The arm law (2) satisfies (1) if and only if, for each $h\in\{6,7\}$, there is a measure $0\le\gamma_h\le K$ on $I^2$ with the indicated marginal densities.

| Height $h$ | Left marginal $\alpha_h(t)$ | Right marginal $\beta_h(t)$ | Mass of $\gamma_h$ |
|---|---|---|---:|
| 6 | $c-A_1(t)-A_1(1-t)$ | $A_2(t)-A_{1/2}(t)$ | $3/53$ |
| 7 | $c$ | $\delta-A_1(t)-A_2(1-t)$ | $7/53$ |

The measure $\gamma_h$ records the part of the edge mass assigned to the left. The load actually received on the right from these edges has density $d_R-\beta_h$. The two heights represent disjoint sets of physical edges, so each $\gamma_h$ can use its own full copy of $K$. A threshold dual therefore exists exactly when some **single** choice of $w,\Pi$ in (2) meets both prescriptions.

## Proof by endpoint allocation

Intersecting each translated starting interval with the bands of the same height gives the equal-height edges below. The coordinate $t$ measures the distance from the left end of the starting band.

| Arm | Starting interval in $z$ | Translation | Equal-height edges and allowed starting coordinate $t$ |
|---|---|---|---|
| $0$ | $[0,3]$ | $+6$ | $B_0\to B_6$, $B_1\to B_7$, $B_2\to B_8$, all $t\in I$ |
| $1/3$ | $[1,5]$ | $+4$ | $B_1\to B_5$, $B_2\to B_6$, all $t\in I$ |
| $u(s)$ | $[1-s/2,5-s]$ | $+(4+s)$ | The same two band pairs, $0<t<1-s$ |
| $v(s)$ | $[1+s,5+2s]$ | $+(4-2s)$ | The same two band pairs, $2s<t<1$ |

For each fixed arm the boundary points have zero length. Fubini's theorem therefore permits the endpoint conventions in the table for arbitrary $\Pi$, including atomic measures. The positive-arm edges of equal height give exactly (3) on $B_1\to B_5$ at height 6 and on $B_2\to B_6$ at height 7.

**Heights 2 and 5.** Almost every $z\in B_3\cup B_4$ is a starting point of the central arm. For each $s$ it is also a starting point of $v(s)$. When $z<5-s$ there is one more edge starting there on $u(s)$. When $z>5-s$ there is instead an edge ending there on $v(s)$, distinct from the edge starting there. Each opposite endpoint has height 6 or 7. Arm $0$ has both endpoints outside these bands. The central arm contributes $w$ and the reflected pairs contribute $\int 2\,d\Pi=2P$. On **each** of the two bands the forced load is $w+2P=\theta$ almost everywhere.

**Height 7.** The outer bands $B_0,B_8$ receive their entire load $\theta$ from arm $0$. This leaves $\delta=a-\theta$ from that arm at each corresponding point of $B_6,B_2$. The positive equal-height edges must deliver exactly $c=\theta-\delta$ to each inner band. Thus $\alpha_7=c$ and $\beta_7=d_R-c$.

**Height 6.** The forced loads come from edges whose other endpoint has height 7. They have the following densities at height 6.

| Receiving point | Height-7 endpoint and condition | Forced load density |
|---|---|---|
| $1+t$ | $5+t+s$ if $t>1-s$ | $A_1(1-t)$ |
| $7+t$ | $3+t-s$ if $t<s$ | $A_1(t)$ |
| $5+t$ | $1+t-s$ if $s/2<t<s$, $1+t+2s$ if $t>1-2s$, and $9+t-2s$ if $t<2s$ | $f(t)=A_1(t)-A_{1/2}(t)+A_2(1-t)+A_2(t)$ |

In the last row the lower cutoff $s/2$ comes from the lower endpoint of the starting interval for $u(s)$. The upper cutoff $2s$ for the outgoing edge comes from the upper endpoint of the starting interval for $v(s)$. Every translation has Jacobian one.

Arm $0$ must deliver $\theta-A_1(t)$ at $7+t$ and its remaining mass $\delta+A_1(t)$ at $1+t$. After also accounting for the forced load $A_1(1-t)$ at $1+t$, the positive equal-height edges must deliver $\alpha_6=c-A_1(t)-A_1(1-t)$ there. At $5+t$ they must deliver $\theta-f(t)$. Consequently $\beta_6=d_R-(\theta-f)=A_2-A_{1/2}$. For the three values of $r$ used above, $rs\le1$ gives $\int_I A_r(t)\,dt=rS$. In particular the two prescribed marginals at height 6 each have mass $c-2S=3S/2=3/53$. The forced load at this height integrates to $13/53$. Adding the equal-height edges gives total loads $13/53+a+14/53=3\theta$ at height 6 and $2a+14/53=4\theta$ at height 7.

These counts prove necessity by pushing forward the mass assigned to the left at each height. For sufficiency, take a Borel version of $d\gamma_h/dK$ with values in $[0,1]$ and pull it back to the corresponding physical edges as their left share. Give the remaining share to the right. Restore the arm-$0$ allocations above and assign unequal-height edges to their lower endpoints. Nonnegativity of $\alpha_6$ gives $0\le A_1(t)\le c<\theta$ almost everywhere, so the prescribed arm-$0$ shares are feasible. The resulting load is exactly $\theta\,dz$ on all nine bands. On each edge the minimum of the two endpoint values is bounded above by their allocated weighted average. Integrating and returning to $x$ gives (1) for every nonnegative $F\in L^1(X)$.

Equivalently, for each height the two marginal densities must be nonnegative and all Borel $U,V\subset I$ must satisfy

$$
\int_U\alpha_h(t)\,dt-\int_V\beta_h(t)\,dt
\le K\bigl(U\times(I\setminus V)\bigr).
\tag{4}
$$

Necessity follows from $\gamma_h\le K$. Conversely, since the marginal totals agree, $U=I$ gives $\beta_h\,dt\le d_R\,dt$. Applying (4) to both complements yields $K(U\times V)\le\int_U\alpha_h+\int_V(d_R-\beta_h)$. These are precisely the endpoint capacity cuts on two copies of $I$. The measurable allocation criterion and equality of total capacity with $K(I^2)$ give the required marginals.

## A single displacement separating the two heights

Take $\Pi=(6/53)\delta_{1/3}$ and $w=8/53$. The reflected pair of arms is $(5/18,4/9)$. The two moving branches of (3) act on $(0,2/3)$ and $(2/3,1)$ and together give the rotation $t\mapsto t+1/3\bmod 1$ almost everywhere. Both marginals of $K$ have density $(8+6)/53=2c$, so $\gamma_7=K/2$ realizes the height-7 transport.

At height 6, $\alpha_6$ takes successive values $1/53,7/53,1/53$ on the three intervals of length $1/3$, and $\beta_6=(6/53)\mathbf1_{(1/6,2/3)}$ almost everywhere. The function $\psi(t)=\sin(6\pi t)$ takes equal values at both ends of every edge of $K$. Every measure dominated by $K$ must therefore give the same $\psi$-integral in both marginals. The prescribed marginals give

$$
\int_I\psi\,\alpha_6\,dt=0,\qquad
\int_I\psi\,\beta_6\,dt
=\frac6{53}\frac{\cos(\pi)-\cos(4\pi)}{6\pi}
=-\frac{2}{53\pi}.
$$

This rules out the specified arm law at height 6 even though it realizes height 7. For a general Borel $\Pi$, different displacements can fail to preserve this period. Whether some arm law realizes both transports, and hence gives a fixed Borel dual at $20/53$, remains open.

Unrefereed work in progress. The reduction and the example were independently checked on paper. Lean verification is outstanding. Priority is undetermined.
