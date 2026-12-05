# A three-arm bound for the free-group boundary defect at ratio one third

Unrefereed work in progress, 5 December 2026. The proof and examples have been independently checked on paper. They have not been verified in Lean. Priority is undetermined.

For a probability density $F$ on $[0,3]$, extend $F$ by zero and define the overlap of arms of lengths $b$ and $2-b$ by

$$
J_F(b)=\int_b^{1+2b}\min\{F(x),F(x+2-2b)\}\,dx,\qquad
Q(F)=\min_{0\le b\le1} J_F(b).
$$

In the free-group boundary problem with test-to-support radius ratio tending to $1/3$, the limiting full defect is the infimum of $2(1-Q(F))$ over these densities. The full defect takes the maximum of the range and unnormalized source defects. [One-third variational formula](05-free-group-boundary-full-i-defect-one-third-refined.md)

## The restricted minimum

Let $F_{\ast}$ distribute the masses $(7,6,7,5,2,6,7,6,7)/53$ uniformly on the nine successive intervals of width $1/3$. Set $C=(4/3,5/3)$ and $\theta=20/53$.

**Theorem.** Among probability densities satisfying $F=\lambda F_{\ast}+c$ almost everywhere outside $C$ for a single pair of real constants $\lambda,c$, the minimum of $2(1-Q(F))$ is $66/53$. The density on $C$ may be any nonnegative integrable function consistent with total mass one. The minimum is attained by $F_{\ast}$.

To see where $F_{\ast}$ attains its least overlap, split the integral at the translated interval endpoints for $b=j/6$ and weight each length by the smaller height. In order from $j=0$ to $6$, the values of $106J_{F_{\ast}}(j/6)$ are $(40,40,40,40,44,49,66)$. Between successive knots the order of the integration endpoints and the translated interval boundaries is fixed, so $J_{F_{\ast}}$ is affine there. Its contact set, where $J_{F_{\ast}}=\theta$, is exactly $[0,1/2]$.

For a probability measure $\mu$ on the arms, write $L_\mu(F)=\int J_F(b)\,d\mu(b)$. On a contact arm the two coordinates are at least one unit apart. At most one lies in $C$, where $F_{\ast}$ has height $6/53$, strictly below every outside height. If a coordinate in $C$ occurs, it is the unique smaller one. For $\mu$ supported on the contact set, counting appearances in the near and far positions gives, for almost every $x\in C$,

$$
k_b(x)=\mathbf1_{\{x\le1+2b\}}+\mathbf1_{\{x\ge2-b\}},\qquad
k_\mu(x)=\int k_b(x)\,d\mu(b).
$$

Use the three arms with weights $\mu_0=(31\delta_0+2\delta_{1/6}+20\delta_{1/3})/53$. On $C$ their counts are respectively $0,0,1$, so $k_{\mu_0}=\theta$. Their mean arm length is $7/53$, giving $\int(1+b)\,d\mu_0=3\theta$.

Write $F=\lambda F_{\ast}+c+\psi$ on $[0,3]$, with $\psi$ supported in $C$. For each coordinate pair choose the smaller side for $F_{\ast}$, taking the near side in a tie. The value of $F$ on that side bounds its minimum on the pair from above. Integrating this choice gives

$$
Q(F)\le L_{\mu_0}(F)
\le \lambda\theta+c\int(1+b)\,d\mu_0+\int_C k_{\mu_0}\psi
=\theta\int_0^3 F=\theta .
$$

The same selection works for either sign of $\lambda$. Equality at $F_{\ast}$ proves the theorem.

## What the two equal weights require

Suppose a **fixed** arm probability $\mu$ gives $L_\mu(F)\le\theta\int F$ at $F_{\ast}$ and for both signs of every sufficiently small bounded perturbation supported in $C$. The homogeneous form allows each perturbed density to be normalized to mass one. Since $J_{F_{\ast}}\ge\theta$, $\mu$ must be supported on the contact set. For $|t|\|\psi\|_\infty<6/53$ the smaller side in every pair meeting $C$ stays the same. The exact change under $F_{\ast}+t\psi$ is $t\int_C k_\mu\psi$. Testing both signs forces $k_\mu=\theta$ almost everywhere in $C$.

On the open interval $C$ the distributional derivative of $k_\mu$ is the difference of two pushforward measures,

$$
Dk_\mu=\big[(b\mapsto2-b)_\#\mu-(b\mapsto1+2b)_\#\mu\big]\big|_C .
$$

The right endpoint of the exceptional cell $[76/48,77/48)$ in the seven-arm bound is $77/48$. The atom of $Dk_\mu$ there must vanish. Each map has a single preimage there, so $\mu(\{19/48\})=\mu(\{29/96\})$, including the case where both masses are zero. This condition concerns one measure tested against arbitrary variations within the band. The minimum in $Q(F)$ can choose an arm separately for each density.

**Cell averages.** If the perturbations are constant on each cell $I_j=[j/48,(j+1)/48)$ in $C$, the proof tests only the cell averages of $k_\mu$. For example, take

$$
\widetilde\mu=
\frac{501\delta_0+27\delta_{1/6}+256\delta_{1/3}
      +32\delta_{59/192}+16\delta_{3/8}+16\delta_{19/48}}{848}.
$$

It is supported on the contact set and has mean $7/53$. In $C$, the count changes by $+16/848$ at $77/48$, by $-32/848$ at the midpoint $155/96$, and by $+16/848$ at $78/48$. Thus $k_{\widetilde\mu}-\theta$ is $1/53$ on the first half of $I_{77}$, $-1/53$ on the second half, and zero elsewhere in $C$. Every cell average is correct. The same proof works for the cellwise perturbations even though the masses at $19/48$ and $29/96$ are $1/53$ and zero. The off-grid arm $59/192$ supplies the middle jump. If the arms themselves also lie on the $1/48$ grid, all jumps lie on grid boundaries. Correct averages then force constancy throughout $C$ and zero mass at $19/48$, whose partner is off that grid.

## A four-interval test of the three-arm bound

Let $E=[0,1/3)\cup[2/3,1)\cup[2,7/3)\cup[8/3,3)$ and set $F=(3/4)\mathbf1_E$. The shifts for the three arms of $\mu_0$ are $2,5/3,4/3$. Their common lengths in $E$ are $2/3,0,1/3$, so their overlaps are $1/2,0,1/4$. Consequently

$$
L_{\mu_0}(F)=\frac{31/2+20/4}{53}=\frac{41}{106}>\theta=\frac{40}{106}.
$$

This disproves the three-arm inequality on all densities. For the example itself, $J_F(1/6)=0$ gives $Q(F)=0$ and defect $2$. The unrestricted infimum is at most $66/53$ by $F_{\ast}$. Its exact value remains open.
