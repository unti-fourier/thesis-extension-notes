# Sharp trimming for eight linearly ordered blocks

**Work in progress.** The proof and the equality example have been independently checked on paper. This note has not been peer reviewed or verified in Lean. Priority remains unconfirmed.

## 1. A bound from seven adjacent comparisons

For eight measures on the real line, seven adjacent inversion probabilities control how much mass must be deleted to put all eight measures in order. We prove that the square of the minimum deletion is at most $39/2$ times the sum of those probabilities when each measure has mass one. An explicit family attains equality.

Let $\mu_1,\ldots,\mu_8$ be atomless nonnegative Borel measures on $\mathbb R$ of equal mass $m\in(0,\infty)$. Singular continuous measures are allowed. Put $P_i=\mu_i/m$ and take independent $X_i$ with laws $P_i$. In probability units let $T$ be the maximum retained mass, $R$ the minimum deleted mass and $E$ the sum of adjacent inversion probabilities. We use the following definitions.

$$
\begin{aligned}
T&=\max_{-\infty=c_0\le c_1\le\cdots\le c_8=+\infty}
   \sum_{i=1}^8 P_i([c_{i-1},c_i)),\\
R&=8-T,\qquad
E=\sum_{i=1}^7\Pr(X_i>X_{i+1})
\end{aligned}
$$

For each block $i$ the cut interval $[c_{i-1},c_i)$ specifies the part to keep. The cuts lie in the extended real line. Repeated cuts and empty surviving pieces are allowed. The same ordered cuts govern all blocks, so the surviving pieces must remain in order even across an empty block. Their masses may differ. There is no comparison between blocks 8 and 1. Atomlessness makes the choice of interval endpoints immaterial.

**Theorem.** For every such family, with the supremum taken over families having $E>0$,

$$
R^2\le \frac{39}{2}E,\qquad
C_8=\sup_{E>0}\frac{R^2}{E}=\frac{39}{2}.
$$

The inequality also covers $E=0$. In the original units the deleted mass is $mR$ and the sum of the seven inversion masses is $m^2E$, so the coefficient is unchanged.

The proof first changes coordinates to obtain eight densities bounded by one. We then pack the six interior densities into arcs, proceeding from the ends toward the middle. The two middle blocks are updated in sequence. Although an arc can cross the origin, the corrections needed to recover ordinary linear comparisons cancel when summed over the seven pairs. This leaves a minimization in one real variable.

## 2. Ordered cuts give a common density bound

Let $F_i^{0}(z)=P_i((-\infty,z))$. For the first $i$ blocks let $G_i(z)$ be the largest mass retained with final right endpoint $z$. If the last piece starts at $a$, its contribution is $F_i^{0}(z)-F_i^{0}(a)$. Optimizing over $a$ gives

$$
G_1=F_1^{0},\qquad
G_i(z)=F_i^{0}(z)+\max_{a\le z}\{G_{i-1}(a)-F_i^{0}(a)\}
\quad (2\le i\le8).
\tag{1}
$$

