# An eight-cell Bernstein certificate for the sharp one-third overlap

*Unrefereed work in progress, 7 December 2026. The eight-cell certificate and its transport interpretation have been independently checked in writing and by exact integer and rational arithmetic. Lean 4.27.0 verifies the two eight-cell transports, the continuous maximin value $V=20/53$, and the stated full-defect limit $66/53$ along every admissible rank and radius sequence (`OneThirdFullProfileLimit.fullProfile_tendsto_one_third`). The final theorem uses only `propext`, `Classical.choice`, and `Quot.sound`. Priority is unconfirmed.*

At test-to-support radius ratio $1/3$, the limiting full $\ell^1$ defect on the standard free group boundary is $\Gamma=66/53$. The earlier limit formula is $\Gamma=2(1-V)$, where $V=\sup_F\min_b J_F(b)$ is the maximin overlap over nonnegative unit-mass densities $F$. The known nine-interval density gives $V\ge20/53$ and hence the **upper bound on the defect**, $\Gamma\le66/53$. The two sparse matrices below give transports for a single arm distribution whose mean overlap is at most $20/53$ for every such $F$. This proves $V\le20/53$ and the matching **lower bound on the defect**, $\Gamma\ge66/53$. [One-third limit formula and nine-interval witness](05-free-group-boundary-full-i-defect-one-third-refined.md)

## The group quantity and the radii

Give the free group $F_k$ of finite rank $k\ge2$ its standard symmetric generating set and let $B_j=B(e,j)$ be its closed word ball. On its boundary $X$ of infinite reduced words consider continuous probability fields $x\mapsto p_x$ with common allowed support $B_R$. Extend each row by zero to $F_k$. Write $(\lambda_g v)(h)=v(g^{-1}h)$ and define the **unnormalized source column** by $\phi_y(h)=p_{hy}(h)$. Using the full norm $\lVert v\rVert_1=\sum_{h\in F_k}|v(h)|$, the defect at test radius $L$ is

$$
 I_L^{(k)}(R)=\inf_p\max_{g\in B_L}
 \max\left\{
   \sup_{x\in X}\lVert p_x-\lambda_g p_{g^{-1}x}\rVert_1,\quad
   \sup_{y\in X}\lVert\phi_y-\lambda_g\phi_y\rVert_1
 \right\}.
$$

For positive integer radii $R_n,m_n$ with $R_n\to\infty$ and $m_n/R_n\to1/3$, the limit of $I_{m_n}^{(k_n)}(R_n)$ is the same for every sequence of finite ranks $k_n\ge2$. The earlier group-to-interval theorem supplies this limit identification. The existing transport reduction asks for separate transports at heights 6 and 7 with the **same arm distribution**. Below we construct both, with the prescribed marginals on every Borel subset, and verify the dual inequality. [The two-transport reduction](05-free-group-boundary-one-third-two-transport-problems.md)

## The continuous transport problem

Use the edge-mass units obtained by multiplying the original arm weights by 53. The shift measure is

$$
 m=\tfrac{14}{3}\delta_0+128s^2\mathbf1_{0<s\le1/2}\,ds.
$$

On $I=[0,1]$, the two branches send $t$ to $t+s$ and $t-2s$ where the endpoint belongs to $I$. At zero shift they give diagonal density $28/3$ with respect to $dt$. Changing variables on the moving branches gives the planar density

$$
 k(t,y)=128(y-t)^2\mathbf1_{0<y-t<1/2}
       +16(t-y)^2\mathbf1_{y<t}.
$$

On the second branch $s=(t-y)/2$ and the absolute Jacobian is $1/2$. Write $K_m$ for the sum of the diagonal and planar measures. For $\ell\in\{1/2,1,2\}$ put

$$
 A_\ell(t)=\int_{\{0<s\le1/2:\ t<\ell s\}}128s^2\,ds
          =\tfrac{16}{3}\bigl(1-(2t/\ell)^3\bigr)_+ .
$$

For each height we construct a Borel measure $0\le\gamma_h\le K_m$ with the following left and right densities. Each height uses a separate copy of $K_m$ with the same $m$.

| Height | Left density $\alpha_h(t)$ | Right density $\beta_h(t)$ | Mass |
|---|---|---|---:|
| 6 | $7-A_1(t)-A_1(1-t)$ | $A_2(t)-A_{1/2}(t)$ | 3 |
| 7 | $7$ | $13-A_1(t)-A_2(1-t)$ | 7 |

## Recovering the measures from the integers

