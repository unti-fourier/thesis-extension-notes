# Measurable endpoint loads and a five-arm counterexample at radius ratio one third

In the free-group boundary problem at test-to-support radius ratio $1/3$, one proposed upper bound on overlap uses a fixed probability $\mu$ on five arm positions. We give an explicit probability density whose $\mu$-average exceeds $20/53$ by $3/28196$. Two of the five individual overlaps are strictly below $20/53$.

## An endpoint allocation and its cut condition

Give $X=[0,3]$ Lebesgue measure. An arm $b\in[0,1]$ joins $x\in D_b=[b,1+2b]$ to $T_bx=x+2-2b\in Y_b=[2-b,3]$. For a fixed finite arm distribution $\mu$ and a nonnegative $F\in L^1(X)$, set

$$
J_F(b)=\int_{D_b}\min\{F(x),F(T_bx)\}\,dx,\qquad
L_\mu(F)=\sum_b\mu_bJ_F(b).
$$

**Cut criterion.** The bound $L_\mu(F)\le C\int_X F$ holds for every such $F$ if and only if every Lebesgue measurable $A\subset X$ satisfies

$$
\sum_b\mu_b\,|D_b\cap A\cap T_b^{-1}A|\le C|A|.
$$

These conditions are also equivalent to the existence of a single measurable allocation with endpoint load at most $C$ almost everywhere. Write $s_b(x)\in[0,1]$ for the share assigned to $x$ and give the rest to $T_bx$. The load at $z$ is

$$
c_s(z)=\sum_b\mu_b\left[
\mathbf1_{D_b}(z)s_b(z)+\mathbf1_{Y_b}(z)(1-s_b(T_b^{-1}z))\right],
$$

where each summand is evaluated only on its indicated interval.

For the cut criterion, test indicators in one direction and integrate the indicators of $\{F>t\}$ over $t\ge0$ in the other. For the load criterion, translation has Jacobian one, so $\int_X F c_s$ integrates the convex combinations of the two endpoint values. Assigning each pair to its smaller endpoint gives $L_\mu(F)=\min_s\int_X F c_s$. Thus a common allocation suffices.

For necessity, the product of the intervals $0\le s_b\le1$ in $L^\infty(D_b)$ is weak-star compact and convex. For each $F$, the functional $\int_X F(c_s-C)$ is continuous and affine in $s$, since its coefficient on arm $b$ is $\mu_b(F-F\circ T_b)|_{D_b}\in L^1(D_b)$. If some finite list of tests had no common allocation satisfying them, its compact convex image would be disjoint from the closed negative orthant. Strict separation gives a nonnegative linear combination of the tests whose minimum over allocations is positive, contradicting the bound for that combined test. Compactness now gives one allocation for all tests. Testing $\mathbf1_{\{c_s>C\}}$ yields $c_s\le C$ almost everywhere. In particular, the supremum over probability densities equals both the supremum of the cut ratios over $|A|>0$ and the attained minimum of $\|c_s\|_\infty$ over allocations.

## Where the five arms exceed capacity

Let $\alpha=\sqrt[3]{2}$, $u_1=\alpha/4$, $u_2=\alpha^2/6$ and $v_i=1-2u_i$. The proposed weights are

$$
\mu_0=33/53,\qquad \mu_{u_i}=\mu_{v_i}=p_i,\qquad
p_1+p_2=10/53,\qquad p_1u_1+p_2u_2=3/53.
$$

Both weights $p_i$ are positive since $u_2<3/10<u_1$. Write $\theta=20/53$. Every allocation has total load $\sum_b\mu_b(1+b)=60/53=3\theta$, so a feasible allocation at $\theta$ would have $c_s=\theta$ almost everywhere.

Let $H$ have heights $(7,6,7,5,2,6,7,6,7)$ on the nine successive intervals of length $1/3$ in $X$. Its integral is $53/3$, and $J_H(b)=20/3$ throughout $[0,1/2]$. Indeed, summing the smaller heights gives $6J_H(j/6)=40$ for $j=0,1,2,3$. Between successive knots the endpoints of $D_b$ and the breakpoints of $H(x)$ and $H(T_bx)$ retain their order, so the integral is affine there. All five arms belong to this interval. Hence $\int Hc_s=L_\mu(H)$ at a feasible allocation. Each positive-weight arm must then assign its whole share to the lower endpoint whenever the two heights differ.

Take $0<t<1/30$, $x=1/3+t$ and $y=x+2$. Both have height 6. Put $d_i=2(1/3-u_i)$. The bounds $1/30<d_1<d_2<1/6$ follow from $\alpha<19/15$ and $1/4<u_2<u_1$. The incoming endpoints at $y$ are

| Arm | Predecessor of $y$ | Height there | Share assigned to $y$ |
|---|---|---:|---:|
| $u_i$ | $1+t-d_i\in(2/3,1)$ | 7 | 1 |
| $v_i$ | $1+t+2d_i\in(1,5/3)$ | 5 or 2 | 0 |

The two $u_i$ arms therefore place $p_1+p_2$ at $y$. Arm $0$ distributes its entire weight between $x$ and $y$. Translations preserve null sets, so for almost every $t$ the two loads satisfy the contradiction

$$
\frac{40}{53}=c_s(x)+c_s(y)\ \ge\ \mu_0+p_1+p_2=\frac{43}{53}.
$$

## An explicit probability density

Put $W=(1/3,11/30)$, $E=W\cup(W+2)$ and $F=(15/266)(H+\mathbf1_E)$. This has mass one since $|E|=1/15$. Before normalization, raising the heights on $E$ adds $1/30$ to the overlap on arm $0$, where both endpoints rise together. On $u_i$, the same increment comes from raising $y$ to height 7. Raising $x$ leaves the minimum at 6 because $T_{u_i}x=5/3+t+d_i\in(5/3,2)$. On $v_i$, the predecessor of $y$ stays lower, and $x<v_i$ is outside the domain. None of the five arms lands in $W$ or starts in $W+2$. Consequently

$$
J_F(0)=J_F(u_i)=\frac{201}{532},\qquad
J_F(v_i)=\frac{200}{532}<\frac{20}{53},\qquad
L_\mu(F)=\frac{43\cdot201+10\cdot200}{53\cdot532}
=\frac{20}{53}+\frac{3}{28196}.
$$

The earlier 97-cell test had maximum $20/53$ over densities constant on each cell. It left $(1/3,2/3)$ and $(7/3,8/3)$ as single cells, so it could not vary the heights on the proper subintervals $W$ and $W+2$. The weighted average rules out this particular $\mu$, while the worst-arm overlap of $F$ is at most $200/532$. The existence of another fixed finite dual and the unrestricted variational value remain open. [Odd denominators and the original five-arm test](05-free-group-boundary-one-third-odd-denominators.md)

Unrefereed work in progress. The arguments were independently checked on paper. Lean verification is outstanding. Priority is undetermined.