This is the continuous single-path recurrence in last-passage percolation. See [Dauvergne, Nica and Virág (2021), §2.1](https://arxiv.org/pdf/2106.09836#page=8), their [Lemma 2.4](https://arxiv.org/pdf/2106.09836#page=9) and the [proof of Lemma 3.10](https://arxiv.org/pdf/2106.09836#page=15). To match conventions, map the extended line increasingly onto $[0,1]$, put the transformed $F_i^{0}$ on line $9-i$ and extend it constantly beyond $1$. Continuity identifies each left limit with the value at the cut.

All the maxima in (1) exist. Indeed the transformed distribution functions are continuous on a compact interval. Uniform continuity implies that a running maximum is continuous there, so induction gives continuous $G_i$. Backtracking through the maximizing cuts recovers a feasible partition, with $a=z$ permitted. Thus $G_8(+\infty)=T$ and $1\le T\le8$, since we can keep an entire block.

Each $G_i-F_i^{0}$ is nondecreasing, so $G_i$ is nondecreasing. Taking $a=z$ in (1) gives $G_i\ge G_{i-1}$ for $i\ge2$. Use the passage values as coordinates, setting $Y_i=G_i(X_i)$. These variables remain independent and take values in $[0,T]$. If the inverse image of a closed interval $[\alpha,\beta]$ under $G_i$ is nonempty, it is a closed interval $[l,r]$ in the extended line. Atomlessness gives

$$
P_i([l,r])=F_i^{0}(r)-F_i^{0}(l)
\le G_i(r)-G_i(l)\le\beta-\alpha.
$$

Covering Borel sets by intervals shows that the law of $Y_i$ is dominated by Lebesgue measure. In particular it has a density bounded by one and gives no mass to $T$. Moreover,

$$
X_i\le X_{i+1}
\ \Longrightarrow\
G_i(X_i)\le G_i(X_{i+1})\le G_{i+1}(X_{i+1})
$$

so no adjacent inversion is created.

Let $D_8(T)$ denote the infimum of the sum of the seven inversion probabilities over independent laws on $[0,T)$ with densities $0\le f_i\le1$ of integral one. We have proved $E\ge D_8(T)$. Throughout this auxiliary problem $T$ is the original retained mass. The rearranged laws need not have the same maximum retained mass.

## 3. Packing from both ends

### The cost of moving one block

At every step take independent variables with the current laws and let $H_i(z)=\int_0^z f_i(t)\,dt$. First replace the end laws by the uniform laws on $[0,1)$ and $[T-1,T)$. By the density bound the first interval puts the most possible mass in every initial segment and the last puts the most possible mass in every final segment. Thus neither end comparison gets worse.

When only an interior block $i$ is changed, the sum of the two affected inversion probabilities is the integral below. Here $c_i(z)$ denotes the cost at position $z$, distinct from the cut $c_i$ in §1.

$$
\int_0^T c_i(z)f_i(z)\,dz,\qquad
c_i(z)=1-H_{i-1}(z)+H_{i+1}(z).
\tag{2}
$$

The summands $1-H_{i-1}(z)$ and $H_{i+1}(z)$ give the probabilities of a left and a right inversion, respectively, with the point in block $i$ fixed at $z$. Since $c_i(0)=c_i(T)=1$, this cost has a continuous periodic extension of period $T$, absolutely continuous on each period. We use $[a,a+1)\pmod T$ for the arc obtained by projecting that unit interval onto $[0,T)$.

### One neighbor on a unit arc

Suppose the preceding block has density one on the arc $I=[a,a+1)\pmod T$ and zero elsewhere. Then

$$
c_i'=f_{i+1}-\mathbf 1_I\quad\text{a.e.}
$$

The cost is nonincreasing along $I$ and nondecreasing along its complement, both traversed in the positive direction. The endpoint identity for $c_i$ preserves these comparisons across the cut at zero. Let $r$ be the current mass of block $i$ in $I$. Then

$$
h=(2-T)_+,\qquad h\le r\le1,\qquad t_+=\max(t,0)
$$

because the complement has length $T-1$. Fill the last $r$ units of $I$ and the first $1-r$ units of its complement at density one. The resulting arc is $[a+1-r,a+2-r)\pmod T$.

On each of the two regions the replacement preserves mass and cannot raise (2). To see this, take $\lambda$ equal to the cost at the boundary of the filled part in that region. Then $(c_i-\lambda)(f_i^{\rm old}-f_i^{\rm new})\ge0$ almost everywhere there. Upon integration the constant term vanishes. The argument permits ties and is immediate for a region that is full or empty.

If the **following** block occupies $I$, the derivative becomes $\mathbf 1_I-f_{i-1}$. Fill the first $r$ units of $I$ and the last $1-r$ units of the preceding complementary arc. This gives $[a-1+r,a+r)\pmod T$ by the same comparison.

### The two middle blocks

With the end laws fixed, perform the six replacements in the order shown.

| Block updated | Neighbor already on an arc | Other neighbor held fixed |
|---|---|---|
| 2 | 1 | 3 |
| 3 | 2 | 4 |
| 4 | 3 | 5 |
| 7 | 8 | 6 |
| 6 | 7 | 5 |
| 5 | 6 | The updated block 4 |

In the last step we evaluate the comparison $(4,5)$ against the updated fourth law. The total cost never increases because each step accounts for both currently affected edges. We do not need the final middle laws to be simultaneous best responses.

Give the arcs real starting points $a_i$, fixing $a_1=0$ and $a_8=T-1$. For $i=1,2,3$ in that order set $a_{i+1}=a_i+1-r_i$. For $i=7,6,5$ in that order set $a_i=a_{i+1}-1+r_i$. In each step $r_i$ is the mass in the reference arc before the replacement on edge $(i,i+1)$. Keep the starting points on the real line without reducing them modulo $T$. Put

$$
\mathcal I=\{1,2,3,5,6,7\},\qquad
S=\sum_{i\in\mathcal I}r_i,\qquad
6h\le S\le6.
$$

Define the remaining displacement by $r_4=a_4+1-a_5$. Telescoping gives

$$
\sum_{i=1}^7r_i=7+a_1-a_8=8-T=R,\qquad
r_4=8-T-S.
\tag{3}
$$

Only the six parameters indexed by $\mathcal I$ represent masses. The central displacement $r_4$ is a real number and can exceed one.

## 4. Recovering the linear inversions

Let $U_1,\ldots,U_8$ be independent and uniform on $[0,1)$. Realize the packed laws by setting

$$
Z_i=a_i+U_i,\qquad
N_i=\lfloor Z_i/T\rfloor,\qquad
Y_i=Z_i-TN_i
$$

so $0\le Y_i<T$. Since $-T<Y_i-Y_{i+1}<T$, the ceiling of $(Y_i-Y_{i+1})/T$ is exactly the indicator of the linear inversion, even at a tie. Hence

$$
\mathbf 1_{\{Y_i>Y_{i+1}\}}
=\left\lceil\frac{Z_i-Z_{i+1}}{T}\right\rceil-N_i+N_{i+1}.
\tag{4}
$$

When summed over all seven edges the correction is $-N_1+N_8=0$ because the two end intervals lie in $[0,T)$. On an individual edge the correction can be nonzero.

For independent uniform $U,V$ on $[0,1)$ define

$$
\Phi_T(r)=\mathbb E\left\lceil\frac{r-U-V}{T}\right\rceil,\qquad
\Psi(z)=\Pr(U+V<z)
$$

and observe that $Z_i-Z_{i+1}=r_i-(1-U_i)-U_{i+1}$. The sum of the inversion probabilities after packing is therefore $\sum_{i=1}^7\Phi_T(r_i)$. Linearity of expectation suffices even though adjacent edges share a variable.

The areas of two triangles in the unit square give

$$
\Psi(z)=
\begin{cases}
0 & z\le0,\\
z^2/2 & 0\le z\le1,\\
1-(2-z)^2/2 & 1\le z\le2,\\
1 & z\ge2.
\end{cases}
$$

For $h\le r\le1$ we have $-T\le r-2\le r-U-V\le1\le T$, with equality at the lower endpoint $-T$ having probability zero. Thus $\Phi_T(r)=\Psi(r)=r^2/2$ on this range.

**Reduction to one variable.** For each $1\le T\le8$,

$$
\boxed{
D_8(T)=\min_{6h\le S\le6}
\left\{\frac{S^2}{12}+\Phi_T(8-T-S)\right\}.
}
\tag{5}
$$

To prove the lower bound, start from any admissible eight laws in the auxiliary problem. The packing does not increase their cost. After cancellation in (4), the six ceiling terms off the central edge contribute $\sum_{i\in\mathcal I}r_i^2/2\ge S^2/12$. The seventh term is fixed by (3).

For the reverse bound, fix any $S\in[6h,6]$ and take $r_i=S/6$ for each $i\in\mathcal I$. The starts in §3 define eight arcs directly. Each carries a probability density bounded by one since $T\ge1$. Equations (3) and (4) give exactly the value in braces. This construction does not require a particular input whose compression yields the arcs.

Finally, $\Phi_T$ is continuous. At any fixed $r$, the event $U+V\in r+T\mathbb Z$ has probability zero, and the ceiling is uniformly bounded for $r$ in a compact interval. Dominated convergence applies, so the minimum in (5) is attained.

## 5. The feasible branches at fixed $T$

For each candidate $S$ in (5) write

$$
8-S=jT+d,\qquad j=\left\lfloor\frac{8-S}{T}\right\rfloor,\qquad 0\le d<T
$$

so $8-T-S=(j-1)T+d$. We have $\Phi_T(r+T)=\Phi_T(r)+1$. For $0\le d\le T$, the number $d-U-V$ lies almost surely in $(-2T,T]$. The ceiling in $\Phi_T(d)$ equals $1$ when $U+V<d$ and $-1$ when $U+V\ge d+T$. It vanishes otherwise. Reflection in the unit square gives the latter event probability $\Psi(2-T-d)$. The objective in (5) can therefore be written as

$$
\begin{aligned}
S_j(d)&=8-jT-d,\\
F_j(d)&=\frac{S_j(d)^2}{12}+j-1+\Psi(d)-\Psi(2-T-d).
\end{aligned}
\tag{6}
$$

The restrictions $6h\le S\le6$ are equivalent to $2\le jT+d\le8-6h$. Consequently the feasible interval for each branch and the full range of indices are

$$
I_{T,j}=[0,T)\cap[2-jT,\ 8-6h-jT],\qquad
\left\lfloor\frac2T\right\rfloor\le j\le
\left\lfloor\frac{8-6h}{T}\right\rfloor.
\tag{7}
$$

For $1<T<2$ the upper floor has argument $6-4/T<4$. For $T>2$ its argument is $8/T<4$. Only at $T=2$ is $j=4$ feasible.

We will also evaluate the algebraic expression (6) throughout $0\le d\le T$, even where (7) restricts the feasible interval further. The value at $d=T$ agrees with that at $d=0$ on the next branch. Indeed $\Psi(T)=1-h^2/2$, $\Psi(2-2T)=0$ and $\Psi(2-T)=h^2/2$, so

$$
F_j(T)=F_{j+1}(0)=\frac{(8-(j+1)T)^2}{12}+j-\frac{h^2}{2}.
\tag{8}
$$

This identity continues to hold at a formal endpoint outside the feasible set.

## 6. The upper bound on the trimming constant

We prove $F_j(d)\ge2R^2/39$ on every $I_{T,j}$. Abbreviate $S=S_j(d)$. The identities

$$
jR=8(j-1)+S+d,\qquad
(j+1)R=8j+S+d-T
\tag{9}
$$

hold without any feasibility assumption on $S$.

### 6.1. The branch $j=0$

Here $2\le d<T$, so $T>2$ and $F_0(d)=(8-d)^2/12>R^2/12$. This treats the branch without dividing by $j$.

### 6.2. The range $h\le d\le1$ with $j\ge1$

Equation (6) becomes $F_j(d)=S^2/12+j-1+d^2/2$. In the first identity of (9), write the right side as the inner product of $(8\sqrt{j-1},\sqrt{12},\sqrt2)$ and $(\sqrt{j-1},S/\sqrt{12},d/\sqrt2)$. Cauchy–Schwarz gives

$$
j^2R^2\le[64(j-1)+14]F_j(d).
$$

For every integer $j\ge1$,

$$
39j^2-2[64(j-1)+14]=(j-2)(39j-50)\ge0.
$$

This proves the desired bound and uses no restriction on the sign or size of $S$.

### 6.3. The range $2\le d\le T$

Now $F_j(d)=S^2/12+j$. By (9), $0\le(j+1)R\le8j+S$. Squaring and using Cauchy–Schwarz gives

$$
(j+1)^2R^2\le(64j+12)F_j(d).
$$

Since $19(j+1)^2-(64j+12)=(j-1)(19j-7)\ge0$ for integers $j\ge0$, we obtain $R^2\le19F_j(d)$. This argument also holds for a formal endpoint.

### 6.4. The range $0\le d<h$ and the next branch at zero

Here $1\le T<2$, $h=2-T$ and $R=6+h$. On the feasible set $j\ge2$, since $j\le1$ would imply $8-S=jT+d<T+h=2$, contrary to $S\le6$. By (7), $j\le3$.

For use at the endpoints in §6.5, evaluate (6) on the larger algebraic range $1\le T\le2$, $0\le d\le h$ and $j\in\{2,3,4\}$. Keeping the negative correction gives

$$
\begin{aligned}
F_j(d)
&=\frac{(8-jT-d)^2}{12}+j-1+\frac{d^2-(h-d)^2}{2}\\
&=\frac{(8-jT-d)^2}{12}+j-1+hd-\frac{h^2}{2}.
\end{aligned}
$$

Since $8-jT-d\ge8-2j+(j-1)h\ge0$, we may square this lower bound and discard $hd\ge0$. The result is

$$
F_j(d)\ge
\begin{cases}
7/3+2h/3-5h^2/12 & j=2,\\
7/3+2h/3-h^2/6 & j=3,\\
3+h^2/4 & j=4.
\end{cases}
$$

Subtracting the first expression from the second and third gives $h^2/4$ and $2(1-h+h^2)/3$, respectively. Both differences are nonnegative. For the first expression,

$$
\frac73+\frac{2h}{3}-\frac{5h^2}{12}
-\frac{2(6+h)^2}{39}
=\frac{76+8h-73h^2}{156}\ge\frac{11}{156}.
$$

The last numerator is concave in $h$ with endpoint values $76$ and $11$ on $[0,1]$.

### 6.5. The range $1\le d\le\min(2,T)$ when feasibility truncates the interval

Take $T>1$, $j\ge1$ and $b=\min(2,T)$. Suppose $I_{T,j}\cap[1,b]$ is nonempty. On the entire interval $[1,b]$ the expression (6) takes the form

$$
F_j(d)=\frac{(8-jT-d)^2}{12}+j-\frac{(2-d)^2}{2}.
$$

The coefficient of $d^2$ is $1/12-1/2=-5/12$, giving the exact interpolation formula

$$
F_j(d)=
\frac{b-d}{b-1}F_j(1)+
\frac{d-1}{b-1}F_j(b)+
\frac5{12}(d-1)(b-d).
\tag{10}
$$

The last term is nonnegative. Even if the allowed values of $S$ truncate either end of the interval, the two algebraic endpoint bounds suffice.

- At $d=1$ use §6.2.
- If $T\ge2$, then $b=2$ and §6.3 applies.
- If $1<T<2$, then $b=T$ and (8) gives $F_j(T)=F_{j+1}(0)$. The possible indices here are $j=1,2,3$, so $k=j+1$ lies in $\{2,3,4\}$. Use §6.4 at $d=0$ with index $k$. This is why that estimate includes $k=4$ even though this branch is infeasible for $1<T<2$.

Only the quadratic expression has been extended. No packing outside (7) is needed.

### 6.6. Boundary values and return to the original laws

- At $T=1$ there is only $S=6$, $(j,d)=(2,0)$. Then $F_2(0)=36/12+1-1/2=7/2$ and $R^2/F_2(0)=14$. We do not use (10), whose denominator would vanish.
- At $T=2$ the branches $j=1,2,3$ each have $0\le d<2$, while $j=4$ contains only $d=0$. The first three branches end at $F_j(2)=F_{j+1}(0)$, and $F_4(0)=3$. No extension to index $5$ is needed.
- At $T=8$ we have $R=0$. Taking $S=0$ gives $(j,d)=(1,0)$ and $F_1(0)=0$.

Choose a minimizer $S_*$ in (5) and write $8-S_*=j_*T+d_*$ with $0\le d_*<T$. Applying the branch bounds at this point gives

$$
E\ \ge\ D_8(T)=F_{j_*}(d_*)\ \ge\ \frac{2(8-T)^2}{39}
=\frac{2R^2}{39}.
$$

It is the minimum in (5) that bounds the original $E$ from below. No comparison of $E$ with every individual arc configuration is required.

## 7. An attaining example on the real line

The coefficient in §6.2 reaches $39/2$ at $j=2$. Proportionality of the two Cauchy–Schwarz vectors then gives $S=12/8=3/2$ and $d=2/8=1/4$. Thus $T=(8-S-d)/2=25/8$. Set $r_i=1/4$ for all six $i\in\mathcal I$. In coordinates scaled by eight, the real starts in §3 are

$$
(8a_1,\ldots,8a_8)=(0,6,12,18,-1,5,11,17).
$$

Reduce these intervals of length eight modulo $25$ to obtain the following example. Each law has density $1/8$ on the indicated set of length eight and zero elsewhere. **Each measure is concentrated on $[0,25)$, and its closed support is contained in $[0,25]$.**

| Block | Set of positive density | Length retained by the cuts below |
|---|---|---:|
| 1 | $[0,8)$ | 8 |
| 2 | $[6,14)$ | 6 |
| 3 | $[12,20)$ | 6 |
| 4 | $[0,1)\cup[18,25)$ | 5 |
| 5 | $[0,7)\cup[24,25)$ | 0 |
| 6 | $[5,13)$ | 0 |
| 7 | $[11,19)$ | 0 |
| 8 | $[17,25)$ | 0 |

The seven internal cuts $(8,14,20,25,25,25,25)$ retain total length $25$. For any ordered cuts the assigned intervals are disjoint. Their intersections with $[0,25)$ have total length at most $25$, so the density bound gives total retained mass at most $25/8$. Thus the actual maximum for this input is $T=25/8$.

For each edge, multiplying its inversion probability by $64$ gives the area in the corresponding product of the two sets where the first coordinate exceeds the second.

| Edge | Area calculation | Area per edge |
|---|---|---:|
| $(1,2),(2,3),(6,7),(7,8)$ | One triangle of area $2^2/2$ | 2 |
| $(3,4),(5,6)$ | One rectangle of area $8\cdot1$ and one triangle of area $2^2/2$ | 10 |
| $(4,5)$ | One rectangle of area $7\cdot7$ and two triangles of area $1^2/2$ each | 50 |

For the central edge the rectangle is $[18,25)\times[0,7)$. The triangles are the halves below the diagonal in $[0,1)^2$ and $[24,25)^2$. Consequently

$$
R=8-\frac{25}{8}=\frac{39}{8},\qquad
E=\frac{4\cdot2+2\cdot10+50}{64}=\frac{78}{64}=\frac{39}{32},
\qquad
\frac{R^2}{E}=\frac{39}{2}.
$$

This proves sharpness.

As a check on the signs in (4), the lifted intervals for blocks 4 and 5 in the scaled coordinates are $[18,26)$ and $[-1,7)$. Hence $\mathbb E N_4=1/8$ and $\mathbb E N_5=-1/8$, while the other $N_i$ vanish. The central displacement before scaling is $r_4=T+1/4$. The expected ceiling terms multiplied by $64$ are $64(1+\Psi(1/4))=66$ in the middle and $64\Psi(1/4)=2$ elsewhere. Adding the floor corrections gives

$$
(2,2,2,66,2,2,2)+(0,0,8,-16,8,0,0)
=(2,2,10,50,10,2,2).
$$

A single expected ceiling term can exceed one. The corrected probabilities agree with the direct area calculation, and their sum agrees with $S^2/12+1+d^2/2=3/16+1+1/32=39/32$ in (5). The example establishes attainment without classifying all equality cases.

## 8. Earlier work and limits of the comparison

Equation (1) is an established last-passage recurrence. The argument here uses the passage values to bound the densities without creating inversions. The subsequent arc replacements and the cancellation in (4) turn the seven comparisons into the scalar minimization (5).

There is also a statistical formulation. Define the normalized, jointly optimized Youden score $J_8$ and the mean adjacent ranking probability $P_A$ by

$$
\begin{aligned}
J_8&=\frac17\max_{c_1\le\cdots\le c_7}
\sum_{i=1}^7 \bigl(F_i^{0}(c_i)-F_{i+1}^{0}(c_i)\bigr),\\
P_A&=\frac17\sum_{i=1}^7\Pr(X_i<X_{i+1}).
\end{aligned}
$$

[Nakas et al. (2013)](https://pubmed.ncbi.nlm.nih.gov/22949169/) discuss the multiclass Youden index and the ordering of adjacent thresholds. In [Syring (2021), §2.1, equation (1)](https://arxiv.org/pdf/2108.04898#page=5), taking equal weights $1/2$ and multiplying the objective by $2/7$ gives the score above. Continuous distribution functions allow strictly increasing finite cuts to approximate coincident and infinite cuts. Thus the supremum under strict ordering agrees with the maximum used here. The seven cutoffs must be chosen jointly.

[Hsu and Chen (2016)](https://pubmed.ncbi.nlm.nih.gov/26250879/) use adjacent comparisons to bound the hypervolume under the ROC manifold. [Maiti et al. (2019), §3.3](https://arxiv.org/pdf/1904.10046#page=8) give the formula for $P_A$ and bounds on the probability of a fully ordered random sample. The present inequality compares $P_A$ with a score optimized over deterministic cuts. Summing the retained probabilities gives $T=1+7J_8$, and the absence of ties gives $E=7(1-P_A)$. Equivalently,

$$
(1-J_8)^2\le\frac{39}{14}(1-P_A),
$$

with the same attaining example.

The comparison was limited to material located under ordered cutoffs, adjacent ranking probabilities, inversions, increasing subsequences and last passage. The arXiv check covered the specific passages cited above. The journal reports by Nakas et al. and Hsu and Chen were compared at abstract level. [Feng and Tian (2022)](https://pubmed.ncbi.nlm.nih.gov/34449107/) also describe accuracy measures and cut-point selection for ordered classes in their abstract.

- **GitHub.** The public [OptimalCutpoints documentation](https://github.com/cran/OptimalCutpoints/blob/master/man/optimal.cutpoints.Rd) gives the binary Youden criterion. The [DiagTest3Grp repository](https://github.com/cran/DiagTest3Grp) concerns three ordinal groups. Coverage was limited to selected documentation and repository descriptions.
- **Hexagon.** The abstracts checked concern [RSK shapes for matrices with prescribed margins](https://hexagonmath.org/2612.02138v1) and [increasing subsequences in Luce permutations](https://hexagonmath.org/2612.00170v1). Their stated problems concern random fluctuations.
- **Zenodo.** Searches reached an indexed conference abstract snippet on diagnostic testing and an indexed description of [record 23448071](https://zenodo.org/records/23448071) on log-convexity of increasing-subsequence polynomials. The records could not be inspected directly, so no full-text comparison was possible.

No matching sharp eight-block inequality was identified in the material examined. The search was not exhaustive and does not establish priority.
