# Sharp trimming bounds for six and seven linearly ordered blocks

**Work in progress.** Both bounds and their equality examples have been independently checked on paper. This note has not been peer reviewed or verified in Lean. Priority remains unconfirmed.

## 1. The problem and the sharp constants

How much mass must be deleted to put all the blocks in order if we only know how often adjacent blocks are inverted? For six and seven blocks the answer admits a sharp quadratic bound.

Let $n\in\{6,7\}$ and let $\mu_1,\ldots,\mu_n$ be atomless nonnegative Borel measures on the real line, each of mass $m\in(0,\infty)$. Write $P_i=\mu_i/m$ and take independent $X_i$ with laws $P_i$. Define

$$
T=\max_{-\infty=c_0\le c_1\le\cdots\le c_n=+\infty}
\sum_{i=1}^n P_i([c_{i-1},c_i)),\qquad
R=n-T,\qquad E=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1}).
$$

All surviving pieces must be in linear order, including across empty pieces. Cuts may coincide and the surviving masses may differ. Only adjacent pairs enter $E$. In the original units the deleted mass is $mR$ and the inversion mass is $m^2E$. Singular continuous laws are allowed.

**Theorem.** For $C_n=\sup_{E>0} R^2/E$ one has

$$
\boxed{C_6=\frac{23}{2},\qquad C_7=\frac{61}{4}.}
$$

The inequalities $R^2\le C_nE$ also hold at $E=0$. Both constants are attained. The proof uses a common change of coordinates and then separates the two cases. Six blocks leave a single comparison between two packed laws. Seven leave a free central law that must answer both of its neighbors at once.

## 2. From ordered cuts to a density bound

Put $F_i(z)=P_i((-\infty,z))$ on the extended real line. Let $G_i(z)$ be the maximum mass retained from the first $i$ blocks with final right endpoint $z$. Splitting at the last cut gives

$$
G_1=F_1,\qquad
G_i(z)=F_i(z)+\max_{h\le z}\bigl(G_{i-1}(h)-F_i(h)\bigr).
$$

