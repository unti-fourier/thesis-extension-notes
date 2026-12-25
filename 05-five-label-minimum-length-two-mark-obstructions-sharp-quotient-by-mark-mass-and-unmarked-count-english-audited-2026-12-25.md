# The sharp quotient at fixed marked mass and unmarked count for minimum-length two-mark obstructions

*Extension 5 · Five-label ordered trimming · English research manuscript · Work in progress · 25 December 2026*

**Status.** The fixed-parameter quotient formulas and attainment conditions passed independent written mathematical review with the correction incorporated in §6.1. The comparison giving the two switches for one unmarked occurrence was also checked independently. The independent written mathematical audit of the complete English WIP returned **PASS**. A separate reviewer’s final comparison of this edition with the original WIP is pending. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty, priority, public availability of the cited editions and other publication dependencies remain unverified.

## Abstract

Two marked atoms of the same label share a mass $a$. We fix both $a$ and the number $k$ of other occurrences of that label. We study the shortest words on which the formula using the two aggregate optima fails at some positive split. For each feasible pair we determine the supremum of the squared removed mass divided by the sum of the four adjacent inversion probabilities. We also decide when positive masses attain the supremum. With one unmarked occurrence the maximizing expression changes twice, and attainment starts strictly above $a=1/2$. With three occurrences the supremum can equal the global value $71/13$ without being attained. Four occurrences suffice to attain that value for every $0<a\le15/22$.

## 1. The class and the answers

### 1.1. Ordered trimming and the two marks

Let $X_i$ have finitely supported probability law $P_i$ on the real line for $1\le i\le5$, with the five variables independent. Each row has total mass one. Combine atoms of the same label at the same position, omit zero weights and sort by position. List different labels at a tie in increasing order. In this **physical word** a letter $i_z$ has label $i$ and mass $z$. Equal labels at distinct positions count separately even when consecutive.

For $-\infty=c_0\le c_1\le\cdots\le c_5=+\infty$ put
$$
 T=\max_c\sum_{i=1}^5 P_i([c_{i-1},c_i]\cap\mathbb R),\qquad
 R=5-T,\qquad E=\sum_{i=1}^4\Pr(X_i>X_{i+1}). \tag{1}
$$
We take $E>0$. The closed cuts retain a subsequence with nondecreasing labels. Conversely, placing each internal cut at the last selected position with label at most its index, or at $-\infty$ if there is none, retains any given nondecreasing subsequence. Thus $T$ is the maximum weight of a nondecreasing subsequence. The quantity $E$ sums the products of weights for occurrences of $i+1$ preceding $i$. These conventions preserve both statistics when the expanded positions are replaced by distinct increasing ranks [F, §1], [A, §1.1].

Mark two occurrences of label $\lambda$ at indices $e<f$. Fix the unmarked weights and the order. Give the earlier and later marks weights $x,a-x$, respectively, with $0<x<a$. Write $T(x)$ for the resulting optimum in (1). Let $k$ count the other occurrences of $\lambda$ and put $p=1-a$. The feasible pairs are
$$
 (a,k)=(1,0)\qquad\text{or}\qquad 0<a<1,\quad k\in\mathbb Z_{\ge1}.
$$
We require $|\rho_i-\lambda|>1$ for the label $\rho_i$ at each index $e<i<f$. This is an open interval of **indices after expansion**, including entries from ties [C, §§1–2].

In the two aggregate words place all of $a$ at one mark and delete the other. Write $U=T(a)$ and $V=T(0)$ for the optima with the earlier and later mark, respectively. An **obstruction** is a choice of order, unmarked weights and total $a$ for which
$$
 T(x)=\max\{\min(U,V),\,U-a+x,\,V-x\} \tag{J1}
$$
fails for at least one positive split. By [M, Theorem 1] and [C, Proposition 2] the shortest length is $8+k$, even with $a$ prescribed. Denote by $\mathcal O(a,k)$ the class of these minimum-length obstructions. Our object is
$$
 S(a,k)=\sup_{\substack{\mathsf W\in\mathcal O(a,k)\\0<x<a}}
          \frac{(5-T_{\mathsf W}(x))^2}{E_{\mathsf W}} . \tag{2}
$$
The index condition makes each adjacent-label comparison the same for both marks, so the denominator is independent of $x$. In particular a neighboring atom of weight $z$ inverted with the marks contributes $zx+z(a-x)=za$. We allow every positive split in (2). Section 2 shows that on each obstruction a best split itself violates (J1).

### 1.2. Supremum and attainment

Theorem 1 of [Q] gives the maximum $71/13$ over the union of the classes in (2). The next theorem resolves the individual classes. Define
$$
 \begin{aligned}
 N_0&=\frac{169}{32},\qquad N_*=\frac{169}{31},\qquad
 z=\min(p,1/4),\qquad N(p)=\frac{169/16}{2-z(1/2-z)},\\
 f(y)&=\frac{(3+y)^2}{2-2y+7y^2},\qquad
 L(a)=\frac{(3+a)^2}{2-a+3a^2},\qquad y_*=\frac5{22}.
 \end{aligned} \tag{3}
$$

**Theorem 1.** For $k=0$ the only feasible total is $a=1$, and $S(1,0)=N_0$ is attained.

For $k=1$ put
$$
 y_1=\min(1/4,a/3),\qquad y_2=\min(1/4,a/2),\qquad
 y_3=\min(1/3,(1+p)/4,a).
$$
Define the four candidate values by
$$
 \begin{aligned}
 C_1&=\frac9{2-ap},& C_2&=\frac{(3+y_1)^2}{2-p(a-2y_1)},\\
 C_3&=\frac{(3+y_2)^2}{2},& C_4&=\frac{(3+y_3)^2}{2+py_3}.
 \end{aligned} \tag{4}
$$
Let $\lambda_1,\lambda_2$ be the respective zeros in $(0,1)$ of the two polynomials
$$
 G_1(a)=12-26a-11a^2-a^3,\qquad G_2(a)=-450+1083a-475a^2. \tag{5}
$$
Then $S(a,1)=\max_{1\le i\le4} C_i$ with exactly the following maximizing terms.

| Marked total | Maximizing terms | Attained |
|---|---|---|
| $0<a<\lambda_1$ | $C_1$ | No |
| $a=\lambda_1$ | $C_1=C_3$ | No |
| $\lambda_1<a\le1/2$ | $C_3$ | No |
| $1/2<a<\lambda_2$ | $C_3$ | Yes |
| $a=\lambda_2$ | $C_2=C_3$ | Yes |
| $\lambda_2<a<1$ | $C_2$ | Yes |

