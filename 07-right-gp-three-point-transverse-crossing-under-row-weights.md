# A transverse crossing for the three-point right $G_p$ constant under row weights

Give each of three points a positive weight $h_i$, shared by both partition tests. Write $D(p,h)$ for the three-singleton value and $B(p,h)$ for the largest two-block value, allowing all three choices of the singleton. Put $M=\max_i h_i$, $m=\min_i h_i$ and $R=M/m$.

**Theorem.** If $R^4<K=9248/9225$, the equation $D(p,h)=B(p,h)$ has exactly one solution on $1\le p\le4/3$, at $1<P=P(h)<4/3$. Three singletons dominate strictly below $P$, and two blocks dominate strictly above $P$ up to and including $4/3$. The crossing is locally Lipschitz in the logarithms of the row weights. For example, $h=(2001/2000,1,1)$ satisfies the hypothesis. At the separate endpoint $p=2$, both values equal $M$ for every positive $h$. The ordering for perturbed weights on $4/3<p<2$ remains open here.

**Status.** Unrefereed work in progress. The result has been independently checked in writing. It is unverified in Lean, and priority is unconfirmed.

## The coefficient and the two partition values

Let $\pi$ be the diagonal representation of $A=\mathbb C^3$ on $H=H_1\oplus H_2\oplus H_3$, where the $H_i$ are arbitrary nonzero complex Hilbert spaces. Write $S=\mathcal B(H)$, $N=\pi(A)'$, and let $\mathcal V$ be the bounded $N$-bimodule maps $S\to S$ vanishing on $N$, with the operator norm. These are the coefficients for $a\mapsto[x\mapsto\pi(a)x-x\pi(a)]$. The trace pairing $\langle x\otimes t,T\rangle=\operatorname{Tr}(tT(x))$ gives the predual quotient and right action

$$
 E=(S\widehat\otimes_{\rm proj}S_1(H))/\mathcal V_\perp,
 \qquad [x\otimes t]a=[x\otimes t\pi(a)],
$$

where $S_1(H)$ is the trace class and $\mathcal V_\perp$ is the preannihilator. For finite $n\ge3$ the full constant $\mathcal C_n(p,h)$ is the supremum of $(\sum_{\ell=1}^n\|\xi a_\ell\|^p)^{1/p}$ over $\xi\in E$ with $\|\xi\|\le1$ and positive $a_\ell\in A$ with $\sum_\ell a_\ell\le h$ pointwise. Every term uses the same $\xi$.

A partition $\mathcal P$ tests $a_I=h e_I$, where $e_I$ is the indicator of $I$. Write $T_{\mathcal P}$ for its supremum. Fill unused mass into the last coefficient. Its old value is the new one times a positive contraction, so this can only increase its right-product norm. Assign each point $i$ independently to part $\ell$ with probability $a_\ell(i)/h_i$. For fixed $\xi$ the tuple of right products is the mean of the corresponding partition tuples. Convexity therefore reduces the supremum to partitions.

The bimodule identities on rank-one corners force a scalar multiplier on each off-diagonal block, and every diagonal block vanishes. Compressing between one unit direction per input and output summand bounds the norm by the scalar $M_3$ Schur multiplier norm. Embedding one unit vector per summand gives the reverse bound. Thus even unequal or infinite multiplicities give the same constants. For each block $I$ let $Z_I$ retain the rows in $I$ of a zero-diagonal symbol $Z$. Require $\max_{\|Y\|\le1}\|Z_I\circ Y\|\le1$ for each $I$. For a common contraction $X\in M_3$ and unit vector $\eta\in\mathbb C^3$, set $v=(Z\circ X)\eta$ and $x_I(h)=\sum_{i\in I}h_i^2|v_i|^2$, where $\circ$ denotes entrywise multiplication. The dual right product multiplies output rows. For $1\le p<2$ and $s=p/(2-p)$ this gives

$$
 T_{\mathcal P}(p,h)^{2s}=\max_{Z,X,\eta}\sum_{I\in\mathcal P}x_I(h)^s .
 \tag{1}
$$

Indeed the squared output with dual weights $w_I\ge0$ is $\sum_I w_I^2x_I(h)$. Maximizing under $\|w\|_q=1$, $1/p+1/q=1$, gives (1) by Hölder duality. At $p=1$ take every $w_I=1$. At $p=2$ the squared weights sum to one and $x_I(h)\le M^2$. An off-diagonal matrix unit in a row of weight $M$ attains $M$ in every partition. The one-block norm is at most $M$ by contractivity, and the same test attains it for every $p$. Hence $\mathcal C_n=\max(D,B)$, and at $p=2$ this equals $D=B=M$.

## The crossing and its movement

Write $T_2=B$, $T_3=D$ and $F_j(s,h)=T_j(p,h)^{2s}$. We use the unit-weight estimates from the companion WIP *A unique crossing for the three-point right $G_p$ constant*. At $s=1$ the values are $F_3(1,\mathbf1)=16/9$ and $F_2(1,\mathbf1)=\lambda<8/5$. For every singleton-partition test, $\sum_i x_i(\mathbf1)^2\le C=41/36$. One two-block test gives $(4/5,32/45)$ simultaneously. Here $\lambda$ is the unique real root of $121L^3-290L^2+201L-64$.

For the moment bound, the sorted singleton coordinates satisfy $1\ge a\ge b\ge e\ge0$, $a+b+e\le16/9$, $a+b\le4/3$ and $9a+4(b+e)\le11$. On this polytope $a^2+b^2+e^2$ has maximum $41/36$ at $(1,1/3,1/6)$. For the pair witness, take $X=2J/3-I_3$, $J_{ij}=1$, $\eta=(\sqrt2,\sqrt2,1)^t/\sqrt5$, and the symbol with rows $(0,1,1/\sqrt2)$, $(1,0,1/\sqrt2)$ and $(1,1,0)$. Its top two rows factor through the unit columns $e_2,e_1,(e_1+e_2)/\sqrt2$ of $\mathbb C^2$. The squared output norms of the top pair and the bottom row are the stated values.