Let $N=8$, $D=144N^4=589824$, and use zero-based cell indices. Take $I_i=[i/N,(i+1)/N)$ with 1 included in the last cell. At $t\in I_i$ put $u=Nt-i$, and at $y\in I_j$ put $v=Ny-j$. The cubic Bernstein functions $B_r(u)=\binom3r u^r(1-u)^{3-r}$, $0\le r\le3$, sum to one. Each has integral $1/(4N)$ on its cell in the original coordinate.

A matrix entry $x_{pq}$ in the appendix has $p=4i+r$, $q=4j+s$ and contributes mass $x_{pq}/D$. For $i\ne j$ its planar density is

$$
 x_{pq}\,\frac{16N^2}{D}\,B_r(u)B_s(v).
$$

For $i=j$ the tables use only $p=q$. That entry contributes diagonal density $x_{pp}(4N/D)B_r(u)$ with respect to $dt$ along $y=t$.

At height 6 also take the entire forward kernel on $I_1^2\cap\{t<y\}$ and the entire backward kernel on $I_2^2\cap\{y<t\}$. In a cell of width $1/N$, a triangular density $c(y-t)^2$ has mass $c/(12N^4)$. Integrating in each coordinate gives the following additions. In the two middle columns the entries are coefficients of the marginal densities after multiplication by $D/(4N)=36N^3$.

| Triangle | Left node and units | Right node and units | Mass in units of $1/D$ |
|---|---|---|---:|
| $I_1^2,\ t<y$ | $4,\ 1536$ | $7,\ 1536$ | 1536 |
| $I_2^2,\ y<t$ | $11,\ 192$ | $8,\ 192$ | 192 |

Indeed, the forward left and right densities are $128(1-u)^3/(3N^3)$ and $128v^3/(3N^3)$. The backward densities are $16u^3/(3N^3)$ and $16(1-v)^3/(3N^3)$. There are no triangular additions at height 7.

### Domination by the kernel

Write $d=j-i$. The whole rectangle carries the forward quadratic when $d\ge1$ and $d+1\le N/2$, up to its boundary. It carries the backward quadratic when $d\le-1$. In the flow units, the coefficients of the respective quadratics are $64C$ and $8C$, where

$$
 C=18d^2+12d(s-r)+3\{s(s-1)+r(r-1)\}-4rs.
$$

To derive this formula, expand $(d+v-u)^2$. The Bernstein coefficients of the functions $u$ and $u^2$ are $r/3$ and $r(r-1)/6$, respectively. The tensor coefficient of the square is thus $C/18$. Multiplying by the kernel factor $128/N^2$ or $16/N^2$, then by $D/(16N^2)$, gives the two budgets above. On a forward rectangle crossing $y-t=1/2$, and on rectangles beyond it, the certificate uses zero. On a diagonal cell the budget per diagonal coefficient is $(28/3)D/(4N)=336N^3$.

Every integer entry satisfies its coefficient budget, including the implicit zeros. Nonnegativity of the tensor basis bounds the sum of the planar terms by the true kernel on the entire rectangle almost everywhere. The one-dimensional partition of unity bounds the diagonal density by $28/3$. Each special triangle excludes the diagonal and occupies a same-cell planar square whose planar part is otherwise unused by the matrices. Grid lines and the line $y-t=1/2$ have planar measure zero. Grid lines meet the charged diagonal in finitely many points, also of zero diagonal measure. These observations justify using the polynomial traces at closed cell endpoints.

### Marginals and exact checks

Integrating a tensor term in one variable, or projecting a diagonal term, leaves the corresponding marginal basis function multiplied by $4Nx_{pq}/D$. Therefore the full left and right coefficients are the row and column sums, with the triangular additions above, divided by $36N^3$. The table lists **96 times** the resulting coefficients in the order $r=0,1,2,3$. The omitted column $96\alpha_7$ is $(672,672,672,672)$ on each cell.

| Cell $i$ | $96\alpha_6$ | $96\beta_6$ | $96\beta_7$ |
|---:|---|---|---|
| 0 | 160, 160, 160, 168 | 0, 0, 0, 63 | 736, 672, 616, 575 |
| 1 | 168, 176, 192, 224 | 63, 126, 252, 504 | 575, 534, 508, 504 |
| 2 | 224, 256, 304, 376 | 504, 500, 494, 485 | 504, 500, 518, 565 |
| 3 | 376, 448, 544, 672 | 485, 476, 464, 448 | 565, 612, 688, 800 |
| 4 | 672, 544, 448, 376 | 448, 432, 412, 387 | 800, 784, 772, 763 |
| 5 | 376, 304, 256, 224 | 387, 362, 332, 296 | 763, 754, 748, 744 |
| 6 | 224, 192, 176, 168 | 296, 260, 218, 169 | 744, 740, 738, 737 |
| 7 | 168, 160, 160, 160 | 169, 120, 64, 0 | 737, 736, 736, 736 |