For $k\ge2$ set
$$
 a_0=\frac{361-\sqrt{35321}}{950},\qquad
 Y=\max(a/3,y_*),\qquad Y_3=\min(a,Y).
$$
In the table below the third column gives the supremum and the last column gives the exact condition for attainment.

| Unmarked mass | Count | $S(a,k)$ | Attained |
|---|---|---|---|
| $0<p\le1/4$ | $k\ge2$ | $N(p)$ | Always |
| $1/4<p<3/4$ | $k=2$ | $\max\{N_*,f(a/3)\}$ | Always |
| $3/4\le p<1$ | $k=2$ | $\max\{N_0,L(a)\}$ | $a\le a_0$ |
| $1/4<p<1$ | $k=3$ | $\max\{N_*,f(Y_3)\}$ | $a\notin(59/288,5/22]$ |
| $1/4<p<1$ | $k\ge4$ | $f(Y)$ | Always |

**Corollary 2.** A positive split in the prescribed class attains $71/13$ exactly in the following ranges.
$$
 \begin{array}{c|l}
 k&\text{marked totals giving attainment}\\ \hline
 0,1&\text{none}\\
 2&a=15/22\\
 3&5/22<a\le15/22\\
 k\ge4&0<a\le15/22
 \end{array} \tag{6}
$$
At $(a,k)=(5/22,3)$ the supremum is $71/13$ and there is no maximizer.

## 2. From split mass to retained mass

### 2.1. The crossing and the length restriction

For $i,j\in\{0,1\}$ let $A_{ij}$ maximize the weight of selected unmarked letters in a nondecreasing subsequence whose decisions to take the first and second marks are $i,j$. Exclude both marked weights. These decisions constrain subsequences, since cuts can retain extra letters [F, §8, (14)]. Put $B=\max(A_{00},A_{11}+a)$. As in [A, §§2, 5.1] and [Q, §2.1],
$$
 \begin{aligned}
 T(x)&=\max\{A_{00},A_{10}+x,A_{01}+a-x,A_{11}+a\}\\
     &=\max\{B,U-a+x,V-x\},\\
 U&=\max(B,A_{10}+a),\qquad V=\max(B,A_{01}+a).
 \end{aligned} \tag{7}
$$
Indeed, deleting marks gives $A_{00}\ge\max(A_{10},A_{01})$, and the extra terms $B-a+x,B-x$ in the second maximum are at most $B$. Thus $B\le U,V\le B+a$. If $B=\min(U,V)$ then (J1) holds. Otherwise $B<\min(U,V)$, so $|U-V|<a$. The crossing in (7) gives
$$
 x_*=\frac{a+V-U}{2}\in(0,a),\qquad
 T_*=\min_{0<x<a}T(x)=T(x_*)=\max\left\{B,\frac{U+V-a}{2}\right\}<\min(U,V). \tag{8}
$$
This proves the obstruction test. Since $T(x)\le5$ and $E$ stays fixed, $x_*$ maximizes the quotient for the given word. With $R(x)=5-T(x)$ we use
$$
 y=2-T_*,\qquad D=2-E,\qquad
 \frac{R(x)^2}{E}\le \frac{(3+y)^2}{2-D}. \tag{9}
$$

Hereafter $\mathcal L,\mathcal G,\mathcal R$ are the segments before, between and after the marks. On an obstruction $A_{10},A_{01}>A_{11}$. If the gap had labels on only one side of $\lambda$, one could insert the missing mark into every subsequence of one of these two single-mark states. Hence $\lambda=3$ and the gap contains both 1 and 5 and nothing else. Write $\ell,r$ for the unmarked masses of label 3 in $\mathcal L,\mathcal R$, with $\ell+r=p$. Write $u$ for the optimum in $\mathcal L$ restricted to labels at most 3, and $v$ for the optimum in $\mathcal R$ restricted to labels at least 3. Let $I$ be the mass of 1 before the second mark and $F$ the mass of 5 after the first. By taking both marks or exactly one and using the strict inequalities above,
$$
 A_{11}=u+v,\qquad A_{10}=u+F,\qquad A_{01}=I+v,\qquad u<I,\quad v<F. \tag{10}
$$
In fact the two single-mark optima before simplification are $u+\max(v,F)$ and $\max(u,I)+v$.

The length argument of [M, §3.1], [C, §3.1] and [Q, §2.2] forces at least three letters on each of the row pairs $\{1,2\}$ and $\{4,5\}$. For example, if 4 and 5 were singletons, the 5 would be in the gap and the 4 in $\mathcal L$ since $v<1$. They give $A_{00}\ge2$, while $v\le p$ gives $V=I+v+a\le2$. This contradicts (8). Reversing the word and replacing each label $i$ by $6-i$ exchanges the pairs and preserves the quotient, with $x$ replaced by $a-x$. We call this operation reflection. At length $8+k$ both pairs therefore have exactly three letters. Existence at this length for every feasible pair is also explicit in [C, §3.2, (13)–(17)].

### 2.2. Orders and notation used in the proof

We use the order reduction [Q, §3.1, (10)]. In the projection onto rows 1 and 2, list the three segments separated by slashes. The possible projections are
$$
 \mathrm A:\ 2_b\,/\,1_1\,/\,2_{1-b},\qquad
 \mathrm B:\ 1_b\,/\,1_{1-b}\,/\,2_1,\qquad
 \mathrm C:\ \varnothing\,/\,1_{1-\sigma}\,/\,2_1\,1_\sigma .
$$
All split parameters lie in $(0,1)$. The upper projections onto rows 4 and 5 are the reflected versions, with $d$ in place of $b$. In particular upper A and B are $4_{1-d}\,/\,5_1\,/\,4_d$ and $4_1\,/\,5_{1-d}\,/\,5_d$. Up to reflection the orders are AA, BA, BB and CA, with the lower projection named first. The projections do not prescribe the interleaving of the two sides. In these orientations $F=1$, and $I=1$ except that $I=1-\sigma$ in CA.

The early 4 is in $\mathcal L$ and the late 2 in $\mathcal R$. The next four variables denote masses of unmarked 3's. Let $t$ be the mass before the early 4 and $s$ the mass after the late 2. For lower A or B, $j$ counts the mass before the projected letter of weight $b$ in $\mathcal L$. For upper A or B, $n$ counts the mass after the projected letter of weight $d$ in $\mathcal R$. In particular
$$
 0\le t,j\le\ell,\qquad 0\le s,n\le r,\qquad m=t+s\le p.
