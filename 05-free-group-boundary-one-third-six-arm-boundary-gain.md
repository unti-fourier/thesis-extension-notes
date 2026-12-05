# A six-arm overlap test at radius ratio one third

One probability density gives mean overlap strictly above $20/53$ for every member of the six-arm family below. The density is independent of the parameter $\tau$, and the excess is exactly $3(1-30\tau)/1060$ for $0<\tau<1/30$.

In the one-third variational problem for the free-group boundary, a fixed arm probability $\mu$ would certify an upper bound of $20/53$ on the minimum overlap if $L_\mu(F)\le 20/53$ for every probability density $F$ on $[0,3]$, extended by zero. Here $L_\mu$ averages the individual arm overlaps.

$$
J_F(b)=\int_b^{1+2b}\min\{F(x),F(x+2-2b)\}\,dx,\qquad
L_\mu(F)=\int_{[0,1]}J_F(b)\,d\mu(b).
$$

The arm-pair constraints come from the variational problem for the maximum of the range and unnormalized source defects. [Finite-arm duals at radius ratio one third](05-free-group-boundary-one-third-finite-arm-duals.md)

## The six arms and the fixed density

Throughout, $0<\tau<1/30$. Set $h=2/27$, $\ell=1/3=9h/2$ and

$$
s_1=(1-\tau)h,\qquad s_2=(2+\tau)h,\qquad
u_i=\ell-s_i/2,\qquad v_i=\ell+s_i=1-2u_i .
$$

The six distinct positions are $0,\ell,u_1,v_1,u_2,v_2$. Their measure is

$$
\mu_\tau=\frac{33\delta_0+8\delta_\ell+
3(\delta_{u_1}+\delta_{v_1}+\delta_{u_2}+\delta_{v_2})}{53}.
$$

The weights sum to one. To recover them from the arm-pair constraints, write $W/53$ for the central mass and $P_i/53$ for the mass at each end of pair $i$. Then $W+2(P_1+P_2)=20$. Since $u_i+v_i=2\ell+s_i/2$, the first moment $53\int b\,d\mu_\tau=7$ gives $(1-\tau)P_1+(2+\tau)P_2=9$. Requiring the same weights throughout this family gives $P_1=P_2=3$ and $W=8$.

Let $B$ be the union of five half-open intervals of equal length. Form $E$ from four translated copies of $B$.

$$
B=\bigcup_{j=0}^{4}[jh,jh+h/2),\qquad
A=B\cup(2\ell+B),\qquad E=A\cup(2+A).
$$

The last interval of $B$ ends at $\ell$. All four copies of $B$ are disjoint in $[0,3)$, so $|B|=5h/2=5/27$ and $|E|=10h=20/27$. Our probability density is $F=\mathbf1_E/(10h)$.

## Counting the overlaps and the losses

For the indicator $\mathbf1_E$, arm $0$ pairs all of $A$ with $2+A$ and contributes $2|B|$. For each positive arm, $2-2b>1$ and $A\subset[0,1)$, so the contributing pairs are exactly those with $x,x-2b\in A$. These points satisfy $2b\le x<1$ and hence the integration constraint $b\le x\le1+2b$. Since $2b>\ell$, the smaller point lies in $B$ and the larger one in $2\ell+B$. With $C(t)=|B\cap(B+t)|=C(-t)$, arm $\ell$ contributes $|B|$, and arms $u_i,v_i$ contribute $C(s_i),C(2s_i)$.

For a shift $t$, the loss of overlap splits into a boundary length $b_t$ and an interior length $d_t$.

$$
b_t=|B\cap[0,t)|,\qquad
d_t=\int_t^\ell\mathbf1_B(x)(1-\mathbf1_B(x-t))\,dx,\qquad
|B|-C(t)=b_t+d_t .
$$

For each shift in the table, write $t/h=k+e$ with integer $k$ and $|e|<1/2$. Each translated interval meets only the interval $k$ positions ahead, if it exists. Thus $C(t)/h=(5-k)(1/2-|e|)$. The first $k$ intervals contribute $k/2$ to $b_t/h$, and the next contributes $\max(e,0)$.

| Shift $t$ | $t/h$ | $C(t)/h$ | $b_t/h$ | $d_t/h$ |
|---|---|---:|---:|---:|
| $s_1$ | $1-\tau$ | $2-4\tau$ | $1/2$ | $4\tau$ |
| $2s_1$ | $2-2\tau$ | $3/2-6\tau$ | $1$ | $6\tau$ |
| $s_2$ | $2+\tau$ | $3/2-3\tau$ | $1+\tau$ | $2\tau$ |
| $2s_2$ | $4+2\tau$ | $1/2-2\tau$ | $2+2\tau$ | $0$ |

Summing over these four shifts gives $\sum_t C(t)/h=11/2-15\tau$. Adding the arms at $0$ and $\ell$ gives the direct check

$$
53L_{\mu_\tau}(\mathbf1_E)/h
=33\cdot5+8\cdot(5/2)+3(11/2-15\tau)=403/2-45\tau .
$$

The last two columns give the boundary gain $G$ and the interior loss $D$ separately. Substituting $C(t)=|B|-b_t-d_t$ into the weighted sum gives $53L_{\mu_\tau}(\mathbf1_E)-20|E|=G-D$, where

$$
G=6|B|-3\sum_t b_t=h(3/2-9\tau),\qquad
D=3\sum_t d_t=36h\tau .
$$

Dividing by $53|E|$ yields

$$
L_{\mu_\tau}(F)-\frac{20}{53}
=\frac{G-D}{53\cdot10h}
=\frac{3(1-30\tau)}{1060}>0 .
$$

For irrational $\tau$ in the stated interval the shift ratio $(2+\tau)/(1-\tau)$ is also irrational, so this family includes such examples. The general case of irrational shift ratios and the unrestricted variational value remain open.

Unrefereed work in progress, 5 December 2026. The proof and both counts were independently checked on paper. They have not been verified in Lean. Priority is undetermined.