The breakpoints of the prescribed densities are cell boundaries. On each cell evaluation at $0,1/3,2/3,1$ in its local coordinate gives the values of the original $\alpha_h,\beta_h$ above. Four distinct evaluations identify each cubic. The 2,048 entrywise inequalities and the four complete marginal identities give the following mass totals.

| Height | Positive listed entries | Listed diagonal units | All listed units | Triangle units | Completed mass |
|---|---:|---:|---:|---:|---:|
| 6 | 236 | 1319568 | 1767744 | 1728 | $1769472/D=3$ |
| 7 | 220 | 3626528 | 4128768 | 0 | $4128768/D=7$ |

## Why the two transports determine the sharp overlap

On $[0,3]$ let $F$ be any nonnegative integrable density and

$$
 J_F(b)=\int_b^{1+2b}\min\{F(x),F(x+2-2b)\}\,dx,\qquad 0\le b\le1.
$$

The limit theorem takes the minimum overlap over two arms $a,b\ge0$, $a+b\le2$. Extend $F$ by zero and write their overlap as $\int_0^\infty\min\{F(a+t),F(b+t)\}\,dt$. Adding $(2-a-b)/2$ to both arms drops an initial segment of a nonnegative integral, so it suffices to minimize on $a+b=2$. By symmetry take $a=2-b$ with $0\le b\le1$. Substituting $x=b+t$ gives exactly $J_F(b)$.

In probability units the arm distribution is

$$
 \mu=(33/53)\delta_0+w\delta_{1/3}+u_\#\Pi+v_\#\Pi,\qquad
 w=28/159,\quad d\Pi(s)=128s^2\,ds/53,\quad 0<s\le1/2,
$$

with $u(s)=(2-s)/6$ and $v(s)=(1+s)/3$. Direct integration gives $w+2\Pi((0,1/2])=20/53$ and $\int s\,d\Pi=2/53$.

Here is the sufficiency argument in the original arm coordinates. Rescale $z=3x$ and use unit bands $j+(0,1)$ of successive heights $(7,6,7,5,2,6,7,6,7)$. The central arm starts in $[1,5]$ with shift 4. The $u$ arm starts in $[1-s/2,5-s]$ with shift $4+s$. The $v$ arm starts in $[1+s,5+2s]$ with shift $4-2s$. Give an edge of unequal heights to its lower endpoint. The positive-arm edges with equal heights go from band 1 to 5 or from band 2 to 6. In either pair their within-band shifts are $0$, $+s$ on $0<t<1-s$, and $-2s$ on $2s<t<1$. Their edge measure in the units of the certificate is exactly $K_m$.

For each pair pull back the Borel share $d\gamma_h/dK_m$ to the physical edges as the share allocated to the left endpoint. The right share is its complement. The right marginal density of $K_m$ is $d_R=20-A_1(t)-A_2(1-t)$, obtained by counting the shifts reaching $t$. Thus the positive equal-height edges give $\alpha_h$ on the left and $d_R-\beta_h$ on the right. Arm 0 joins bands $0$ to $6$, $1$ to $7$, and $2$ to $8$, with weight 33 in these units. The table specifies its shares. All entries of $A_\ell$ in the table have argument $t$ unless another argument is displayed.

| Band | Forced load from unequal heights | Arm 0 | Positive equal-height load |
|---|---|---|---|
| 0, 8 | $0$ | $20$ | $0$ |
| 1 | $A_1(1-t)$ | $13+A_1(t)$ | $\alpha_6$ |
| 7 | $A_1$ | $20-A_1(t)$ | $0$ |
| 2 | $0$ | $13$ | $\alpha_7$ |
| 6 | $0$ | $13$ | $d_R-\beta_7$ |
| 5 | $A_1-A_{1/2}+A_2(1-t)+A_2$ | $0$ | $d_R-\beta_6$ |
| 3, 4 | $20$ | $0$ | $0$ |