$$
Write $h_+=\max(h,0)$, $q_L=(b-j)_+$ when $b$ is present and $q_R=(d-n)_+$. In AA, $u=\ell+q_L$, $v=r+q_R$. Formula (10) and [Q, (11), (14)] give
$$
 \begin{aligned}
 U&=2-r+q_L,\quad V=2-\ell+q_R,\quad A_{11}+a=1+q_L+q_R,\\
 D&=(1-d)t+(1-b)s-bj-dn\\
  &=m(1-b-d)+b(t-j)+d(s-n).
 \end{aligned} \tag{11}
$$
The last two lines follow by summing the inverted products in (1). We will only need estimates for $D$ paired with constraints on $T_*$.

### 2.3. Retention constraints for AA

For $y>0$ the gap in AA must read $5_1\,1_1$, since the opposite order would retain two units. The early 4 together with all preceding 3's and the 5 retains $2-d+t$. The reflected selection retains $2-b+s$. Taking the single-mark states at $x_*$, using $T_*<U,V$ and then the crossing bound in (8) gives
$$
 \begin{aligned}
 d&\ge y+t,\quad b\ge y+s,\quad
 u+x_*\le1-y,\quad v+a-x_*\le1-y,\\
 q_L&>r-y,\qquad q_R>\ell-y,\\
 q_L+q_R&\le1-2y,\qquad j+n\ge m+4y-1,\qquad y\le1/2 .
 \end{aligned} \tag{12}
$$
For the last line, $(U+V-a)/2=(3+q_L+q_R)/2$ and $j+n\ge b+d-q_L-q_R$. Positivity of both marks gives $u,v<1-y$. If $\ell=p$ then $y<a$ and $d>p-y$. If also $j=0$, we have $u=p+b$, so $2y<a$.

If $j<t$, the early 2 precedes the early 4. Before taking that 4 one can choose the better of all $t$ units of 3's and the early 2 followed by $t-j$ units. This gives the first implication below, and reflection gives the second.
$$
 j<t\ \Longrightarrow\ d\ge y+t+q_L,\qquad
 n<s\ \Longrightarrow\ b\ge y+s+q_R. \tag{13}
$$
When we choose the orientation $d\ge b$, (13) forces $n\ge s$, since otherwise $b\ge y+s+d-n>d$. We will specify when that orientation is used.

## 3. Zero or one unmarked occurrence

### 3.1. Initial bounds and the case $k=0$

The bounds in [Q, §§4.1–4.3] place BA and CA strictly below $36/7$ and BB strictly below $16/3$. In BB the argument gives $D=t+s\le p$, $D<2a$ and $T_*\ge2+\max(t,s)$. Hence for $p\le1/4$ or $a\le1/4$ the increasing bound $(3-D/2)^2/(2-D)$ is at most $121/24<N_0$. In AA with $y\le0$, [Q, §5.1] gives a quotient below $36/7$ as well. These bounds suffice for $k=0$ and for the comparisons with the entries for $k\ge2$.

For $k=0$ we have $p=0$. In AA, (11) gives $D=0$ and (12) gives $y\le1/4$ when positive. The word
$$
 4_{3/4}\ 2_{1/4}\ 3_{1/2}\ 5_1\ 1_1\ 3_{1/2}\ 4_{1/4}\ 2_{3/4}
$$
with both 3's marked gives $B=T_*=7/4$ and $U=V=9/4$. This proves the assertion for $k=0$.

For $k=1$ we sharpen the comparisons as follows.

**BB.** At most one of $t,s$ is positive, so $T_*\ge2+D$. Since $(3-D)^2\le(9/2)(2-D)$ for $0\le D<2/3$, the quotient is at most $9/2<C_1$.

**BA.** By [Q, §4.2] the late 4 precedes the late 2, $T_*\ge2$, $d>\ell+s+n\ge m$ and $D\le m(1-d)$. Here $m$ is zero or $p$. In either case $D<ap$ and the quotient is strictly below $C_1$.

**CA.** When $p\le1/2$, $36/7<C_3=N_0$. For $p\ge1/2$ use [Q, §4.3]. We have $y>r$, $d\ge y+t$, $\sigma\ge y+s$, and $V=2-\sigma-\ell+q_R$. If $\ell=p$ then $u=p$, so $y<a$ by taking the first mark with the 5. Also $V>T_*$ gives $d>p$. For $t=p$ the inequality $d\ge y+p$ yields $D=(1-d)p-\sigma\le ap-(1+p)y$. For $t=0$ the same bound follows from $D=-\sigma\le-y$ and $y<a$. Thus the quotient is below $C_1$ since $(6+y)(2-ap)<9(1+p)$. If $r=p$, then $t=0$ and $y>p\ge1/2$. The bound in [Q, §4.3] before maximizing over $t$ gives $D\le-2y^2$. The function $(3+y)^2/(2+2y^2)$ decreases for $y\ge1/2$. Its value at $p$ is below $C_1$ because
$$
 9(2+2p^2)-(3+p)^2(2-ap)=p(-3+13p-5p^2-p^3)>0 .
$$
The factor in parentheses is concave and positive at $1/2$ and 1.

### 3.2. The four candidates when $k=1$

In AA reflect to put the single unmarked 3 in $\mathcal L$. Now $\ell=p$, $r=s=n=0$ and $t,j\in\{0,p\}$. If $y\le0$, (11) and $V>T_*\ge2$ give $d>p$ and $D<ap$, hence a strict bound by $C_1$. Suppose $y>0$.

**Case $t=p$.** If $j=p$, then $d\ge p+y$ and $b\ge y$. If $j=0$, (13) gives $d\ge p+y+b$. In both cases $D\le p(a-2y)$. Also $d+q_L\ge p+y+(y-p)_+$, so $d+q_L\le1-2y$ implies both $3y\le a$ and $4y\le1$. We obtain
$$
 \frac{R(x)^2}{E}\le \frac{(3+y)^2}{2-ap+2py},\qquad 0<y\le y_1. \tag{14}
$$
The derivative on the right has the sign of $2-ap-3p+py$, which is strictly increasing in $y$. The fraction therefore has its maximum on $[0,y_1]$ at an endpoint. The endpoint values are $C_1,C_2$. If $C_1>C_2$, every $y>0$ in (14) gives a value strictly below $C_1$.

**Case $t=j=0$.** Here $D=0$, $2y<a$ by (12), and $b+d\le1-2y$ forces $y\le1/4$. The quotient is bounded by $C_3$. The endpoint $y=a/2$ is impossible for any positive split.

**Case $t=0,\ j=p$.** Now $D=-bp\le-yp$. We have $y<a$ and $y+(y-p)_+\le1-2y$, so $3y\le1$ and $4y\le1+p$. The quotient is at most $C_4$ because $(3+y)^2/(2+py)$ increases with $y$.

### 3.3. Positive words and limiting splits

