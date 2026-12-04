# A two-cut formula for cyclic products with a common diagonal

*Unreviewed work in progress. The formula and uniqueness proof have been independently checked in writing for all integers $d,m\ge2$. They have not been verified in Lean. Priority remains undetermined.*

Let $d,m\ge2$ be integers. Write $C_r=\mathbb Z/r\mathbb Z$, $K=C_d\times C_{dm}$, $o=(0,0)$, and $n=d^2m$. Take as generators all nonzero elements of the two coordinate axes and of the diagonal subgroup $\{(i,mi):i\in C_d\}$. Write $S$ for their union and $\ell$ for word length from $o$. With counting measure, define
$$
 V_s(y)=\sum_{x\in K}|y(x)-y(x-s)|,\qquad
 B_s=2-\frac{V_s(\ell)}n,\qquad J(y)=-\sum_{x\in K}\ell(x)y(x).
$$
The coefficient $H(K,S)$ is the maximum of $J(y)$ over real functions with $\sum_x y(x)=0$ and $V_s(y)\le B_s$ for every $s\in S$. An earlier note defines $H$ and proves additivity for coordinate generating sets. [Definition and coordinate-product formula, in Japanese](https://github.com/unti-fourier/thesis-extension-notes/blob/d3a9dc176cc41eede1c43e4d559b3f83f2ad5095/04-finite-cayley-h-products-and-generators.md)

**Theorem.** For every $d,m\ge2$,
$$
 H(K,S)=\frac{(2d-1)\big[(d^2-d+1)(dm^2-2m)+(2d-1)\big]}{d^4m^2}.
$$
Put $L=\langle m\rangle\le C_{dm}$, $D=C_d\times L$, $h_E=\mathbf{1}_E-(|E|/n)\mathbf{1}$, and $h_o=h_{\{o\}}$. The unique maximizer among all feasible real functions is
$$
 y_*=u h_o+v h_D,\qquad
 u=1-\frac{dm+d-3}{d^2m},\qquad v=\frac{d(m-1)-2}{d^4m}.
$$
For $d=2$ and $d=3$ the value reduces to $9(2m^2-2m+1)/(16m^2)$ and $5(21m^2-14m+5)/(81m^2)$, respectively. Only $(d,m)=(2,2)$ gives $v=0$. There $y_*=(5/8)h_o$ and $H=45/64$. At $(3,2)$ both cuts occur, with $y_*=(2/3)h_o+(1/162)h_D$ and $H=305/324$.

## The directional budgets

Set $a=(1,0)$, $z=(0,m)$ and $b=a+z$. Partition the directions into
$$
 A=(\langle a\rangle\cup\langle b\rangle)\setminus\{o\},\qquad
 Z=\langle z\rangle\setminus\{o\},\qquad T=\{(0,k):k\notin L\}.
$$
In $D$, write $(i,j)$ for $ia+jb=(i+j,mj)$. Its points of length at most one form the union $R$ of the lines $i=0$, $j=0$ and $i+j=0$. The remaining set $W=D\setminus R$ has $(d-1)(d-2)$ points of length two. For each coset $h\ne L$ of $L$ in $C_{dm}$, the outer block $D_h=C_d\times h$ has length one on $P_h=\{0\}\times h$ and length two elsewhere. Two coordinate steps suffice in every case. The numbers of length-one points in $K$ and $D$ are $dm+2d-3$ and $3(d-1)$, so the respective mean lengths are
$$
 \mu=\frac{(2d-1)(dm-1)}{d^2m},\qquad M=\frac{(d-1)(2d-1)}{d^2}.
$$

Each $s\in A\cup Z$ belongs to exactly one of the three defining lines, say $U$. Then $R\cap(R+s)$ consists of $U$ and two further points. For $s=(k,0)$ in grid coordinates they are $(0,k)$ and $(k,-k)$. Permuting $i,j,-i-j$ gives the other lines. The two points are distinct for every nonzero $k$, including elements of order two and nonunits modulo composite $d$. Since $|R|=3d-2$ and $\ell|_D=2-\mathbf{1}_R-\mathbf{1}_{\{o\}}$, the nested indicators give internal variation $2+2(|R|-d-2)=4d-6$.

In each outer block an $A$-shift changes length at $2d$ points and a $Z$-shift preserves length. A $T$-shift changes length on leaving $D$ exactly at $o$ and the $2(d-1)$ points of $A$. Its inverse counts the changes on entry. Steps between outer blocks preserve length. The variations per direction in $A,Z,T$ are therefore $2(dm+d-3),\,4d-6,\,4d-2$, respectively. Denote the corresponding budgets by $B_A,B_Z,B_T$.

The cut $h_o$ has variation $2$ in every direction. A shift by $t\in T$ takes $D$ to a disjoint coset, so $h_D$ has variation $2d^2$ on $T$ and zero elsewhere. Because the cuts are nested, their differences on an edge have the same sign whenever both are nonzero. Thus the equations $2u=B_A$ and $2u+2d^2v=B_T$ give the nonnegative coefficients in the theorem. The inner vertical budget has slack $B_Z-B_A=2d(m-1)/n>0$. This proves feasibility, and $J(y_*)=u\mu+vd^2(\mu-M)$ gives the displayed value.

## A single flow certificate

Assign an undirected edge of difference $s$ the capacity $c_s$ given by
$$
 c_A=\frac{2d-1}{2d^2},\qquad c_Z=0,\qquad c_T=\frac{2d-1}{d^3m}.
$$
Set $\lambda_s=c_s/2$. In $\sum_s\lambda_s V_s(y)$ each undirected edge occurs in both orientations. When $s=-s$, both terms belong to the same $V_s$, one at each endpoint. Hence a flow of magnitude at most $c_s$ on each edge and divergence $\mu-\ell$ gives, by summing outflow minus inflow against a feasible $y$,
$$
 J(y)=\sum_{x\in K}(\mu-\ell(x))y(x)\le\sum_{s\in S}\lambda_s V_s(y)\le\sum_{s\in S}\lambda_s B_s.
$$

Inside $D$, use only $A$-edges. They join distinct grid points in the same row or column. The table gives the amount on each such edge with the specified endpoints.

| From | To | Flow per edge |
|---|---|---:|
| $o$ | $A$ | $c_A$ |
| $A$ | $W$ | $\sigma=(2d-2)/(2d^2)$ |
| $A$ | $Z$ | $\tau=(2d-3)/(2d^2)$ |
| $Z$ | $W$ | $\omega=(d+1)/(2d^2)$ |

Each $A$ vertex sends to $d-2$ vertices of $W$ and one of $Z$. Each $Z$ vertex receives from two in $A$ and sends to $2(d-2)$ in $W$. Each $W$ vertex receives from two in $A$ and two in $Z$. Thus the internal divergences are
$$
\begin{aligned}
 o &: 2(d-1)c_A=M, & A &: (d-2)\sigma+\tau-c_A=M-1,\\
 Z &: 2(d-2)\omega-2\tau=M-1, & W &: -2(\sigma+\omega)=M-2.
\end{aligned}
$$
At $d=2$, $W$ is empty. Only $o\to A$ and $A\to Z$ occur, with flows $3/8$ and $1/8$. At $d=3$, each of the two points in $W$ receives flow from two $Z$ vertices along $A$-edges. The vertical $Z$-edges themselves have zero capacity.

For each $x\in D$ and $t\in T$, send $c_T$ from $x$ to $x+t$. Each point of $D$ sends $|T|c_T=\mu-M$, and each outer point receives $dc_T$ from the $d$ points of $D$ with its first coordinate. In each $D_h$, send $\rho=1/(2d)$ on each $A$-edge from $P_h$ to $D_h\setminus P_h$. Give all remaining edges zero flow. A point in $P_h$ sends along $2(d-1)$ such edges, and a point of $D_h\setminus P_h$ receives along two. Their total divergences are $2(d-1)\rho-dc_T=\mu-1$ and $-2\rho-dc_T=\mu-2$. This gives $\mu-\ell$ everywhere. All flows meet their capacities. Since $|A|c_A=M$ and $|T|c_T=\mu-M$, the dual cost is $\sum_s\lambda_s B_s=u\mu+vd^2(\mu-M)=J(y_*)$.

## Equality for arbitrary feasible functions

Equality forces both endpoints of any edge carrying strictly less than its capacity in absolute value to have the same value. On a positive saturated edge the value cannot increase along the flow. Every direction of positive weight must attain its budget.

Inside $D\setminus\{o\}$, all existing $A$-edges have strict slack. For $d>2$ this follows from $\sigma,\tau,\omega<c_A$. For $d=2$ the only such edges join $a,b$ to $z$. The grid with its origin removed is connected because one can reach $(1,1)$ by changing one coordinate at a time while keeping the other nonzero. Thus $y$ is constant on $D\setminus\{o\}$.

Each outer block is connected by $A$-edges because $a,b$ generate $D$. Their flows are at most $\rho<c_A$. For two distinct outer cosets $h,h'$, pick $p\in h$ and $p'\in h'$. The edge from $(0,p)$ to $(0,p')$ has difference in $T$, positive capacity and zero flow. Hence $y$ has a single value on the whole exterior. At $m=2$ there is only one outer block. This argument uses the cosets of $L$ directly for all $d,m$, including those with common factors.

The saturated flows from $o$ to $A$ and from $D\setminus\{o\}$ to the exterior order the values on $\{o\},D\setminus\{o\},K\setminus D$ from greatest to least, with equality allowed. Their successive differences $u',v'$ and the zero-sum condition give $y=u'h_o+v'h_D$. The positive weights on $A$ and $T$ force $2u'=B_A$ and $2u'+2d^2v'=B_T$. These determine $y_*$ uniquely, including when $B_A=B_T$ at $(d,m)=(2,2)$.