For example, a forced load at $5+t$ occurs when the incoming $u$ edge has $s/2<t<s$, when the incoming $v$ edge has $t>1-2s$, or when the outgoing $v$ edge has $t<2s$. These are separate incidences and their weights add. At $1+t$ the outgoing $u$ edge is forced when $t>1-s$, and at $7+t$ the incoming $u$ edge is forced when $t<s$. At either of bands 3 and 4 there is one central edge and two moving edges per $s$. One moving edge starts on $v$ and the other starts on $u$ or ends on $v$ according as $z<5-s$ or $z>5-s$. This gives $28/3+2(16/3)=20$. Arm-0 shares for each pair are nonnegative and sum to 33. Substitution of the four verified densities now gives total load 20 on each of the nine bands. Each endpoint minimum is bounded by the weighted average with these shares. Returning to probability units gives

$$
 \int J_F\,d\mu\ \le\ \tfrac{20}{53}\int F .
$$

For the matching lower bound let $F_*=3H/53$, with $H$ given by the nine heights on the original intervals of length $1/3$. It has mass one. Its overlap is affine between successive multiples of $1/6$. Indeed the lengths involved are intersections of intervals with endpoints $b$, $1+2b$, $j/3$, or $j/3-2+2b$. Their order changes only at these knots. Integrating the overlap at the seven knots $b=0,1/6,\ldots,1$ gives numerators $(40,40,40,40,44,49,66)$ with common denominator 106. Hence

$$
 V=\sup_{F\ge0,\,\int F=1}\min_{0\le b\le1}J_F(b)=20/53 .
$$

For each probability density $F$, $\min_bJ_F(b)\le\int J_F\,d\mu\le20/53$. Together with $F_*$ this proves $V=20/53$. The earlier limit formula then gives $\Gamma=2(1-20/53)=66/53$ under the stated rank and radius hypotheses.

## Reconstructing the coefficient table