Use successive distinct positions in the word
$$
 \mathsf P\quad 3_x\quad 5_1\quad 1_1\quad 3_{a-x}\quad 4_{1-c}\quad 2_{1-y}. \tag{15}
$$
In this and subsequent constructions the two 3's immediately flanking $5_1\,1_1$ are the marks. The letter $4_c$ in $\mathsf P$ has mass $c=1-d$. The last column specifies the range of $y$ in each construction.

| Term | $\mathsf P$ | $c$ | $x$ | Range |
|---|---|---|---|---|
| $C_2$ | $3_p\,4_c\,2_y$ | $a-y$ | $2y$ | $0<y\le y_1$ |
| $C_3$ | $4_c\,2_y\,3_p$ | $3y$ | $a-2y$ | $0<y\le y_2$, $2y<a$ |
| $C_4$ | $4_c\,3_p\,2_y$ | $2y+(y-p)_+$ | $1-y-\max(p,y)$ | $0<y\le y_3$, $y<a$ |

All displayed weights are positive, and the total for each label is one. In the last row of the table $a-x=y+(y-p)_+$. In the first and third rows $u=\max(p,y)$, and in the second $u=p+y$. In each case $v=1-c$. The unrestricted prefix optimum is respectively $\max(p+c,y)$, $\max(c,p+y)$ and $\max(c,p,y)$. Each is at most $1-y$, as is the suffix optimum $\max(1-c,1-y)$. With neither mark selected, taking the 5 excludes the suffix, and taking the 1 excludes the prefix. Taking neither gives at most $2(1-y)$. The 1 and the final 2 realize $2-y$. We obtain
$$
 (A_{00},A_{10},A_{01},A_{11})=(2-y,1+u,2-c,1+u-c). \tag{16}
$$
Substitution of the indicated $x$ gives $T(x)=B=2-y<\min(U,V)$, so $T_*=2-y$. Formula (11) gives the quotient functions in §3.2, with equality in the corresponding bound at this $y$.

Taking $y=y_1$ realizes $C_2$ for every $a$, and letting $y\downarrow0$ in the same construction approaches $C_1$. The $C_3$ construction reaches $y_2$ precisely for $a>1/2$, and the $C_4$ construction reaches $y_3$ precisely for $a>1/3$. Otherwise let $y$ tend to the indicated upper endpoint from below. The strict inequalities in §3.2 rule out the missing endpoints in their respective cases. These statements concern how the individual expressions arise. Attainment of the supremum depends on all terms tied for the largest value. This proves the four-term supremum.

### 3.4. Comparing the four terms

On $(0,1)$ the polynomial $G_1$ is strictly decreasing and $G_2$ strictly increasing. Evaluating (5) at the following rational endpoints gives the signs $+,-$ and $-,+$, respectively.
$$
 0.3936367991<\lambda_1<0.3936367992,\qquad
 0.5465089900<\lambda_2<0.5465089901.
$$
For $0<a\le1/2$, clearing positive denominators gives
$$
 \begin{aligned}
 8(2-ap)(C_1-C_3)&=aG_1(a),\\
 3(6-ap)(2-ap)(C_1-C_2)&=a\bigl(\tfrac32G_1(a)+a-a^2/2+a^3/2\bigr),\\
 24(6-ap)(C_3-C_2)&=a\bigl(-3G_1(a)+4a\bigr).
 \end{aligned} \tag{17}
$$
Thus $C_2$ is strictly below the larger of $C_1,C_3$ even at their tie. For $1/2\le a\le3/4$,
$$
 C_1\le36/7<C_3=N_0,\qquad 96(6-ap)(C_2-C_3)=G_2(a). \tag{18}
$$
For $3/4\le a<1$ we have $C_1<C_3<C_2$ since $y_1=1/4$ and $p(a-1/2)>0$.

For completeness $y_3$ equals $a$, $1/3$ and $(2-a)/4$ on the three intervals separated by $1/3$ and $2/3$. The comparisons below follow by substitution. Each polynomial in the last column has the sign of the indicated difference after positive factors are removed.

| Range | Comparison | Sign check |
|---|---|---|
| $0<a\le1/3$ | $C_1>C_4$ | $a(6-14a-5a^2-a^3)$ |
| $1/3\le a\le1/2$ | $C_1>C_4$ | $-11+73a-100a^2$ |
| $1/2\le a\le2/3$ | $C_3>C_4$ | $C_4\le100/19<169/32$ |
| $2/3\le a\le3/4$ | $C_3>C_4$ | $(1-a)(122-161a)$ |
| $3/4\le a<1$ | $C_2>C_4$ | $p(299-463p-102p^2-4p^3)$ |

The first parenthesis decreases to a positive value. The quadratic in the second row is concave with positive endpoint values. In the last two rows use $a\le3/4$ and $p\le1/4$, respectively. Thus $C_4$ never ties for the maximum. Equations (17)–(18) give the two switches in Theorem 1. At $\lambda_1$ both maximizing endpoints are excluded. At $\lambda_2$ both are realized. Together with the strict bound in (14) when $C_1>C_2$, this proves that attainment is equivalent to $a>1/2$.

## 4. Bounds that retain the unmarked mass

For the rest of the proof $k\ge2$. The proposed bounds in Theorem 1 are at least $N_0$ when $p\le1/4$ or $a\le1/4$. Elsewhere they are at least $N_*$, as also follows from (24) below. Section 3.1 leaves only AA with $y>0$. Orient by $d\ge b$ in this section.

### 4.1. The bound $N(p)$

Call the range
$$
 0<y<1/4,\qquad 0<j<t,\qquad t>b \tag{19}
$$
exceptional. Outside (19), [Q, §5.3, (20)–(21)] gives
$$
 \begin{aligned}
 D&\le m(1-2y-m) &&(0<y<1/4),\\
 D&\le m(1-2y-m)-y(4y-1) &&(1/4\le y\le1/2).
 \end{aligned} \tag{20}
$$
For the first bound use (11)–(13) and $n\ge s$. If $j<t$ and either $j=0$ or $t\le b$, then $b(t-j)\le m q_L$. In the second range $b(t-j)+d(s-n)\le b(m-j-n)\le-y(4y-1)$.

Keep $m\le p$ in the first range, and $m\le p+1-4y$ in the second by (12). Maximizing the two quadratics over these relaxed intervals gives
$$
 m_y=\begin{cases}
 \min(1/2-y,p)&0<y<1/4,\\
 \min(1/2-y,p+1-4y)&1/4\le y\le1/2 .
 \end{cases} \tag{21}
