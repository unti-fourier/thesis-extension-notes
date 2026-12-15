# Ordered trimming for three consecutive quarter-circle blocks

*Work in progress. The trimming bound and its sharpness example have been independently checked on paper. This note has not been peer reviewed or verified in Lean. Priority is undetermined.*

Two cuts can restore order while keeping a guaranteed mass in each block. For atomless measures the cuts can also equalize the three masses. The common mass may then exceed the guarantee. With atoms, equality of the masses can require reducing an atom's weight.

## Setting and result

Let $L=1/4$ and $I=[0,L)$. Place finite nonnegative Borel measures $\mu_1,\mu_2,\mu_3$ on three consecutive quarters of $\mathbb R/\mathbb Z$ by $T_i(t)=(i-1)L+t$. Put $\lambda=\sum_i(T_i)_*\mu_i$, $p_i=\mu_i(I)$ and $p=\sum_i p_i$. Use the periodic kernel $K$ equal to $2$ on $(L,3L)$, $1$ at $L,3L$, and $0$ elsewhere in $[0,1)$. Define
$$
 M=\iint K(x-y)\,d\lambda(x)\,d\lambda(y),\qquad
 \delta=\frac43p^2-M,\qquad q=\left(\frac p3-\sqrt{\frac{7\delta}{12}}\right)_+ .
$$
For sets, take $\mu_i$ to be length restricted to a measurable subset of $I$. In that case changing the two endpoint values of $K$ has no effect. With atoms those values are part of the hypothesis. Here $z_+=\max(z,0)$. The reference value $4p^2/3$ belongs to this three-block calculation. We assume the representation throughout and make no claim that arbitrary near-maximizers on the circle have it.

**Theorem.** The deficit $\delta$ is nonnegative. Two cuts partition $I$ into three successive intervals $J_1,J_2,J_3$, with each cut point in $I$ assigned once and empty pieces allowed, such that $\mu_i(J_i)\ge q$ for every $i$. Thus the total mass removed is at most
$$
 p-3q=\min\left\{p,\frac{\sqrt{21}}2\sqrt\delta\right\}. \tag{1}
$$

- For arbitrary measures, one can choose submeasures $\nu_i\le\mu_i|_{J_i}$ of mass exactly $q$ each. Allowing partial removal of atoms, the coefficient $\sqrt{21}/2$ in (1) is sharp for producing **equal** ordered masses.
- If all three measures are atomless, the cuts themselves can be chosen so that all three restrictions have the same mass $r\ge q$. To retain exactly $q$ in each block one can then take further Borel restrictions.

Order here refers to local coordinates. For $i=1,2$ it requires $(\nu_i\otimes\nu_{i+1})\{(t,v):t\ge v\}=0$. The cost in (1) counts discarded mass before any renormalization. The total mass can decrease.

## The deficit and two simultaneous cuts

Write $V_{ij}$ and $D_{ij}$ for the masses of $t>v$ and $t=v$ under $\mu_i\otimes\mu_j$. For adjacent blocks the displacement $d=L+v-t$ gives
$$
 K(d)+K(-d)=4\mathbf 1_{\{t<v\}}+2\mathbf 1_{\{t=v\}}.
