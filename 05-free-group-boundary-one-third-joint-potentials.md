# Joint transport potentials and quadratic moment tests at radius ratio one third

For the free-group boundary full $I$-defect (range and unnormalized source), consider the limiting problem at test-to-support radius ratio $1/3$. A fixed Borel dual at overlap $\theta=20/53$ is a probability measure $\mu$ on the arms $b\in[0,1]$ satisfying

$$
\int_{[0,1]}\int_b^{1+2b}\min\{F(x),F(x+2-2b)\}\,dx\,d\mu(b)
\le \theta\int_0^3 F(x)\,dx
$$

for every nonnegative $F\in L^1([0,3])$. We give a necessary and sufficient condition for excluding all such laws with four continuous marginal potentials. An explicit arm law passes every test in which both right potentials have degree at most two, even when the left potentials are arbitrary continuous functions.

## Two transports with one arm law

Contact with the nine-interval density leaves two prescribed transports, at heights 6 and 7. The arm law has the form $\mu=(33/53)\delta_0+w\delta_{1/3}+u_\#\Pi+v_\#\Pi$, where $u(s)=(2-s)/6$, $v(s)=(1+s)/3$ and $\Pi$ is a positive measure on $(0,1/2]$. The contact and transport reductions are proved in the companion notes. [Contact arms and the central atom](05-free-group-boundary-one-third-central-atom.md) · [Two transport problems](05-free-group-boundary-one-third-two-transport-problems.md)

Multiply edge and marginal masses by 53. The candidate laws are now parametrized by all nonnegative measures $m$ on $D=[0,1/2]$ with

$$
m=53\Pi+\tfrac{53w}{2}\delta_0,\qquad m(D)=10,\qquad \int_D s\,dm(s)=2 .
$$

The atom at displacement $s=0$ represents the central arm $b=1/3$. The fixed mass $33/53$ at arm $b=0$ is already included in the marginal formulas below.

On $I=[0,1]$, let $K_m$ be the sum of the images of $dt\,dm(s)$ along the two edges $(t,t+s)$ for $0\le t\le1-s$ and $(t,t-2s)$ for $2s\le t\le1$. Both edges count at $s=0$, giving diagonal density $2m(\{0\})$. At $s=1/2$ the second edge has zero length. Opening or closing the $t$-intervals has no effect, even for atomic $m$, since their endpoints have zero length for each fixed $s$. Thus $K_m(I^2)=\int_D(2-3s)\,dm=14$.

Write $A_r(t)=m\{s:t<rs\}$. A threshold dual exists exactly when a single $m$ admits two measures $0\le\gamma_h\le K_m$, each with left marginal $\alpha_h(t)\,dt$ and right marginal $\beta_h(t)\,dt$ as follows.

| Height $h$ | $\alpha_h(t)$ | $\beta_h(t)$ |
|---|---|---|
| 6 | $7-A_1(t)-A_1(1-t)$ | $A_2(t)-A_{1/2}(t)$ |
| 7 | $7$ | $13-A_1(t)-A_2(1-t)$ |

Here $\gamma_h$ records the edge mass allocated to the left, so $\beta_h\,dt$ is the right marginal of that same mass. Each height has its own copy of $K_m$.

## A convex-envelope criterion

Choose continuous real functions $f_h,g_h$ on $I$, acting on the left and right respectively. For a single displacement define

$$
B_s(f,g)=\int_0^{1-s}[f(t)-g(t+s)]_+\,dt+
          \int_{2s}^1[f(t)-g(t-2s)]_+\,dt,\qquad [z]_+=\max(z,0).
$$

The largest integral of $f_h(t)-g_h(y)$ over $0\le\gamma_h\le K_m$ is $\int_D B_s(f_h,g_h)\,dm$. Restricting $K_m$ to edges with positive difference attains it. Subtract these two capacities from the sum of the prescribed marginal integrals $\sum_h\int_I(f_h\alpha_h-g_h\beta_h)\,dt$. By Fubini the difference is $C+\int_D G\,dm$, with the following Lebesgue integrals in $t$.

$$
\begin{aligned}
C={}&7\int_I(f_6+f_7)-13\int_I g_7,\\
G(s)={}&-\int_0^s f_6-\int_{1-s}^1 f_6-\int_{s/2}^{2s}g_6
         +\int_0^s g_7+\int_{1-2s}^1g_7\\
       &-B_s(f_6,g_6)-B_s(f_7,g_7).
\end{aligned}
$$

**Criterion.** A threshold dual fails to exist if and only if there are four such potentials and an affine function $a_0+a_1s$ satisfying