$$
We use only feasible $y$, for which the upper limit is nonnegative. Let $G(y)$ denote the corresponding right side of (20) at $m_y$. The derivative of $(3+y)^2/(2-G(y))$ has the sign of $2(2-G)+(3+y)G'$ on each smooth piece. For $y<1/4$, $G'=-2m_y$ and the sign expression is $4-8m_y+2ym_y+2m_y^2>0$. For $y>1/4$ the two possibilities are $G'=-6y$ and $G'=6m_y-3$, both at most $-3/2$. Since $G\ge-y(4y-1)$, the sign expression is at most $8y^2-7y/2-1/2<0$ on $[1/4,1/2]$. The bounds join continuously, so their common maximum occurs at $y=1/4$ with $m_y=z$. This gives $N(p)$, which equals $N_*$ for $p\ge1/4$.

### 4.2. Exceptional orders

In (19) there is positive unmarked mass both before the early 2 and between that 2 and the early 4. The estimate [Q, §6.1, (24)–(25)] is
$$
 \begin{aligned}
 D\le{}&t(1-y-t)-y^2+s(1-4y-t-2s)\\
       &\quad -(y+t)(t+3y-1-s)_+ .
 \end{aligned} \tag{22}
$$
Indeed $D=m(1-d)-bs-bj-d(n-s)$, $d\ge y+t+q_L$, and $bj+m q_L\ge b^2$ since $m\ge t>b$. Also $n\ge s$ and $n\ge t+3y-1+2q_L$ by (12)–(13). Using $b\ge y+s$ gives (22).

For $0<y\le1/5$, [Q, (26)] gives a quotient at most $256/47<N_*$. For $1/5\le y<1/4$ the completed squares in [Q, (27)–(28)] bound (22) by $2y-7y^2$, with equality only when $s=0$ and $t=1-3y$. Therefore in the latter range
$$
 \frac{R(x)^2}{E}\le f(y),\qquad
 71(2-2y+7y^2)-13(3+y)^2=(22y-5)^2. \tag{23}
$$
Direct comparison for $0\le y\le1/4$ gives
$$
 \operatorname{sgn} f'(y)=\operatorname{sgn}(10-44y),\qquad
 f(y)>N_*\quad\Longleftrightarrow\quad \frac{59}{288}<y<\frac14. \tag{24}
$$
Indeed $31(3+y)^2-169(2-2y+7y^2)=-59+524y-1152y^2$.

We need a sharper bound if there is too little unmarked mass to reach $t=1-3y$. Suppose $1/5\le y<1/4$ and $p<1-3y$, equivalently $y<a/3$. Since $t>y$, the term with factor $s$ in (22) is nonpositive. The function $t(1-y-t)$ increases up to $(1-y)/2\ge1-3y$. Thus
$$
 D\le p(1-y-p)-y^2,\qquad
 \frac{R(x)^2}{E}\le H_p(y):=\frac{(3+y)^2}{2-p(1-y-p)+y^2}. \tag{25}
$$
The derivative of $H_p$ has the sign of $4-5p+2p^2-(p+6)y$, positive here since $p\le2/5$, $y\le1/4$. At $y=a/3$ the right side agrees with $f(a/3)$.

For $p>1/4$, (24)–(25) now give a common upper bound $f(Y)$ in (19). Indeed $a/3<1/4$, and below $a/3$ in the range of (25) we can increase $y$ to $a/3$ in that bound. On $[a/3,1/4]$ the maximum of $f$ occurs at $Y=\max(a/3,y_*)$. Values with $y\le1/5$ are already below $N_*\le f(Y)$.

For $k=2$ in (19) the two required letters exhaust the unmarked count. In particular $\ell=t=p$ and $r=s=n=0$. Now $q_R=d\ge y+p$, so (12) gives the **general bound** $y\le a/3$. For $1/4<p<3/4$, apply (25) below $a/3$ when $y\ge1/5$ and (23) at $a/3$ in that range. Together with the small-$y$ estimate this gives at most $\max\{N_*,f(a/3)\}$. Equality in the bound by $f(y)$ in (23) requires $t=1-3y$, which forces **$y=a/3$** when $k=2$. The range $p\ge3/4$ for this count needs the more precise argument in §6.

### 4.3. The range $0<p\le1/4$

We show that even (19) gives at most $N(p)$ here. If $y<1/12$, [Q, §5.1] gives $D\le m(1-m)\le p(1-p)\le3/16$. Thus the quotient is at most $(37/12)^2/(2-3/16)<N_0$.

If $y\ge1/12$, drop the last term in (22). Subtracting the remaining expression from $m(1-y-m)-y^2$ gives $s(3y-t+s)\ge0$, since $t\le p\le1/4$. Since $m\le p\le1/4<(1-y)/2$, increasing $m$ to $p$ gives (25) again. Here $y<t\le p$, and the derivative test in (25) is positive up to $y=p$ for $p\le1/4$. This gives $H_p(y)\le H_p(p)=L(p)\le N(p)$. The last comparison follows by clearing denominators,
$$
 169(2-p+3p^2)-16(3+p)^2\bigl(2-p(1/2-p)\bigr)
 =(1-4p)(50-89p+23p^2+4p^3)\ge0 .
$$
This proves the first upper bound for $k\ge2$.

## 5. Constructions and the count of available letters

All constructions use distinct increasing positions. A zero unmarked block is omitted. A positive unmarked block of 3's may be divided into any prescribed positive number of consecutive letters at distinct positions. In each conditional subsequence maximum one may take the entire block whenever any part is taken, and all its comparisons with other labels are unchanged. This realizes every larger count at the required length $8+k$ without changing the quotient. Neither mark is subdivided.

For these AA words the middle is always $3_x\,5_1\,1_1\,3_{a-x}$. For $y>0$, if the unrestricted optima of the left and right segments are both at most $1-y$ and the final 2 has mass $1-y$, then $A_{00}=2-y$ by the argument for (16). In particular, when
$$
 u+x=v+a-x=1-y,\qquad 0<x<a, \tag{26}
$$
we have $u,v<1=I=F$. The single-mark maxima before simplification in §2.1 then give (10), so $A_{11}+a=2-2y$, $U=2-y+a-x$ and $V=2-y+x$. Thus the word is an obstruction and $T(x)=T_*=2-y$.

### 5.1. Attaining $N(p)$ and $N_0$

Take $y=1/4$, $b=1/4$, $d=1/4+z$ and $\ell+r=p$ with $\ell\ge z$. Use
$$
 \mathcal L=3_z\ 4_{1-d}\ 2_b\ 3_{\ell-z},\qquad
 \mathcal R=3_r\ 4_d\ 2_{1-b}. \tag{27}