$$
For positive masses the integral of this sum against $\mu_i\otimes\mu_j$, divided by $4p_ip_j$, is the usual Mann–Whitney effect with half weight on ties, as in [Brunner and Konietschke (2024), §2.1](https://arxiv.org/pdf/2409.05038#page=3). The first and third blocks always contribute $4p_1p_3$ together, and each within-block contribution is zero. Hence, writing $B=2\sum_i(p_i-p/3)^2$,
$$
 \delta=B+4(V_{12}+V_{23})+2(D_{12}+D_{23}).
 \tag{2}
$$
In particular $H_{ij}=V_{ij}+D_{ij}$ satisfies $2(H_{12}+H_{23})\le\delta-B$.

If $q=0$, any such partition meets the lower bound, and the zero submeasures realize the target. An empty block implies $B\ge 3(p/3)^2$ and hence $q=0$. If $\delta=0$ and $p>0$, all masses are equal and both adjacent products give zero mass to $t\ge v$. The essential upper endpoint of each earlier measure is at most the essential lower endpoint of the next. Otherwise a point between them would give a positive rectangle of reversed pairs. At a common endpoint of an adjacent pair at most one of the two measures has an atom. Cut between each such pair of supports, assigning a contact point to the side with an atom if present. If the two cuts coincide, the middle measure is concentrated there and takes that point alone.

Suppose now $\delta>0$ and $q>0$. Put $r_i=p_i-q$ and $R=\sum_i r_i$. Since $\sum_i(p_i-p/3)=0$, we have $3(p_i-p/3)^2\le B\le\delta$, so $r_i>0$. For $j=1,3$, let $k$ be the index outside $\{2,j\}$. Cauchy–Schwarz gives
$$
 R^2\le\frac73\left(\frac34(r_2+r_j)^2+r_k^2\right)
       \le\frac73\left(\sum_i r_i^2+r_2r_j\right).
$$
The last step uses $(r_2-r_j)^2\ge0$. As $R=3\sqrt{7\delta/12}$,
$$
 B+2r_2r_j=2\left(\sum_i r_i^2+r_2r_j\right)-\frac23R^2
 \ge\frac4{21}R^2=\delta .
$$
Thus $H_{12}+H_{23}\le r_2\min(r_1,r_3)$.

Extend the measures by zero at $L$. Let $a$ be the first point with $\mu_1([0,a])\ge q$ and $b$ the last point with $\mu_3([b,L])\ge q$. Continuity of measures along monotone sequences gives $\mu_1([0,a))\le q$ and $\mu_3((b,L])\le q$. It follows that $\mu_1([a,L])\ge r_1$ and $\mu_3([0,b])\ge r_3$. Counting the two rectangles of reversed or tied pairs gives
$$
 H_{12}\ge r_1\mu_2([0,a]),\qquad
 H_{23}\ge r_3\mu_2([b,L]).
$$
Their sum implies $\mu_2([0,a])+\mu_2([b,L])\le r_2<p_2$. If $a\ge b$, these sets would cover $I$. Therefore $a<b$ and the **same** middle interval $(a,b)$ retains at least $q$. Take $[0,a]$ and $[b,L)$ on the outside. The middle retains neither endpoint.

For a retained measure $\sigma_i$ of mass $s_i\ge q>0$, the submeasure $(q/s_i)\sigma_i$ realizes $q$ and preserves order. If $s_i=q$, simply keep the whole piece. When $s_i>q$ one may instead retain a prefix up to the first point where its mass reaches $q$ and keep only the required fraction of the atom at that point, if any. This uses at most one partially retained atom per block. Partial reweighting is standard in probability trimming. See [Álvarez-Esteban et al. (2011), Definition 1.1 and Proposition 2.1](https://www.numdam.org/item/10.1214/09-AIHP354.pdf#page=3). By (2) the trimmed triple has zero deficit at its **new** total mass.

## Equal cuts for atomless measures

Existence of an equitable interval division in prescribed order follows from [Bhaskar, Sricharan and Vaish (2024), Corollaries 1–2](https://arxiv.org/pdf/2412.13340#page=9). Rescale $I$ to the unit interval, adding the missing endpoint with zero mass. Use the **absolute** masses of the assigned intervals. They depend continuously on the cuts and vanish on empty pieces, even for singular atomless measures. Normalizing each input separately would equate fractions instead. See also [Segal-Halevi and Sziklai (2017 preprint), Lemmas 6.1–6.3 and §6.3](https://arxiv.org/pdf/1703.08928v3#page=12) for the comparison with the smallest assigned value and the distinction between relative and absolute values in the absolutely continuous setting.

Here is a direct three-measure proof. Add $\varepsilon>0$ times uniform probability on $I$ to each outer measure. For $0\le t\le\min(p_1,p_3)+\varepsilon$, choose the left prefix and right suffix of perturbed mass $t$. Their inner endpoints $a(t),b(t)$ vary continuously because the perturbed cumulative functions are continuous and strictly increasing. With $F_2(x)=\mu_2([0,x])$, the continuous function
$$
 [F_2(b(t))-F_2(a(t))]_+-t
$$
is nonnegative at zero and negative at the upper endpoint, where at least one outer piece fills $I$. At a positive root the cuts are ordered, and a zero root uses $a=0,b=L$. Taking a convergent subsequence of cut pairs as $\varepsilon\downarrow0$ gives equal masses for the original measures by continuity. Endpoints are null.

Let $a',b'$ be these equalizing cuts, with common mass $r$. If $r<q$, both outer masses have strictly decreased from the partition in the theorem. Writing $a,b$ for the original cuts, monotonicity forces $a'<a$ and $b'>b$. The middle piece now contains the previous middle piece of mass at least $q$, a contradiction. Thus $p-3r\le p-3q$. A further restriction to a prefix of each assigned interval realizes any prescribed mass up to $r$ by continuity.

For a set $A=E_1\cup(L+E_2)\cup(2L+E_3)$, $E_i\subset I$, keep $E_i\cap J_i$ in local coordinates. The resulting subset has length $3r\le L$, since the retained local pieces are disjoint. Its overlap is $4(3r)^2/3$ by (2). This gives equality at the retained length and does not construct a new set of the original length.

**Why the prescribed value can require more cuts.** Take length measure on three separated successive intervals in $I$ of lengths $u,u+h,u$, where $0<h<u$ and $3u+h<L$. Then $\delta=4h^2/3$ and $q=u-(\sqrt7-1)h/3\in(0,u)$. Two cuts inside the middle interval can retain $u$ in all three blocks. To retain exactly $q$ on both outside pieces, each cut must lie in its respective outer interval, leaving all $u+h$ in the middle.

## Atoms and sharpness

If only Borel restrictions are allowed, put one atom in each block at strictly increasing local coordinates with masses $m-h,m,m+h$, where $0<h<m$. Then $\delta=4h^2$. No positive common mass is possible, so equality costs $3m$ even as $h\downarrow0$. The bound for order alone still holds. Allowing partial removal gives a common mass $m-h$ in this example.

For sharpness with partial removal, take $a<c<b<d$ in $I$, $h>0$, $u\ge0$, and set
$$
 \mu_1=u\delta_a+6h\delta_c,\qquad
 \mu_2=6h\delta_c+u\delta_b,\qquad
 \mu_3=(u+9h)\delta_d .
$$
Here $\delta_x$ denotes a unit point mass. We have $B=12h^2$, no reversals, and a single tie of product mass $36h^2$. Hence $\delta=84h^2$ and $q=u$. At least one of the first two blocks must lose its entire atom at $c$. The common mass is at most $u$, attained by leaving $u$ at each of $a,b,d$. The least removal is $21h=(\sqrt{21}/2)\sqrt\delta$. This example establishes sharpness in the class allowing atoms. We do not determine a best coefficient within the atomless class or for restoring order alone.