This is the continuous single-path recurrence of [Dauvergne, Nica and Virág (2021), §2.1](https://arxiv.org/pdf/2106.09836#page=8), by [Lemma 2.4](https://arxiv.org/pdf/2106.09836#page=9) and the [proof of Lemma 3.10](https://arxiv.org/pdf/2106.09836#page=15). One can map the extended line increasingly onto $[0,1]$, put $F_i$ in that coordinate on line $n+1-i$ and extend it constantly past $1$. Continuity removes the distinction between a value and its left limit.

The running maximum of a continuous function on this compact interval is continuous. Thus the maxima exist and the $G_i$ are continuous. Backtracking gives ordered cuts, with $h=z$ allowed. In particular $G_n(+\infty)=T$ and $1\le T\le n$. Each $G_i-F_i$ is nondecreasing, so $G_i$ is nondecreasing. Taking $h=z$ also gives $G_i\ge G_{i-1}$.

Use the passage values as coordinates, setting $Y_i=G_i(X_i)$. The $Y_i$ remain independent and lie in $[0,T]$. Each law has density at most one. Indeed, the inverse image of a closed interval $[\alpha,\beta]$ under $G_i$ is empty or a closed interval $[l,r]$, and atomlessness gives

$$
P_i([l,r])=F_i(r)-F_i(l)
\le G_i(r)-G_i(l)\le\beta-\alpha.
$$

Interval covers give domination by Lebesgue measure on all Borel sets. Moreover, $X_i\le X_{i+1}$ implies $G_i(X_i)\le G_i(X_{i+1})\le G_{i+1}(X_{i+1})$. No new inversion is created.

We may therefore bound $E$ from below by minimizing adjacent inversions over independent probability laws on $[0,T]$ with densities at most one. Throughout this minimization $T$ is the original retained mass. A rearranged family need not itself have maximum retained mass $T$.

## 3. Packing from the two ends

Write $H_i$ for the distribution functions after each replacement and $V_{i,i+1}=\Pr(Y_i>Y_{i+1})$. All replacements preserve independence. Write $r_+=\max(r,0)$ and $\phi(r)=\min(1,r_+)$. Interval endpoints are immaterial.

On any interval where a position cost is nondecreasing, moving a fixed mass to the left end at density one minimizes its cost. Indeed the resulting measure puts as much mass as possible in every initial subinterval. For nonincreasing costs use the right end. We apply this rule with the other laws fixed.

First place the two end laws uniformly on $[0,1)$ and $[T-1,T)$. This moves the first law left and the last right in stochastic order. The costs at position $z$ for blocks $2$ and $n-1$ are now

$$
(1-z)_++H_3(z),\qquad 1-H_{n-2}(z)+(z-T+1)_+.
$$

Each $H_i$ is 1-Lipschitz. The costs decrease weakly up to $1$ and $T-1$, respectively, then increase weakly. Preserve the masses on each side of these points and pack toward them. If $u$ is the mass of block $2$ to the left of $1$ and $v$ that of block $n-1$ to the right of $T-1$, the resulting unit intervals start at

$$
a=1-u,\qquad b=T-2+v.
$$

The two outer inversion probabilities are $u^2/2$ and $v^2/2$.

Next consider block $3$. Its cost $1-\phi(z-a)+H_4(z)$ is successively nondecreasing, nonincreasing and nondecreasing on the three regions separated by $a,a+1$. Denote their masses by $x,p,1-x-p$. Pack to the left, right and left, respectively. The last two pieces meet at $a+1$, giving density one on

$$
[0,x)\ \cup\ [A-1,A-x),\qquad A=3-u-p,\qquad V_{23}=x+p^2/2.
$$

Indeed the first piece contributes $x$ and the part of length $p$ immediately below $a+1$ contributes $p^2/2$. Reflect $z\mapsto T-z$ and reverse the order of the labels to do the same for block $n-2$. With reflected masses $y,q,1-y-q$, the law of $T-Y_{n-2}$ has density one on

$$
[0,y)\ \cup\ [B-1,B-y),\qquad B=3-v-q,\qquad V_{n-2,n-1}=y+q^2/2.
$$

For six blocks these steps are sequential. When packing block $4$ we use the **updated** law of block $3$, so the central comparison is included in the current cost at each step. For seven blocks we hold block $4$ fixed while packing blocks $3$ and $5$.

Put

$$
b_0=(2-T)_+,\qquad S=u+p+q+v,\qquad
K=\tfrac12(u^2+p^2+q^2+v^2)\ge S^2/8.
$$

All four parameters $u,p,q,v$ lie in $[b_0,1]$ because at most $T-1$ mass fits outside any unit interval in $[0,T]$. In particular the intervals starting at $a,b$ fit. The four outer comparisons now cost $K+x+y$. We still have to include $V_{34}$ for six blocks and $V_{34}+V_{45}$ for seven.

## 4. Six blocks

Set $R=6-T$ and

$$
s=T-A+x,\qquad t=T-B+y,\qquad w=A+B-T=R-S.
$$

The slacks $s,t$ are nonnegative because the packed pieces fit. In particular $w-T=x+y-s-t\le x+y$. Take independent uniform $U,V$ on $[0,1)$ and put $I=\mathbf 1_{\{U<x\}}$, $J=\mathbf 1_{\{V<y\}}$. The packed middle pair can be realized as

$$
Y_3=A-U-(T-s)I,\qquad T-Y_4=B-V-(T-t)J.
$$

For instance the first expression is $x-U$ when $U<x$ and $A-U$ otherwise. Consequently

$$
I+J+\mathbf 1_{\{Y_3>Y_4\}}
\ \ge\ \mathbf 1_{\{U+V<w\}}+\mathbf 1_{\{U+V<w-T\}}.
$$

If $I+J=0$, $U+V\ge x+y\ge w-T$ and the first event on the right is exactly the inversion. If $I+J=1$, the subtracted shift is at most $T$, so the second event on the right forces the inversion. If $I+J=2$ the inequality is automatic.

Write $\Psi(z)=\Pr(U+V<z)$. It equals $0$ for $z\le0$, $z^2/2$ on $[0,1]$, $1-(2-z)^2/2$ on $[1,2]$, and $1$ for $z\ge2$. Since $\mathbb E(I+J)=x+y$, the preceding comparison gives

$$
E\ge f_T(w):=\frac{(R-w)^2}{8}+\Psi(w)+\Psi(w-T).
$$

We show $f_T(w)\ge 2R^2/23$.

**If $w\le1$**, use $R\le S+w_+$ and Cauchy–Schwarz to obtain $R^2\le10(S^2/8+w_+^2/2)\le10 f_T(w)$.

**If $w\ge2$**, let $z=w-T$. Then $-4\le z\le2$, since $T\le6$ and $w-T\le x+y\le2$. On this range

$$
1+\Psi(z)\ge (6+z)^2/38.
$$

For $z\le0$ the right side is at most $36/38$. On $[0,1]$ the difference is $(3z-1)^2/19$. On $[1,2]$ use $\Psi(z)\ge z/2$, which leaves at least $(2+7z-z^2)/38$. Thus

$$
4R^2=(S+6+z)^2\le (8+38)\left(\frac{S^2}{8}+\frac{(6+z)^2}{38}\right)
\le46 f_T(w).
$$

**If $1\le w\le2$**, first consider $1\le w\le\min(2,T)$. Here $f_T$ is the concave quadratic $(R-w)^2/8+1-(2-w)^2/2$. We may use the endpoints of this whole interval even if they do not correspond to feasible packings. At $w=1$ and, when present, $w=2$, the preceding algebra applies with $S=R-w$. In particular $2-T\in[-4,0]$ when $T\ge2$. The possible endpoint $w=T$ is covered by the next calculation.

For $1\le T\le w\le2$ put $\lambda=2-T=R-4$ and $z=w-T$, so $0\le z\le\lambda\le1$. Direct expansion gives

$$
f_T(w)=\frac32+\lambda-\frac{1-\lambda}{2}z+\frac{z^2}{8}
\ge\frac32+\frac{\lambda}{2}+\frac{\lambda^2}{2}.
$$

Subtracting $2R^2/23$ from the last expression gives $(5-9\lambda+19\lambda^2)/46>0$. This proves $R^2\le(23/2)E$.

## 5. Seven blocks

### Two arcs for the neighbors of block 4

Keep block $4$ fixed. Reduce $x$ to $x_0=(A-T)_+$, extending the right end of the second interval of block $3$ by the removed length. We have $x_0\le x$ since $A-x\le T$. All the moved mass was below $a$ and now lies above $a+1$, up to endpoints, because $x\le a$ and $A-x=a+1+(1-x-p)$. The decrease in $V_{23}$ equals the mass moved, whereas $V_{34}$ increases by at most that amount. The reflected operation reduces $y$ to $y_0=(B-T)_+$.

The laws of $Y_3$ and $T-Y_5$ are now uniform on the arcs $[A-1,A)$ and $[B-1,B)$ modulo $T$. The circle is only a device for describing densities on $[0,T)$, with all inversions and cuts still taken on the line.

Conversely every $u,p,q,v\in[b_0,1]$ permits these arrangements. For example $x_0\le 1-u$ follows from $p\ge2-T$, and $x_0+p\le1$ follows from $u\ge2-T$ and $p\le1$. Also $A-1=a+1-p\ge a$. Thus the wrapped part lies before $a$ and the unwrapped part has length $p$ inside $[a,a+1)$. The same statements hold under reflection.

### Minimizing the central cost

Define the signed integral

$$
Q_T(h)=\int_0^h \mathbf 1_{[0,1)}(r\bmod T)\,dr.
$$

Periodicity and reflection of the integrand about $1/2$ give $Q_T(h+T)=Q_T(h)+1$ and $Q_T(1-h)=1-Q_T(h)$. Counting arc lengths, for $0\le z\le T$ we get

$$
x_0+1-H_3(z)=Q_T(A-z),\qquad
y_0+H_5(z)=Q_T(B-T+z).
$$

Indeed the first left side equals $\phi(A-z)+\phi(A-z-T)$, which is $Q_T(A-z)$ since $1-T\le A-z\le T+1$. The second identity follows by reflection.

For a given $S$ write

$$
5-S=jT+d,\qquad j=\left\lfloor\frac{5-S}{T}\right\rfloor,\qquad 0\le d<T.
$$

We have $0\le j\le2$. The ratio is at most $5/2$ for $T\ge2$, and at most $4-3/T\le5/2$ for $1\le T\le2$ since $S\ge4b_0$.

Set $\xi=A-z$. Since $A+B-T=1+(j-1)T+d$, the positional cost of block $4$, including the two terms $x_0+y_0$, becomes

$$
Q_T(\xi)+Q_T(1+(j-1)T+d-\xi)=j+g(\xi),\qquad
g(\xi)=Q_T(\xi)-Q_T(\xi-d).
$$

The map $z\mapsto(A-z)\bmod T$ preserves length. The periodic function $g$ is absolutely continuous and

$$
g'(\xi)=\mathbf 1_{[0,1)}(\xi\bmod T)-
\mathbf 1_{[0,1)}((\xi-d)\bmod T)
\quad\text{a.e.}
$$

Away from the breakpoints in $[0,T)$ its slope is $+1$ on $(\max(0,d+1-T),\min(1,d))$ and $-1$ on $(\max(1,d),\min(T,d+1))$, and zero elsewhere. If $d=0$ or $T=1$ the function is constant. Otherwise the two slopes and the symmetry $g(1+d-\xi)=g(\xi)$ put the center of the maximum at $(1+d)/2$ and the center of the minimum half a turn away. A unit arc centered at the latter point is

$$
J=[(T+d)/2,(T+d)/2+1)\pmod T.
$$

Every value on $J$ is at most every value off $J$, up to endpoints. Thus filling $J$ at density one minimizes the integral under the density bound. Any mass removed from $J$ would have to be placed at a weakly higher cost. Pulling $J$ back by the same reflection gives at most two intervals on the line. Ties require no uniqueness assumption.

The function $g(\xi)$ is the length of the intersection of $[\xi-d,\xi]$ with $[0,1]$ on this circle. With $U,V$ independent uniform on $[0,1)$, take $\xi=(T+d)/2+U$. The condition $(\xi-V)\bmod T\in[0,d]$ gives

$$
\begin{aligned}
\int_J g(\xi)\,d\xi
&=\Pr\left(\frac{T-d}{2}\le |U-V|\le\frac{T+d}{2}\right)\\
&=\frac{(2-T+d)_+^2-(2-T-d)_+^2}{4}.
\end{aligned}
$$

Only the translates $[0,d]$ and $[T,T+d]$ contribute since $|U-V|\le1\le T$. The second line uses $\Pr(|U-V|\ge r)=(1-r)_+^2$ for $r\ge0$.

### Choosing the minimizing parameter

Denote the minimum inversion sum in the density problem at fixed $T$ by $D_7(T)$. The calculation gives

$$
D_7(T)=\min_{4(2-T)_+\le S\le4}
\left\{\frac{S^2}{8}+j+
\frac{(2-T+d)_+^2-(2-T-d)_+^2}{4}\right\}.
\tag{1}
$$

Indeed the packing and $K\ge S^2/8$ give the lower bound. For each admissible $S$, take $u=p=q=v=S/4$. The feasibility checks above, the two arcs for blocks $3,5$ and the pullback of $J$ for block $4$ realize the value in braces. At a change of $j$, the correction tends to $1$ as $d$ tends to $T$ from below, and equals $0$ at the next branch with $d=0$. Thus the objective is continuous on a compact interval.

**Choose a minimizer $S_*$ in (1).** For the rest of this section set $S=S_*$ and compute $j,d$ from that choice. It is the value at this minimizer that satisfies $D_7(T)\le E$ for the original input.

Put $R=7-T$, $L=2-T+d$ and $M=2-T-d$. Then $(j+1)R=7j+S+L$.

**If $M\le0$**, replace $L$ by $L_+$ and apply Cauchy–Schwarz to obtain

$$
(j+1)^2R^2
\le(49j+12)\left(j+\frac{S^2}{8}+\frac{L_+^2}{4}\right)
\le(49j+12)E.
$$

For $j=0,1,2$ we have $61(j+1)^2-4(49j+12)=(j-1)(61j-13)\ge0$.

**If $M>0$**, then $0\le d<2-T\le1$. Here $j=0$ would force $d=5-S\ge1$, so $j\in\{1,2\}$. The difference of squares in (1) now gives

$$
E\ge S^2/8+j+(2-T)d\ge S^2/8+j+d^2.
$$

Using $jR=7j-5+S+d$ and Cauchy–Schwarz gives

$$
j^2R^2\le\left(\frac{(7j-5)^2}{j}+9\right)E.
$$

After division by $j^2$ the two coefficients are $13$ and $99/8$, both less than $61/4$. This proves $R^2\le(61/4)E$.

## 6. Attainment on the line

The entries in each column are the supports of uniform laws. Use density $1/6$ in the six-block column and $1/14$ in the seven-block column, zero elsewhere.

| Block | Six blocks | Seven blocks |
|---|---|---|
| 1 | $[0,6)$ | $[0,14)$ |
| 2 | $[4,10)$ | $[10,24)$ |
| 3 | $[0,1)\cup[8,13)$ | $[20,34)$ |
| 4 | $[0,5)\cup[12,13)$ | $[0,7)\cup[30,37)$ |
| 5 | $[3,9)$ | $[3,17)$ |
| 6 | $[7,13)$ | $[13,27)$ |
| 7 | — | $[23,37)$ |

For any ordered cuts the retained intervals are disjoint. The enclosing lengths and the density bounds therefore give $T\le13/6$ and $T\le37/14$, respectively.

**Six blocks.** The five interior cuts $6,10,13,13,13$ retain lengths $6,4,3,0,0,0$, so $T=13/6$. The adjacent inversion areas are $(2,8,26,8,2)$. The outer triangle has area $2^2/2$, the next pair contributes $6\cdot1+2^2/2$, and the middle pair contributes $5\cdot5+2\cdot1^2/2$. Hence

$$
R=23/6,\qquad E=46/36=23/18,\qquad R^2/E=23/2.
$$

**Seven blocks.** The six interior cuts $14,24,34,37,37,37$ retain lengths $14,10,10,3,0,0,0$, so $T=37/14$. The adjacent inversion areas are $(8,8,106,106,8,8)$. The triangles have area $4^2/2$ and either middle comparison adds $14\cdot7$. Thus

$$
R=61/14,\qquad E=244/196=61/49,\qquad R^2/E=61/4.
$$

In the coordinates of (1) the latter example, after dividing positions by $14$, has $S=8/7$, $j=1$ and $d=17/14$. Both examples certify sharpness under the original linear cuts.

## 7. Relation to earlier work and scope of the search

The ordered cut objective has a statistical interpretation. With the probability CDFs from §2, define

$$
J_n=\frac{1}{n-1}\max_{c_1\le\cdots\le c_{n-1}}
\sum_{i=1}^{n-1}\bigl(F_i(c_i)-F_{i+1}(c_i)\bigr),\qquad
P_A=\frac{1}{n-1}\sum_{i=1}^{n-1}\Pr(X_i<X_{i+1}).
$$

[Nakas et al. (2013)](https://pubmed.ncbi.nlm.nih.gov/22949169/) discuss the multiclass Youden index and the role of compatible adjacent cutoffs. [Syring (2021), §2.1, equation (1)](https://arxiv.org/pdf/2108.04898#page=5) gives the ordered objective. Setting each weight to $1/2$ and multiplying the objective by $2/(n-1)$ gives $J_n$. Continuous CDFs let strictly increasing finite cuts approximate repeated or infinite cuts, so the supremum agrees with our maximum. The maximization is joint, as individually optimal cuts need not be ordered.

[Hsu and Chen (2016)](https://pubmed.ncbi.nlm.nih.gov/26250879/) use adjacent category comparisons to bound the hypervolume under the ROC manifold. [Maiti et al. (2019), §3.3](https://arxiv.org/pdf/1904.10046#page=8) display $P_A$ and the corresponding bounds on the probability of a fully ordered sample. Here the comparison is between $P_A$ and a deterministic choice of ordered cuts. Telescoping the retained probabilities and using the absence of ties yields

$$
1-J_n=\frac{R}{n-1},\qquad 1-P_A=\frac{E}{n-1}.
$$

Equivalently, the sharp coefficients in $(1-J_n)^2\le c(1-P_A)$ are $23/10$ and $61/24$, respectively.

The search covered ordered cutoffs, adjacent ranking probabilities, inversions, increasing subsequences and last passage. The arXiv comparison included the specific passages cited above. [Travers (2014)](https://arxiv.org/abs/1406.3911) studies inversion counts and increasing subsequence lengths for random permutations, a different setting from adjacent comparisons of prescribed laws. The original journal reports by Nakas et al. and Hsu and Chen were checked at abstract level. The recurrence is established work. Its use here is to produce bounded densities while preserving non-inversions, followed by the two central optimizations.

Coverage of other repositories was limited. On GitHub the [OptimalCutpoints documentation](https://github.com/cran/OptimalCutpoints/blob/master/man/optimal.cutpoints.Rd) describes the binary Youden criterion. The GitHub check was partial. On Hexagon the abstracts inspected concerned [RSK shapes with prescribed margins](https://hexagonmath.org/2612.02138v1) and [increasing subsequences of Luce permutations](https://hexagonmath.org/2612.00170v1). Zenodo searches for the Youden index, cutpoints and ordinal ROC analysis reached only a conference abstract snippet of possible relevance. The record could not be inspected. The material checked did not establish a prior instance of the two sharp inequalities. This limited search leaves priority open.