$$
Here $t=j=z$, $s=n=0$, $u=\ell+1/4-z$ and $v=r+1/4+z$. The unrestricted optima are $\max(3/4,u)$ and $\max(3/4,v)$. Since $u+v=p+1/2$, we can take $x=3/4-u$, $a-x=3/4-v$ whenever $u,v<3/4$. This gives (26) and $D=z(1/2-z)$ by (11).

* For $0<p\le1/4$ take $\ell=z=p$ and $r=0$. This realizes $N(p)$, with the unmarked block divided to give the specified $k$.
* For $1/4<p<3/4$ take $\ell=p$, $r=0$ and $z=1/4$. Two positive unmarked blocks suffice for $N_*$.
* For $3/4\le p<1$ take $p-3/4<r<1/4$ and $\ell=p-r$. Then $\ell>z=1/4$, $\ell<3/4$ and $r<1/4$. Three blocks suffice for $N_*$, so this construction applies for $k\ge3$.

For $k=2$ and $p\ge3/4$ a different word gives $N_0$. Take $\ell=r=p/2$, $b=d=1/4$ and
$$
 \mathcal L=4_{3/4}\ 2_{1/4}\ 3_\ell,\qquad
 \mathcal R=3_r\ 4_{1/4}\ 2_{3/4},\qquad x=a/2 . \tag{28}
$$
Both segment optima are $3/4$, $u=v=p/2+1/4$ and (26) holds. We have $t=j=s=n=0$, so $D=0$.

### 5.2. Attaining the bound $f(y)$

For an exceptional order to attain the bound in (23) at $1/5\le y<1/4$, the inequalities in [Q, (24)–(25), (27)–(28)] require
$$
 s=n=0,\qquad b=j=y,\qquad d=1-2y,\qquad t=1-3y . \tag{29}
$$
Indeed $s=0$ and $t=1-3y$ follow from the completed squares. Equality when $b$ is replaced by $y+s$ requires $b=y$. Since $m>b$, equality in $bj+m q_L\ge b^2$ requires $j=b$. Now $q_L=0$, so the bound on $d$ must be tight at $d=y+t$. Finally the positive part in (22) vanishes and equality requires $d(n-s)=0$.

These values determine the order once the zero blocks are omitted, up to subdivision of the unmarked blocks and reflection. The 3's before the early 2 have total mass $y$, and those between the early 2 and the early 4 have total mass $1-4y$. On the right, the late 4 precedes the late 2, since the opposite order would give $b\ge y+s+q_R>d$ by the reflected subsequence in [Q, (16)]. All right-hand 3's precede them. Thus use
$$
 \begin{aligned}
 &3_y\ 2_y\ 3_{1-4y}\ 4_{2y}\ 3_{\ell-t}\ 3_x\ 5_1\ 1_1\ 3_{a-x}\ 3_r\ 4_{1-2y}\ 2_{1-y},\\
 &\ell+r=p,\qquad \ell\ge t,\quad r\ge0,\qquad
 x=1-y-\ell,\qquad a-x=y-r .
 \end{aligned} \tag{30}
$$
Here $u=\ell$, $v=r+1-2y$. The crossing bound in (12) is tight, so the two inequalities for the split must both be equalities at any maximizing split in this equality case. Indeed the two left sides sum to $u+v+a=2-2y$. This forces the split in (30). Its strict positivity is exactly
$$
 \ell<1-y,\qquad r<y. \tag{31}
$$
Conversely, under (31) the left and right optima are $\max(t+2y,\ell)=1-y$ and $\max(r+1-2y,1-y)=1-y$. The row totals are one. Equation (26) holds, and (11) gives $D=t(2y)-y^2=2y-7y^2$. The quotient is $f(y)$.

The number of unmarked letters needed before any further subdivision is
$$
 2+\mathbf1_{\{\ell>t\}}+\mathbf1_{\{r>0\}}. \tag{32}
$$
Both original blocks are positive because $0<y<1/4$. This count explains why the bound depends on $k$.

### 5.3. Applying the constructions

For $k=2$ and $1/4<p<3/4$, (27) attains $N_*$. Whenever $f(a/3)\ge N_*$, (24) gives $59/288\le a/3<1/4$. Take $y=a/3$ in (30). Then $\ell=t=p$ and $r=0$, and (31) holds. Thus the larger value is always attained. The tie in this open range occurs at $a/3=59/288$, and both constructions attain it. This completes the second row of the table for $k\ge2$.

For $p>1/4$ and $k\ge4$ take $y=Y$. Then $y_*\le y<1/4$ and $p\ge t$. For $p=t$ take $\ell=t$, $r=0$. For $p>t$ choose
$$
 \max(0,p-1+y)<r<\min(y,p-t),\qquad \ell=p-r .
$$
The interval is nonempty since $p<1$ and $t=1-3y<1-y$. Equations (30)–(32) then realize $f(Y)$ with at most four blocks. This attains the upper bound in §4.2.

For $p>1/4$, $k=3$ and $a>y_*$, the same $y=Y$ satisfies $a/3\le y<a$. Taking $\ell=p$, $r=0$ works in (30), since $p\ge t$ and $p<1-y$. At most three unmarked letters suffice before subdivision, and $Y_3=Y$. The remaining cases are $k=2$ with $a\le1/4$ and $k=3$ with $a\le y_*$.

## 6. Two unmarked occurrences with $0<a\le1/4$

Here $p\ge3/4$. The word (28) attains $N_0$. We only need AA with $y>0$. In this section reflection is used to choose the location of the unmarked letters, without imposing $d\ge b$.

### 6.1. Both unmarked letters on one side

Reflect to take $\ell=p$, $r=0$. Then $s=n=0$, $y<a$, $d>p-y$ and $D=(1-d)t-bj$. We first prove the following estimate for $j\ge t$ or $t=p$.
$$
 D\le a(p-2y),\qquad
 \frac{R(x)^2}{E}\le \frac{(3+y)^2}{2-a(p-2y)}< L(a). \tag{33}
$$
The second inequality follows from the first by (9). The fraction increases with $y$ because $2-ap-3a+ay>0$, and its value at $y=a$ is $L(a)$.

If $j\ge t$, we have $D\le t(1-d-b)$. By $d>p-y$, $d\ge y+t$ and $b\ge y$ this is at most
$$
 t\min(a,1-2y-t)\le a(p-2y).
$$
For $t\le p-2y$ use the first entry. For $t\ge p-2y$ the quadratic $t(1-2y-t)$ is decreasing, since $p-2y\ge(1-2y)/2$.