The mean of the two witness coordinates is $d=34/45$. Since $m^2x_I(\mathbf1)\le x_I(h)\le M^2x_I(\mathbf1)$, convexity gives $F_2(s,h)\ge2(m^2d)^s$, while $F_3(2,h)\le M^4C$. Now $K=2d^2/C$. At $s=1$, $R^2<10/9$ gives $R^2\lambda<16/9$, so $F_3>F_2$. At $s=2$, equivalently $p=4/3$, the moment bounds give $F_3<F_2$. The compact test sets in (1) give continuity and hence an interior equality.

Set $G(p,h)=\log(D(p,h)/B(p,h))$, $c=\log(K/R^4)>0$ and $L_j(s)=(F_j(s,h)/2)^{1/s}$. Each admissible pair gives an ordinary two-point power mean, so their maximum $L_2(s)$ is nondecreasing. The moment and witness bounds give $L_3(2)/L_2(s)\le e^{-c/2}$. For $1\le p<u\le4/3$, set $\theta=(4/u-3)/(4/p-3)$. Hölder interpolation on three points, each of mass $1/2$, gives $L_3(u/(2-u))\le L_3(s)^\theta L_3(2)^{1-\theta}$. Since $2G=\log L_3-\log L_2$, it follows that $G(u,h)\le\theta G(p,h)-(1-\theta)c/4$, including the endpoint $\theta=0$. Taking an equality $P$ at either end gives the signed bound

$$
 \operatorname{sgn}(P-p)\,G(p,h)
 \ge \frac{c\,|p-P|}{p(4-3P)}
 \qquad (1\le p\le4/3,\ p\ne P).
 \tag{2}
$$

This proves uniqueness. For another admissible weight $\tilde h$, put $Q=P(\tilde h)$ and $b_i=\log(\tilde h_i/h_i)$. Each log partition value changes by an amount in $[\min b_i,\max b_i]$, by (1). Thus $|G(p,\tilde h)-G(p,h)|\le\operatorname{osc}b=\max b_i-\min b_i$. Evaluating (2) at $Q$ gives $|Q-P|\le Q(4-3P)\operatorname{osc}b/c$, also valid when $Q=P$. On any neighborhood where $c\ge c_*>0$, this is at most $4\operatorname{osc}b/(3c_*)$. Common rescaling leaves $P$ unchanged.

## Fixed tests and reoptimized values

Call a test active if it attains its partition-type maximum at $P$. Set $s=P/(2-P)$, $r=2/s>1$ and $F=F_2=F_3$ at the crossing. For each active test let $\nu_I=x_I(h)^s/F$ and $H(\nu)=-\sum_I\nu_I\log\nu_I$, using $0\log0=0$. Every active triple satisfies $\sum_I\nu_I^r\le M^4C/F^r\le 2^{1-r}e^{-c}$. Concavity of the logarithm gives $H(\nu)\ge\log2+c/(r-1)$. Every active pair has $H(\nu)\le\log2$. The triple therefore has three positive coordinates. The pair has both coordinates positive since $F/M^{2s}\ge2(d/R^2)^s\ge2(d/R^2)^2>C>1$, while each squared output is at most $M^2$.

For fixed squared outputs put $\ell(p)=(2s)^{-1}\log\sum_I x_I(h)^s$, with $s=p/(2-p)$ now varying. Differentiation gives $\ell'(P)=-H(\nu)/P^2$. The same entropy applies to a fixed active vector of the actual quotient. Indeed, put $y_I=\|\xi h e_I\|$ and choose contractions $U_I\in\mathcal V$ with $\langle\xi h e_I,U_I\rangle=y_I$. Take nonnegative unit $\ell^q$ weights $w$ attaining $\|y\|_P$, with $q=P/(P-1)$. The map $x\mapsto\sum_I w_I\pi(h e_I)U_I(x)$ pairs with $\xi$ to $T=B(P,h)=D(P,h)$, and the adjoint partition map bounds its norm by $T$. At a scalar matrix and unit input attaining this norm, $T^2=\sum w_I^2x_I(h)\le(\sum x_I(h)^s)^{1/s}\le T^2$. Hölder equality yields $y_I^P/T^P=w_I^q=\nu_I$. Hold any active triple and any active pair fixed as $p$ varies. Both test values are real analytic near $P$, and their difference has a simple zero there. Their log slopes satisfy

$$
 \ell'_3(P)-\ell'_2(P)\le-\frac{c}{P(4-3P)}<0 .
 \tag{3}
$$

For the optimized values, let $a_j,b_j$ be the minimum and maximum entropies among active tests of type $j$. Compactness gives $(\log T_j)'_+=-a_j/P^2$ and $(\log T_j)'_-=-b_j/P^2$. To see this, bound each difference quotient using optimizers at its two endpoints and use continuity of $x^s\log x$ at zero. Both one-sided derivatives of $G$ at $P$ are at most $-c/[P(4-3P)]$. The full constant follows $D$ on the left and $B$ on the right, so its log derivative jumps upward by $(b_3-a_2)/P^2\ge c/[P(4-3P)]$. Each optimized partition value is differentiable at $P$ exactly when $a_j=b_j$ for that type. For the difference $G$ the criterion is $b_3-a_3=b_2-a_2$. Whether these within-type entropy spreads vanish or agree remains unresolved.