The two complete mass matrices appear in the [numerical appendix](#complete-sparse-matrices). Sum each row for a left coefficient and each column for a right coefficient. Restore the two height-6 triangle contributions at the listed nodes. Divide by $192=36N^3/96$ to obtain the displayed scale. For example, row $p=4$ at height 6 has listed sum $30720$. Adding $1536$ and dividing by $192$ gives $168$, the first left coefficient on cell 1.

The following Python 3 block takes this Markdown file as its only input. Pass the filename as the first argument. The code decodes both matrices, checks every entry against its capacity, checks the total masses, and prints the four left and four right coefficients per cell in the displayed scale. The prescribed marginal densities give a second check by evaluation at four distinct points on each cell.

~~~python
from pathlib import Path
import re
import sys

def coefficient_budget(p, q):
    i, r = divmod(p, 4)
    j, s = divmod(q, 4)
    d = j - i
    if i == j:
        return 336 * 8**3 if p == q else 0
    c = 18*d*d + 12*d*(s-r) + 3*(s*(s-1) + r*(r-1)) - 4*r*s
    if 1 <= d <= 3:
        return 64*c
    return 8*c if d < 0 else 0

def reconstruct(block, height):
    rows = block.split("\n")
    assert len(rows) == 32
    matrix = [[0]*32 for _ in rows]
    for p, row in enumerate(rows):
        for token in row.split():
            assert re.fullmatch(r"[0-9a-v][1-9a-z][0-9a-z]*", token)
            q, mass = int(token[0], 36), int(token[1:], 36)
            assert matrix[p][q] == 0
            matrix[p][q] = mass
    for p in range(32):
        for q in range(32):
            assert 0 <= matrix[p][q] <= coefficient_budget(p, q)
    left = list(map(sum, matrix))
    right = list(map(sum, zip(*matrix)))
    if height == 6:
        left[4] += 1536
        right[7] += 1536
        left[11] += 192
        right[8] += 192
    assert sum(left) == sum(right) == {6: 3, 7: 7}[height] * 589824
    assert all(n % 192 == 0 for n in left + right)
    for i in range(8):
        cell = slice(4*i, 4*i+4)
        print(height, i, [n // 192 for n in left[cell]],
                         [n // 192 for n in right[cell]])

note = Path(sys.argv[1]).read_text(encoding="utf-8")
blocks = re.findall(r"^### Height ([67])\n\n~~~text\n(.*?)\n~~~$", note, re.M | re.S)
assert [height for height, _ in blocks] == ["6", "7"]
for height, block in blocks:
    reconstruct(block, int(height))
~~~

## Complete sparse matrices

Each block has 32 consecutive source rows starting at $p=0$. In base 36 the digits are 0–9 followed by a–z. The first digit of a token is the target $q$. The remaining base-36 digits are its positive integer mass. For example, the first token in height 6 gives $q=4$ and mass $1152$. Every omitted entry is zero. The triangular masses are applied separately.

### Height 6

~~~text
4w0 51hc 62dc 73k0 83k0 94qo a680 bw0
4ao 5ow 61ds 72dc 82dc 93cw a4n4 b680 c2dc
574 6ow 71hc 81hc 929s a3cw b4qo c4qo d4qo
39c0 6ao 7w0 8w0 91hc a2dc b3k0 c3k0 d2io
485c 8w0 91hc a2dc b3k0 c3k0 d3pc
5gao 8ao 9ow a1ds b2dc c2dc d2o0
6s8w 974
7x6o
8x6o
911xc
a15uo 71c l1ow m1gg
b1c40 740 eao fs0 gw0 h1hc i16o lao m1uo nk0
c1hmo 740 840 91c l6o o1mo
d1kw0 76o 86o 934 aw gao how i1ds j2dc k2dc l1w0
e1wg0 7ao 8ao 968 a34 h74 iow j1hc k1hc l29s m3cw n1tc
f1tlc 6lc 7g0 8g0 9ao a6o iao jw0 kw0 l1hc m2dc n3k0 o3k0 p4qo q680 r800
g1t6o 7g0 8g0 9ao a6o kw0 l1hc m2dc n3k0 o3k0 p4qo q5dc r1vk s800 t15s
h1pmo 7lc 8lc 9f4 aa8 kao low m1ds n2dc o2dc p3cw q4n4 r174 s40 tnk
i1lhc 7s0 8s0 9kw af4 l74 mow n1hc o1hc p29s t7k
j1glc 7100 8100 9s0 a6o m5c
k1feo 7100 8100 9s0 alc ow0 p1c
l15m8 7180 8180 9z4
my9s 71hc 81hc 9ow
ntmo 71s0 81s0
otmo 71s0 81s0
pmwg 722o 822o 91e8
qg28 674 72eo 82eo 9228 a1r4 l68 m34 n1c t74 uow
rdyo 72s0 82s0 92eo a22o lao m6o n40 uao
sgxc 72s0 82s0 92eo
tfk0 735c 835c 91uo
u8hs 615c 73k0 83k0 934w a21s lkw mf4 nao oao p68
62eo 7400 8400 93k0 a35c b2eo c1mo ls0 mlc ng0 og0 pao
~~~

### Height 7

~~~text
02rk0
12rk0
22j9c 574 6ow 71hc 81hc 929s a268
32d6o 6ao 7w0 8w0 91hc a2dc b3k0 c3k0 d1c0
42d6o 040 8w0 91hc a2dc b3k0 c3k0 d2eo
526ww 06o 8ao 9ow a1ds b2dc c2dc d3cw e4n4 f5cg
6229s 0ao 974 aow b1hc c1hc d29s e3cw f4qo g4qo h60w
720ao 0g0 aao bw0 cw0 d1hc e2dc f3k0 g3k0 h4qo i680 j2tc
81z40 0g0 cw0 d1hc e2dc f3k0 g3k0 h4qo i680 j56o
91vy8 0lc cao dow e1ds f2dc g2dc h3cw i4n4 j680 k680 l3gg
a1vgg 0s0 d74 eow f1hc g1hc h29s i3cw j4qo k4qo l64g m68g
b1zuo 0100 eao fw0 gw0 h1hc i2dc j3k0 k3k0 l4qo m680 n2pc
c1yo0 gw0 h1hc i2dc j3k0 k3k0 l4qo m2y8 n52o o49s
d25g0 gao how i1ds j2dc k2dc l3cw m4n4 n5s0 oa8 pxs
e2etc h74 iow j1hc k1hc l29s m3cw n1s0 p1hc
f2okw 01gw iao jw0 kg pb4
g2rk0
h2j5s 05c kao low m1ds n2dc o2dc p14w
i2etc l74 mow n1hc o1hc p29s q3cw r14g szk uc0 vtc
j2a80 mao nw0 ow0 p1hc q2dc r3k0 s3k0 t4ao
k2isw g40 ow0 p1hc q2dc r3k0 scg
l2e4g g6o oao pow q1ds r2dc s2dc t3cw u2s0
m2d1c gao p74 qow r1hc s1hc t29s u3cw v4qo
n2i5c gg0 qao rw0 sw0 t1hc u2dc v31c
o2rk0
p2rk0
q2qv4 g5c t74 ucg
r2o7k 025s uao vw0
s2rk0
t2pfk 01uo o6o p34
u2rk0
v2rk0
~~~