If $0<j<t$, there is an unmarked 3 before the early 2 and another between that 2 and the early 4. Thus $t=p$. Now $p q_L+bj\ge y^2$. Indeed for $b\le p$ the left side is at least $b^2$ by separating $j\le b$ and $j\ge b$, and for $b>p$ it is at least $pb$. By (13),
$$
 D\le p(a-y)-y^2\le a(p-2y),
$$
where $p\ge2a$. If $j=0$ and $t=p$, then $d\ge y+p+b$ and $D\le p(a-2y)\le a(p-2y)$. These cases all give (33).

It remains to treat $j=0<t<p$. Here $u=p+b$, so $y<a/2$. Write $w=p-d$. Since $V=2-w$ and $T_*<V$, we have $y>w$. Also $b\ge y$ and $d\ge y+t+b$. Consequently
$$
 t\le p-w-y-b\le p-w-2y,\qquad
 D\le(a+w)(p-w-2y). \tag{34}
$$
For $w\le0$ we have $-a<w\le0$. The product in (34) increases up to $w=0$ since $p-a-2y-2w>0$, giving (33).

For $w>0$ the precise inequalities are
$$
 \boxed{b\ge y>w>0,\qquad t\le p-w-2y.} \tag{35}
$$
The weak inequality $b\ge y$ in (35) is essential. For example, take the word $2343351342$ at distinct positions, with marks 5 and 8 by index and mass numerators $(2,1,6,14,1,20,20,4,14,18)$ over 20. In numerator units the left and right optima are 17 and 18, and $20u=17$, $20v=14$. Hence $20(A_{00},A_{10},A_{01},A_{11})=(38,37,34,31)$, giving $20(U,V,T_*)=(42,39,38)$. Here $j=0$, $t=1/20$, $p=15/20$ and $b=y=2/20>w=1/20$.

For fixed $w>0$ the quotient bound from (34) increases with $y$ up to $a/2$. The derivative has the sign of $2-(a+w)(p-w+3-y)>0$ since $a+w\le3/8$ and $p-w+3-y<4$. At $y=a/2$ the product $(a+w)(p-w-a)$ is nondecreasing for $0\le w\le a/2$, with derivative $1-3a-2w\ge0$. Thus
$$
 \frac{R(x)^2}{E}\le
 \frac{(3+a/2)^2}{2-(3a/2)(1-5a/2)}<L(a). \tag{36}
$$
After clearing the positive denominators, the difference between $L(a)$ and the middle fraction in (36) has numerator $3a/2+9a^2/4+49a^3/4+3a^4>0$. Thus every AA word in this positive-$y$ case with both letters on one side has quotient strictly below $L(a)$.

### 6.2. One unmarked letter on each side

Now $\ell,r>0$ and
$$
 t,j\in\{0,\ell\},\qquad s,n\in\{0,r\}.
$$
We prove a bound of $N_0$ throughout this case.

**Both $t=\ell$ and $s=r$.** If $j=t$ and $n=s$, (11)–(12) give $D\le p(a-2y)$. If $j=0$, then $d\ge y+t+b>b$ by (13), so $n=s$. Hence
$$
 D\le p(1-b-d)+bt\le p(1-d)\le p(a-2y).
$$
Reflection covers $n=0$.

**Exactly one of $t,s$ positive.** Reflect to take $t=\ell$, $s=0$. If $n=0$, then $v=r+d\ge p+y$. Since $v<1-y$, we have $y<a/2\le1/8$. There cannot be an exceptional order in either orientation, since that requires two unmarked letters on the same side. Thus (20) gives $D\le(1/2-y)^2$. The corresponding quotient bound increases up to $y=1/8$, where it equals $625/119<N_0$.

If $n=r$, then $D=\ell-pd-bj$. For $j=\ell$ use $d\ge y+\ell$, $b\ge y$. For $j=0$ use $d\ge y+\ell+b$ and $pb\ge\ell y$. Both give
$$
 D\le \ell(a-y)-py\le\max\{p(a-2y),-py\}.
$$
Both entries suffice. In fact the differences $169(2-D)-32(3+y)^2$ evaluated at these two upper bounds are respectively
$$
 50-169pa+(338p-192)y-32y^2,\qquad
 50+(169p-192)y-32y^2 . \tag{37}
$$
They are positive for $p\ge3/4$, $pa\le3/16$ and $0\le y\le1/2$. For the first use $338p-192\ge123/2$ and $32y^2\le16y$. For the second use $169p-192\ge-261/4$.

**Both $t=s=0$.** Then $D=-bj-dn\le0$, sufficient if $y\le1/4$. For $y>1/4$ we have $j+n>0$ by (12). If both are positive, $j+n=p\ge2y-a$. If $j=\ell$ and $n=0$, then $r+d=v<1-y$, hence $\ell>2y-a$. Reflection covers the other possibility. Thus $D\le-y(2y-a)$. In this case
$$
 169(2-D)-32(3+y)^2\ge50-(192+169a)y+306y^2>0,
$$
since the discriminant of the quadratic on the right is negative for $0<a\le1/4$. This completes the proof of the bound $N_0$.

### 6.3. The limiting word and the switch

To approach $L(a)$ take $0<y<a$, $0<\varepsilon<a-y$ and set
$$
 \begin{aligned}
 &\ell=p,\quad r=0,\quad t=j=p-2y,\quad b=y,\quad d=p-y+\varepsilon,\\
 &\mathcal L=3_t\ 4_{1-d}\ 2_y\ 3_{2y},\qquad
 \mathcal R=4_d\ 2_{1-y}.
 \end{aligned} \tag{38}
$$
Use the middle of (15). All weights are positive, with $t>y$. The left optimum is $\max(t+1-d,p,3y)\le1-y$ and the right optimum is $1-y$. Thus $A_{00}=2-y$. Here $u=p$, $v=d$, $A_{11}+a=1+d<2-y$, and the two single-mark values after aggregation are $2$ and $2-y+\varepsilon$. Hence $B=2-y<\min(U,V)$, and
$$
 x_*=(a-y+\varepsilon)/2\in(0,a),\quad T_*=2-y,\quad
 D=(p-2y)(a-\varepsilon).
$$
Take $\varepsilon=(a-y)/2$ and let $y\uparrow a$. The quotient tends to $L(a)$. For AA with $y>0$, §6.1 excludes attainment of $L(a)$ by the same placement, while §6.2 and (28) give a maximum $N_0$ for the other placement. The remaining orders and the case $y\le0$ in AA lie strictly below $N_0$ by §3.1.

The sign of $N_0-L(a)$ is the sign of $475a^2-361a+50$. The unique zero in $(0,1/4]$ is $a_0$ in Theorem 1, with $0.1821696633<a_0<0.1821696634$. Therefore $S(a,2)=\max\{N_0,L(a)\}$ here. It is attained exactly for $a\le a_0$, including the tie by (28).