$$
a_0+a_1s\le G(s)\quad\text{for every }s\in[0,1/2],
\qquad C+10a_0+2a_1>0.
$$

For **fixed** potentials, the minimum of $C+\int_D G\,dm$ is $C+10(\operatorname{co}_{-}G)(1/5)$, where $\operatorname{co}_{-}G$ is the greatest convex minorant of $G$. Indeed, $m/10$ is a probability law of mean $1/5$. Its minimum expectation of $G$ is the lower boundary of the convex hull of the graph at that mean. The mean is interior, so a supporting line exists. At most two contact displacements, which may include either endpoint of $D$, attain this minimum. This two-point conclusion applies only after the potentials have been fixed. The simultaneous marginal problem still ranges over all Borel arm laws.

To prove the converse direction of the criterion, consider all triples $(m,\gamma_6,\gamma_7)$ with the two moment constraints and $0\le\gamma_h\le K_m$. They form a weak-star compact convex set. Indeed, the masses are uniformly bounded. Testing $K_m$ against a continuous function gives an integral against $m$ of a continuous function of $s$, including at both endpoints. Testing a tail $A_r$ against a continuous function likewise gives a primitive evaluated at $rs$ or $1-rs$. Thus the marginal maps are weak-star continuous and the domination constraints are closed. If the compact convex set of residuals

$$
\bigl(\alpha_h\,dt-(\gamma_h)_L,\;(\gamma_h)_R-\beta_h\,dt\bigr)_{h=6,7}
$$

omits zero, strict separation gives four continuous potentials whose residual integral has a positive minimum. Minimizing first over the two edge measures and then over $m$ gives the convex-envelope formula above and hence the required affine minorant. Conversely, a positive minimum excludes every triple with the prescribed marginals.

## An arm law that passes all right quadratic tests

Use the same $m$ at both heights. Take $m=(14/3)\delta_0+M$, where $dM(s)=128s^2\,ds$ on $(0,1/2]$ and $M$ vanishes elsewhere. Its moments $M_j=\int s^j\,dM$ for $j=0,1,2,3$ are $16/3,2,4/5,1/3$. This gives $w=28/159$ and diagonal capacity density $W=28/3$. Start each $\gamma_h$ on the diagonal with density $\alpha_h$. Moving mass from the diagonal to an edge with the same initial point preserves the entire left marginal.

- **Height 7.** Use one sixth of every $+s$ edge. The actual density taken from the diagonal at $t$ is $r_7(t)=M((0,1-t))/6\le M_0/6=8/9$. The inequality is strict for $t>1/2$. Leave $7-r_7(t)$ on the diagonal. The first and second right moments each increase by $(M_1-M_2)/6=1/5$.
- **Height 6.** Set $\lambda=13/204$. Use fraction $2\lambda$ of each $+s$ edge with $0<t<(1-s)/2$, and fraction $3\lambda$ of each $-2s$ edge with $(1+2s)/2<t<1$. These starting intervals lie on opposite sides of $1/2$ and within their respective edge domains. The removed density is at most $3\lambda M_0=52/51<5/3\le\alpha_6(t)\le7<W$. Both fractions are at most one, so the resulting measure respects the edge capacity.

The prescribed moments follow by integrating $t^j$ over the tail intervals in the marginal table. For the constructed right moments, integrate $(t+\Delta)^j-t^j$ over the transferred edges with displacement $\Delta$. At height 6 the changes for $j=1,2$ are $\lambda(-2M_1+5M_2)=0$ and $\lambda(-4M_1+12M_2-13M_3/2)=-13/360$, respectively.

| Height | Initial diagonal moments for $1,t,t^2$ | Constructed right moments | Prescribed right moments |
|---|---|---|---|
| 6 | $(3,3/2,41/45)$ | $(3,3/2,7/8)$ | $(3,3/2,7/8)$ |
| 7 | $(7,7/2,7/3)$ | $(7,37/10,38/15)$ | $(7,37/10,38/15)$ |

These two measures realize every continuous left test and every right polynomial test of degree at most two. A strict separator therefore needs at least one right potential outside that class. The constructed height-7 right density is $7+[A_1(1-t)-A_1(t)]/6$. Its limit as $t\downarrow0$ is $55/9$, while the prescribed density tends to $23/3$. The discrepancy holds on an interval of positive length. Whether another allocation for this law, or any Borel arm law, realizes all four marginals remains open.

Unrefereed work in progress. The proofs and rational moment calculations have been independently checked on paper. Lean verification is outstanding. Priority is undetermined.