## 7. Three unmarked occurrences at the small-mass endpoint

Let $k=3$ and $0<a\le5/22$, so $p\ge17/22$ and $Y_3=a$. The construction in §5.1 attains $N_*$. By §§3.1 and 4 any improvement requires an exceptional order in the orientation $d\ge b$, with $59/288<y<1/4$. In particular two unmarked letters are already required before the early 4.

Suppose there is also a right-hand unmarked 3. There can be only one, and $\ell=t$. Thus $s,n\in\{0,r\}$ with $n\ge s$.

If $n=s=0$, then $v=r+d\ge p+y>1-y$, contradicting (12).

If $n=r$ and $s=0$, then $D=t-pd-bj\le at-py<a-y$, since $t\le d-y<1-y$. Here $a-y<1/16$.

If $n=s=r$, then $m=p$. Using $d\ge y+t+q_L$, $bj+p q_L\ge b^2$ and $b\ge y+r$ as in (22) gives
$$
 \begin{aligned}
 D&\le p(a-y)+(p-3y)r-2r^2-y^2\\
  &\le p(a-y)+(p-3y)_+^2/8-y^2<1/16.
 \end{aligned} \tag{39}
$$
Indeed $p(a-y)\le(5/22-1/5)$ and $(p-3y)_+<2/5$.

In the last two cases $D<1/16$ and $y<1/4$ give a quotient below $N_*$. Thus an improvement requires all three letters in $\mathcal L$, forcing $y<a$ by (12). If $a\le59/288$, no improvement is possible and $f(a)\le N_*$ by (24). At $a=59/288$ we have $f(a)=N_*$ and the word (27) attains the common value.

For $59/288<a\le5/22$, the function $f$ is strictly increasing up to $a$. Equations (23)–(24) and $y<a$ give a strict upper bound by $f(a)$ for every improving word. Take $59/288<y<a$ tending to $a$ in (30), with $\ell=p$ and $r=0$. We have $\ell-t=3y-a>0$ and $x=a-y>0$, $a-x=y>0$. Exactly three unmarked letters occur, and the quotient tends to $f(a)$. Thus the supremum is not attained on this interval. Since $Y_3=a$ here, this proves the remaining row of Theorem 1. $\square$

## 8. Which fixed pairs attain the global maximum?

By [Q, §§5–6] and (23), equality with $71/13$ requires an exceptional order with $y=y_*=5/22$ and equality in (22)–(23). The parameters in (29)–(31) reduce to
$$
 \begin{gathered}
 t=\frac7{22},\qquad j=b=\frac5{22},\qquad d=\frac{12}{22},\qquad s=n=0,\\
 \ell+r=p,\qquad \frac7{22}\le\ell<\frac{17}{22},\qquad 0\le r<\frac5{22}.
 \end{gathered} \tag{40}
$$
There are at least two unmarked letters. For $k=2$ both additional terms in (32) must vanish, giving $\ell=t=p$, $r=0$ and $a=15/22$. The resulting word is the ten-letter maximizer of [Q, §7].

For $k=3$ either $r=0$ or $\ell=t$. In the first case $7/22\le p<17/22$. In the second $p=t+r<12/22$, which is already covered by the first range. Every $p$ in $[7/22,17/22)$ is realized by taking $r=0$ and subdividing an unmarked block if necessary. At $a=5/22$, (40) would require both $r>0$ and $\ell>t$, explaining the missing endpoint.

For $k\ge4$ the only remaining restriction on $p$ is $7/22\le p<1$. The choice in §5.3 realizes every such pair with $y=y_*$. This proves Corollary 2. $\square$

## References and verification status

The references identify the editions used in the proof. All five are English research manuscripts dated 25 December 2026.

**[Q]** *The sharp quotient for minimum-length two-mark obstructions in five-label ordered trimming*. Theorem 1 gives the global value. Sections 2–4 give the reduction and the other orders. Sections 5–6, especially (14)–(29), supply the joint estimates used here. Section 7 gives the ten-letter example.

File `05-five-label-minimal-two-mark-obstructions-sharp-global-quotient-seventy-one-thirteenths-english-audited-2026-12-25.md`

SHA-256 `a75c9fd3176a349fef186911413f21fb340a6198b39ab9fadc64dba97a89b96d`

**[C]** *Tied positions and minimal obstructions with a prescribed split mass in five-label ordered trimming*. Sections 1–2 explain the index condition. Proposition 2 and (13)–(17) in §3 give the minimum length for prescribed $a,k$.

File `05-five-label-coordinate-interval-obstruction-and-prescribed-split-total-minimal-words-english-audited-2026-12-25.md`

SHA-256 `ca83fcb767b427e09cb05d43ff68d3bb888ce14f2db39670001294891ed3f27a`

**[A]** *Recovering the split interval from two aggregate words in five-label ordered trimming*. Sections 1.1, 2 and 5.1 give the physical conventions, the unconditional identity and the exact obstruction test.

File `05-five-label-split-interval-aggregate-criterion-and-two-mark-obstructions-english-audited-2026-12-25.md`

SHA-256 `0604ead11390d3d843f27b3167a233b3abe93613305df66353443ca5e378d755`

**[F]** *Equality in ordered trimming for five labels with at least thirteen excess atoms*. We use the cut convention in §1 and the conditional subsequences in §8, (14). The one-sided gap in §8.1 excludes the present obstructions from that equality classification.

File `05-five-label-budgets-thirteen-and-above-equality-reconstruction-physical-words-and-near-maximizers-english-audited-2026-12-25.md`

SHA-256 `98e5cda6d4c2eddc9a0bb0caf6309ca69c423b01c4fe57d11eb8bb7e6dbd87d8`

**[M]** *Minimum length with repeated labels and exact level sets for a two-mark split*. Theorem 1 and §3.1 give the length and the counting argument for fixed $k$.

File `05-five-label-two-mark-minimal-length-with-repeated-labels-and-exact-threshold-sets-english-audited-2026-12-25.md`

SHA-256 `9529979197f504eecb95b4f42768d32b98949c95d70013130b8c8cc01d0994ee`

**Verification status.** The proof treats arbitrary positive real masses. Independent reviewers checked the mathematical results, including the corrected inequalities in (34)–(35) and the two switches in §3.4, before this English draft was prepared. The final comparison of the cited edition of [Q] with its WIP has also passed. The full English text has passed an independent mathematical audit. This manuscript remains a WIP pending a separate reviewer’s final comparison of this edition with the original draft. Peer review, Lean verification, comparison with external primary sources, assessment of priority and confirmation of public access to these editions and their dependencies remain open.
