# The explicit main-atom split minimum and all small-quotient comparisons for eight labels

**Extension 5 · English research note · 25 December 2026**

**Work in progress.** The two mathematical results presented here have passed an independent written mathematical check. The complete English WIP and the executable certificate in the appendix have passed an independent mathematical audit. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked, priority has not been assessed and public availability of the cited manuscripts remains unconfirmed.

## Abstract

A single extra atom can allow an optimal weighted word to split a letter into two positive parts. How small can the upper bound on the displaced fraction be? Write the odd excess as $b=2(7r+h)+1$ with $0\le h\le6$. For $r\ge9$ we evaluate the main-atom selection rule of [P] in terms of $r,h$ alone. We give an attaining configuration in each of the fourteen parity and remainder cases and compare the two orientations directly. For $1\le r\le8$ we compute the minimum for main atoms and compare it with the contact minimum in every case. Contact atoms give the smaller ceiling in 14 cases and main atoms in 42. There are no ties. The closest comparison occurs at $(r,h)=(5,4)$, with difference $33/448630$. The appendix gives an exact finite calculation for both classes.

## 1. Problem and scope

### 1.1. The fraction being minimized

Consider eight independent real random variables $X_1,\ldots,X_8$ with finitely supported laws, each of mass one. A row is a label from 1 to 8. Combine atoms at the same position in one row, discard zero masses and count atoms in different rows separately. Sort by position, breaking ties by increasing label. Call this weighted string the physical word. Every string can be realized at distinct increasing ranks. For a weighted word $W_0$ let $T(W_0)$ be the largest mass of a nondecreasing subsequence of labels, with the empty subsequence allowed. Write $T$ for this value on the full word. In the notation of [M, §1.1],

$$
 E=\sum_{i=1}^7\Pr(X_i>X_{i+1}),\qquad R=8-T .
 \tag{1}
$$

Thus $E$ sums the products of the masses of inverted pairs of consecutive labels. We consider words maximizing $R^2/E$ with $E>0$ and using **exactly** $8+b$ positive atoms. Our parameters are integers satisfying

$$
 b=2k+1,\qquad k=7r+h,\qquad 0\le h\le6,\qquad r\ge1 .
 \tag{2}
$$

By [M, Theorem 2 and §§6–8], a maximizing word in this range arises by splitting one letter of a regular configuration and interleaving its high component $H$ and low component $Q$. The unsplit components have $8+2k$ letters altogether. We call an interleaving of them that preserves both component orders a base word. Each component has four main letters, so a base word has eight. All other letters belong to alternating pairs and are called contact letters. The two pieces are consecutive within their own component. Letters of the other component may separate them in the physical word.

For a letter of mass $w$, the measured fraction is the mass of the displaced piece divided by $w$. For a split in $H$ measure the fraction of the **earlier** piece and merge that piece into the later one to recover the base word. For a split in $Q$ measure the fraction of the **later** piece and merge it into the earlier one. The receiving rank is retained. Reflection reverses the physical order, replaces each label $a$ by $9-a$ and carries its mass with it. It exchanges $H$ and $Q$ and preserves $T$, $E$ and the measured fraction.

Fix the type, the merged word, the letter and the insertion gap. Take the supremum of the fractions giving two positive pieces and an optimal split word. Call it the **ceiling** and discard the choice if there is no such fraction. For a ceiling $c<1$ the allowable fractions are $(0,c]$. For a ceiling of one they are $(0,1)$, so one is never attained. Section 2.2 recalls the exact test.

Denote the minima of these positive ceilings over contact and main letters by $\gamma_{\rm contact}$ and $\gamma_{\rm main}$, respectively. In each case take all optimal regular types, both orientations and all feasible placements. We write

$$
 \gamma_{\rm all}=\min\{\gamma_{\rm contact},\gamma_{\rm main}\}.
 \tag{3}
$$

The reduced types and placements form finite sets. Both classes occur for $r\ge1$, and adjacent subdivision of an attaining letter at distinct ranks permits every fraction in $(0,1)$. Hence these minima exist. A smaller ceiling means that the displaced piece is subject to the tighter restriction.

### 1.2. What is inherited

The main manuscript [M] supplies the optimal value and the complete classification of maximizing words. The companion note [P] supplies the sharp contact ceilings, the description of the optimal types for $r\ge4$, and the strict dominance of a first main atom over all contacts for $r\ge9$ after optimization over orientations. In particular [P, Theorem 2] gives a rule for selecting a minimizing type and [P, (24)] evaluates its first main ceiling.

Theorem 1 below evaluates that rule without searching over types. Its proof also compares the two signs when the nonnegative sign forces a larger first contact count. Theorem 2 states the complete comparison in all 56 small-quotient cases. The scan in [P, Appendix B] already computes both minima at these parameters, and [P, §8] gives the comparison at $(8,1)$. We include the contact values in the finite calculation to make every comparison reproducible. The underlying trimming value, the contact theorem and the large-quotient dominance theorem remain inputs from the two cited texts.

**Excluded quotient.** At $r=0$ there is no contact at $k=0$. At $k=1,3,5$ only central transfers attain the exact odd budget. A transfer consumes the extra letter. At $k=2,4,6$ the regular contact unit is $1/8$ and all regular masses are multiples of it, so every positive contact ceiling is one. See [M, §§6.2, 8.3, 9] and [P, §2.3]. An empty class has no minimum. We make no comparison of the two classes at quotient zero.

## 2. From optimal words to a finite comparison

### 2.1. Types and component masses

We recall the input from [M, §§6–7] and [P, §2]. Put

$$
 g(t)=\frac{2t}{t+1},\qquad
 \delta_r=\frac{2}{(r+1)(r+2)},\qquad L=7g(r)+h\delta_r .
$$

Choose seven counts $t_i=r+\varepsilon_i$ with $\varepsilon_i\in\{0,1\}$ and $\sum_i\varepsilon_i=h$. Choose integers $p,q\ge0$ with $p+q=t=t_4$. The ordered data $(\varepsilon_1,\ldots,\varepsilon_7,p,q)$ specify an oriented type. Define

$$
 \begin{aligned}
 A&=\sum_{i<4}g(t_i), & B&=\sum_{i>4}g(t_i),\\
 D&=A-B+\frac{2(q-p)}{t+1},&
 M&=L+\frac{8pq}{t+1},\qquad \omega=\frac{D}{M} .
 \end{aligned}
 \tag{4}
$$

For $r\ge1$, the optimal types are precisely all maximizers of $L-D^2/M$. Write $F_b$ for the common maximum and $T_*,E_*$ for the retention and energy at equality. The resulting values are

$$
 \frac{R^2}{E}=\frac{64+F_b}{4},\qquad
 T_*=4-\frac{F_b}{16},\qquad E_*=1+\frac{F_b}{64}.
 \tag{5}
$$

Reflection reverses the seven counts, interchanges $p,q$ and sends $\omega$ to $-\omega$. The other configuration type of [M] requires a central transfer. In one of the two orientations it would require $B>A+g(t)$. Since $|A-B|\le3\delta_r\le g(r)\le g(t)$, no such type occurs here.

Begin with main labels $1234$ in $H$ and $5678$ in $Q$. For each $i\ne4$ from 1 through 7, put $t_i$ copies of $(i+1,i)$ between the main letters $i,i+1$. Each letter in that block has mass

$$
 \lambda_i=
 \begin{cases}
 (1-\omega)/[4(t_i+1)] & i<4,\\
 (1+\omega)/[4(t_i+1)] & i>4 .
 \end{cases}
 \qquad d_i=t_i\lambda_i .
 \tag{6}
$$

Append $p$ copies of $(5,4)$ to $H$ and prepend $q$ copies of $(5,4)$ to $Q$. The respective masses per letter and widths are

$$
 P=\frac{1+(2q+1)\omega}{4(t+1)},\qquad
 V^c=\frac{1-(2p+1)\omega}{4(t+1)},\qquad
 u=pP,\quad v=qV^c .
 \tag{7}
$$

Omit a block of zero count. The sole main letter of each label receives one minus the total contact mass of that label in **both** components. In particular the main 1 has mass $1-d_1$. The positivity of all present masses and $T(H)=T(Q)=T_*$ follow from [P, §2.1]. We use its bound $|\omega|\le1/(7r)$.

### 2.2. Feasible gaps and positive ceilings

Write $H[:i]$ for the first $i$ high letters and $Q[j:]$ for the low letters after the first $j$. At a prefix that has used $i,j$ letters of the components, define

$$
 U_i=T(H[:i]),\qquad V_j=T_*-T(Q[j:]).
$$

Both arrays are nondecreasing. For the two components with their actual masses the criterion from [M, §7] is

$$
 U_i\le V_j\quad\text{at every physical prefix, including both endpoints}.
 \tag{G}
$$

We use the full equivalence from [M], which accounts for subsequences that change components several times using the shared labels 4 and 5.

In a merged configuration take $0\le i<\lvert H\rvert$ and $0\le j\le\lvert Q\rvert$. Let the next high letter have label $a$ and mass $w$. Let $C_i$ be the best weight in $H[:i]$ with final label at most $a$, including zero. Insert an early piece of mass $\alpha$ at the gap, leaving the remainder at the original rank. The criterion of [M, §8.1] is

$$
 \text{the merged word satisfies (G)},\qquad
 0<\alpha<w,\qquad \alpha\le V_j-C_i .
 \tag{S}
$$

Indeed, between the pieces the high optimum is $\max(U_i,C_i+\alpha)$. The first new prefix gives the strongest constraint there. Once both pieces have appeared the merged high profile is restored. Merging the early piece into the later one only relaxes intervening tests, which proves the necessity of the merged condition.

A gap lies on at least one feasible merged word exactly when $U_i\le V_j$. To see sufficiency, write $H=H_0a_wH_1$, $Q=Q_0Q_1$ with prefix lengths $i,j$, where $a_w$ denotes a letter of label $a$ and mass $w$. Use $Q_0H_0Q_1a_wH_1$. The first low segment starts at $U_0=0$, the next two segments are controlled by monotonicity at $(i,j)$ and the last high segment has $V_{\lvert Q\rvert}=T_*$. The corresponding split word is

$$
 Q_0\,H_0\,a_\alpha\,Q_1\,a_{w-\alpha}\,H_1 .
 \tag{8}
$$

The contribution of this gap to the minimization is therefore

$$
 \min\left(1,\frac{V_j-C_i}{w}\right)
 \quad\text{provided}\quad U_i\le V_j\quad\text{and}\quad V_j>C_i .
 \tag{9}
$$

When $U_i=V_j$, positive splitting is possible if $C_i<U_i$. Zero slack $V_j-C_i=0$ excludes the gap. This distinction matters for alternating pairs. By reflection, scanning the high side of every oriented type includes every low split with its prescribed late fraction. Equation (8) ensures that every retained candidate belongs to an actual placement. Thus (9) eliminates the continuous mass variable without relaxing the physical order constraints.

## 3. The explicit minimum for $r\ge9$

### 3.1. The formula

**Theorem 1.** Let $r\ge9$. Write $r=2m+z$, where $z\in\{0,1\}$ denotes parity throughout this note. We keep the fourth bit separate as $\varepsilon_4$. Put

$$
 \begin{aligned}
 W&=7r(r+2)+h+4\lceil r/2\rceil^2(r+2-z),\\
 t_*&=r+z\mathbf{1}_{\{h>0\}},&
 p_*&=m+z\mathbf{1}_{\{h>0\}},\\
 q_*&=t_*-p_*=m+z,&
 t_{1,*}&=r+\mathbf{1}_{\{h\ge5+z\}} .
 \end{aligned}
 \tag{10}
$$

Define $\omega_*$ using the least nonnegative remainder modulo two in the second branch.

$$
 \omega_*=
 \begin{cases}
 \displaystyle\frac{1}{r^2+7r-1} & z=1,\ h=0,\\[2mm]
 \displaystyle\frac{(h-z)\bmod2}{W} & \text{otherwise}.
 \end{cases}
 \tag{11}
$$

Then

$$
 \boxed{\displaystyle
 \gamma_{\rm all}(r,h)=\gamma_{\rm main}(r,h)=
 \frac{(t_{1,*}+1)[1-(2p_*+1)\omega_*]}
 {(t_*+1)(3t_{1,*}+4+t_{1,*}\omega_*)}
 <\gamma_{\rm contact}(r,h).}
 \tag{12}
$$

This is the minimum over all optimal types and both orientations. The equality of the two minima on the left and the strict comparison with contacts use [P, Theorem 2]. We now derive the displayed expression and prove the choice of orientation.

### 3.2. Choosing the counts and the central direction

Let $a_0$ and $b_0$ count the ones among the first three and last three bits, respectively. The optimal type classification [P, §5.2] gives, except when $z=1,h=0$,

$$
 \varepsilon_4=z,\qquad p=q=m+z,\qquad
 a_0+b_0=h-z,\qquad |a_0-b_0|\le1 .
 \tag{13}
$$

Every permutation within each side is available. Since $D=\delta_r(a_0-b_0)$ here, the nonnegative sign selects

$$
 a_0=\left\lceil\frac{h-z}{2}\right\rceil,\qquad
 b_0=\left\lfloor\frac{h-z}{2}\right\rfloor .
$$

In this branch $0\le h-z\le6$. The first bit can be zero precisely when $a_0\le2$, because the other two high positions can then hold all the ones on that side. So the smallest $t_1$ in this group is $r+1$ precisely when $h-z\ge5$. Further,

$$
 \frac{D}{\delta_r}=(h-z)\bmod2,\qquad
 \frac{M}{\delta_r}
 =7r(r+2)+h+4pq\frac{(r+1)(r+2)}{t+1}=W .
 \tag{14}
$$

The last equality uses $p=q=\lceil r/2\rceil$ and $t=r+z$. This proves (10) and the second branch of (11) for the chosen group.

**Odd $r$ with $h=0$.** All counts equal $r=2m+1$. The two nearest central splits are the only optimal ones. The sign in (4) is the sign of $q-p$. The positive direction therefore has

$$
 p=m,\quad q=m+1,\quad
 D=\frac2{r+1},\qquad
 M=\frac{14r}{r+1}+2(r-1)=\frac{2(r^2+7r-1)}{r+1}.
 \tag{15}
$$

This yields the first branch of (11). Here $t=t_1=r$. The nonnegative group in every case has the stated $p_*,q_*,\omega_*$, and its least first count is $t_{1,*}$.

### 3.3. Strict comparison of the two orientations

For a fixed oriented optimal type, the first main letter has empty high prefix. Both $p$ and $q$ are positive in the range of Theorem 1. The first low pair is $(5,4)$ with both masses $V^c=v/q$. A subsequence can take at most one of those letters. The second letter can precede every nondecreasing subsequence of the remaining suffix because all its labels are at least 4. Hence $T(Q)=T(Q[1:])=V^c+T(Q[2:])$. It follows that $V_0=V_1=0$ and $V_2=V^c$, the least positive value by monotonicity. By [P, §7.1, (24)] the resulting ceiling is less than $1/4$. Using (6) and (7), its value for $x=t_1$ is

$$
 \gamma_1=\frac{v/q}{1-d_1}
 =\frac{(x+1)[1-(2p+1)\omega]}{(t+1)(3x+4+x\omega)} .
 \tag{16}
$$

At fixed $p,t,\omega$ this increases strictly with $x$. In fact the derivative of $(x+1)/(3x+4+x\omega)$ has numerator $1-\omega>0$, and the factor $1-(2p+1)\omega$ is positive. Thus (10) selects the minimum in the nonnegative group. When (15) applies, swapping $p,q$ changes $\omega_*$ to $-\omega_*$. The factor in square brackets in (16) becomes greater than one and the denominator decreases, while $x$ and $t$ stay fixed. This gives a strictly larger ceiling. At $r=9,h=0$, for instance, the orders $(4,5)$ and $(5,4)$ give $67/2221$ and $11/316$, respectively.

In (13) the case $a_0=b_0$ has only the zero sign. Otherwise put $s=1/W>0$ and $A_0=2p+1=t+1$. The two signs have the same $t$ and $p$. For the moment suppress the common factor $1/(t+1)$ in (16) and put

$$
 f(x,w)=\frac{(x+1)(1-A_0w)}{3x+4+xw}.
$$

It suffices to compare the largest possible first count on the positive side with the smallest possible first count on the negative side. Even if $x=r+1$ is forced on the positive side and $x=r$ is available on the negative side, one has

$$
 \frac{f(r,-s)}{f(r+1,s)}
 =
 \frac{(r+1)(3r+7)}{(r+2)(3r+4)}
 \frac{W+A_0}{W-A_0}
 \frac{1+(r+1)s/(3r+7)}{1-rs/(3r+4)} .
 \tag{17}
$$

All denominators are positive by (4), (7) and $s\le1/(7r)$. The last factor exceeds one. Write $K=(r+1)(3r+7)$, so $(r+2)(3r+4)=K+1$. The first two factors have product greater than one exactly when $A_0(2K+1)>W$. Now

$$
 \begin{aligned}
 W&\le 7r(r+2)+6+(r+1)^2(r+2)=r^3+11r^2+19r+8,\\
 A_0(2K+1)-W
 &\ge (r+1)(6r^2+20r+15)-(r^3+11r^2+19r+8)\\
 &=5r^3+15r^2+16r+7>0 .
 \end{aligned}
 \tag{18}
$$

Here $A_0\ge r+1$ and $2\lceil r/2\rceil\le r+1$. This proves the strict comparison for opposite signs even in the unfavorable ordering of the first counts. Thus the smallest first main ceiling is exactly (16) at the parameters in (10)–(11). The large-quotient comparison of [P, §7.2] identifies this with the all-letter minimum and gives the last inequality in (12). This proves Theorem 1.

### 3.4. Fourteen attaining types

The bits below are in contact order $1,\ldots,7$. The fourth bit gives $t-r$. The last three columns give the offsets of $p,q$ from $m=\lfloor r/2\rfloor$ and of $t_1$ from $r$. In each row the ones on either ordinary side occupy the rightmost available positions for the counts in §3.2.

| $z$ | $h$ | Bits | $p-m$ | $q-m$ | $t_1-r$ |
|---:|---:|:---:|---:|---:|---:|
| 0 | 0 | `0000000` | 0 | 0 | 0 |
| 0 | 1 | `0010000` | 0 | 0 | 0 |
| 0 | 2 | `0010001` | 0 | 0 | 0 |
| 0 | 3 | `0110001` | 0 | 0 | 0 |
| 0 | 4 | `0110011` | 0 | 0 | 0 |
| 0 | 5 | `1110011` | 0 | 0 | 1 |
| 0 | 6 | `1110111` | 0 | 0 | 1 |
| 1 | 0 | `0000000` | 0 | 1 | 0 |
| 1 | 1 | `0001000` | 1 | 1 | 0 |
| 1 | 2 | `0011000` | 1 | 1 | 0 |
| 1 | 3 | `0011001` | 1 | 1 | 0 |
| 1 | 4 | `0111001` | 1 | 1 | 0 |
| 1 | 5 | `0111011` | 1 | 1 | 0 |
| 1 | 6 | `1111011` | 1 | 1 | 1 |

The rows satisfy (13) or (15), and each realizes the required first count. To pass from counts to a split word, put $w=1-d_1$ and take the gap $(0,2)$. Then $C_0=U_0=0$, $V_2=V^c$ and $0<V^c<w$. The physical word

$$
 Q[:2]\;1_\alpha\;Q[2:]\;1_{w-\alpha}\;H[1:]
 \tag{19}
$$

attains equality for $0<\alpha\le V^c$ by (8)–(9). At $\alpha=V^c$ the two pieces are positive and the fraction is (12). Reflection gives the low-side realization. Permutations that preserve the minimizing parameters can give further attaining types.

## 4. All comparisons for $1\le r\le8$

### 4.1. The result

**Theorem 2.** In the 56 cases of (2) with $1\le r\le8$, the smaller ceiling is given by the following partition of the remainders. Each comparison is between two minima, each taken over its own full set of types and gaps.

| $r$ | $h$ with $\gamma_{\rm contact}<\gamma_{\rm main}$ | $h$ with $\gamma_{\rm main}<\gamma_{\rm contact}$ | Ties |
|---:|:---|:---|:---:|
| 1 | 4 | 0, 1, 2, 3, 5, 6 | none |
| 2 | 1, 5 | 0, 2, 3, 4, 6 | none |
| 3 | 4 | 0, 1, 2, 3, 5, 6 | none |
| 4 | 1, 3, 5 | 0, 2, 4, 6 | none |
| 5 | 4 | 0, 1, 2, 3, 5, 6 | none |
| 6 | 1, 3, 5 | 0, 2, 4, 6 | none |
| 7 | none | 0, 1, 2, 3, 4, 5, 6 | none |
| 8 | 1, 3, 5 | 0, 2, 4, 6 | none |
| **Total** | **14** | **42** | **0** |

Main atoms give the smaller ceiling throughout $r=7$. At $r=8$ contacts again give the smaller ceiling for three remainders. The closest of all 56 comparisons occurs uniquely at $r=5,h=4$, where

$$
 \gamma_{\rm main}-\gamma_{\rm contact}
 =\frac{687}{15470}-\frac{9}{203}=\frac{33}{448630}>0 .
 \tag{20}
$$

### 4.2. Exact values

**Main atoms.** Each entry is $\gamma_{\rm main}(r,h)$ after allowing every main position and both orientations.

| $r$ | $h=0$ | $h=1$ | $h=2$ | $h=3$ | $h=4$ | $h=5$ | $h=6$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $3/25$ | $2/21$ | $28/327$ | $2/21$ | $5/58$ | $2/21$ | $1/11$ |
| 2 | $1/10$ | $35/366$ | $1/10$ | $15/208$ | $3/40$ | $41/568$ | $4/39$ |
| 3 | $13/190$ | $4/65$ | $332/5565$ | $4/65$ | $168/2815$ | $4/65$ | $85/1402$ |
| 4 | $1/16$ | $65/1061$ | $1/16$ | $131/2138$ | $1/16$ | $396/6395$ | $6/95$ |
| 5 | $27/563$ | $6/133$ | $152/3423$ | $6/133$ | $687/15470$ | $6/133$ | $23/514$ |
| 6 | $1/22$ | $309/6878$ | $1/22$ | $31/690$ | $1/22$ | $1244/27531$ | $8/175$ |
| 7 | $45/1216$ | $8/225$ | $3784/107469$ | $8/225$ | $632/17949$ | $8/225$ | $95/2686$ |
| 8 | $1/28$ | $298/8409$ | $1/28$ | $597/16846$ | $1/28$ | $2990/84069$ | $10/279$ |

**Contact atoms.** These are the values of $\gamma_{\rm contact}(r,h)$ from [P, Theorem 1, §§5.1 and 5.3]. The appendix computes them again from the words, so that the two sides of every comparison can be checked together.

| $r$ | $h=0$ | $h=1$ | $h=2$ | $h=3$ | $h=4$ | $h=5$ | $h=6$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $1/4$ | $1/3$ | $1/6$ | $1/3$ | $1/12$ | $1/3$ | $1/9$ |
| 2 | $1$ | $2/37$ | $1/4$ | $3/41$ | $1/4$ | $1/14$ | $2/3$ |
| 3 | $4/15$ | $2/5$ | $63/215$ | $1/5$ | $12/215$ | $1/4$ | $3/44$ |
| 4 | $1$ | $6/133$ | $1/6$ | $3/67$ | $1/6$ | $2/45$ | $3/5$ |
| 5 | $3/10$ | $3/7$ | $143/406$ | $2/7$ | $9/203$ | $1/6$ | $2/39$ |
| 6 | $1$ | $12/313$ | $1/8$ | $6/157$ | $1/8$ | $4/105$ | $4/7$ |
| 7 | $16/49$ | $4/9$ | $829/2151$ | $1/3$ | $80/2151$ | $1/8$ | $1/24$ |
| 8 | $1$ | $20/601$ | $1/10$ | $10/301$ | $1/10$ | $20/603$ | $5/9$ |

In particular the entry one at $h=0$ for the four even quotients means that every feasible contact split there has the full open interval. As an illustration of the distinction between a single word and the global minimum, the contact in [M, §8.2] at $b=15$ has ceiling $1/3$. The contact minimum at $(1,0)$ is $1/4$ as in [P, §5.1], and the main minimum is $3/25$.

### 4.3. Exhaustive finite proof

For every $r=1,\ldots,8$ and $h=0,\ldots,6$, enumerate the $h$-subsets of $\{1,\ldots,7\}$ for the positions of the large counts. For each allocation enumerate $p=0,\ldots,t_4$ with $q=t_4-p$. Compare $L-D^2/M$ using (4) in exact arithmetic, retaining all maximizers, including ties between different allocations. This step uses the optimality characterization in [P, §2.1]. In particular it imposes no large-quotient rule on a small central split.

For each fixed $r$, there are $2^7-1=127$ allocations. The all-one vector belongs to the next quotient and is excluded. There are $2^6-1=63$ allocations having fourth bit one, so the number of central choices is $127(r+1)+63$. Summing gives $1,016$ allocations and $6,092$ choices. The numbers of optimal oriented types for successive $r$ are

$$
 53,\ 40,\ 51,\ 50,\ 51,\ 50,\ 51,\ 50,
 \qquad\text{with sum }396 .
 \tag{21}
$$

Build each pair of components by (6)–(7) and give the eight main letters their remaining row masses. Use the least common multiple $Z$ of the denominators of the present contact masses. Since the remaining masses are obtained by subtraction from one, this also clears all main denominators. The program verifies positivity, row sums, word lengths and the two pure component optima.

To see why the recursion in the appendix computes (9), let $e_a$ be the best weight ending at label $a$ in the current prefix, using zero if no such choice exists. On reading the next letter $(a,w)$ the best permitted predecessor has weight $C_i=\max_{d\le a}e_d$, with zero available. Set $e_a=C_i+w$, leaving the other coordinates unchanged. This retains the optimum since $C_i+w$ exceeds the old $e_a$. The maximum of the coordinates is the new $U$. Applying the same operation to the reflected low component supplies every suffix value of $Q$ in reverse order. Subtract from $T_*$ to obtain $V$.

For every high letter and every low prefix, including the empty and full low prefixes, test (9). Pairs with $U_i>V_j$ cannot lie on a feasible merged word. At each remaining pair set $s=V_j-C_i$. Reject $s=0$ and compare $\min(s,w)/w$ separately within each class using integer cross products. Each admitted ratio is the ceiling of a feasible split by (8). The reflection check in the enumeration guarantees that the high-side scan includes the reflected image of every low choice. It suffices to minimize over these oriented high-side scans.

The resulting exact calculation has the following partition. The counts refer to type and position pairs, with no multiplicity for the different paths through a gap.

| Test | Count |
|:---|---:|
| All high letters paired with all low prefixes | 724,952 |
| Unreachable in a merged optimum | 503,972 |
| Reachable with zero slack | 1,651 |
| Positive ceiling strictly below one | 13,869 |
| Ceiling equal to one | 205,460 |

The four disjoint outcomes sum to the first row. Among the $219,329$ positive cases, $914$ have $U_i=V_j$ and $C_i<U_i$. Requiring strict inequality in (G) at the gap would lose these valid choices. Including the zero-slack cases would instead introduce impossible splits.

For each class take the least ratio in each type and then the least of those values over the types. This gives the two tables in §4.2. Comparing the resulting fractions yields the partition in §4.1 and (20). The appendix performs these steps with integer and rational arithmetic and prints both tables. The search covers every real split fraction by (S), which proves Theorem 2.

## 5. Additional checks and their scope

The enumeration in §4.3 proves the finite comparisons. The following direct physical tests check selected realizations. They do not replace the gap argument for real fractions or the proof of Theorem 1 over unbounded integers.

For each small optimal oriented type and each class, the program selects one high gap of least ceiling in that class within the type. It constructs (8) and its reflection. If the mass bound is $0<c<w$, the three early masses are $c/2$, $c$ and $(c+w)/2$. If the bound is at least $w$, the two masses are $w/2$ and $3w/4$. All are exact in units of $1/(4Z)$. The code computes $T$ again by scanning the physical word from the right and extending optimal suffixes. It computes $E$ independently by multiplying each mass by the mass of the next smaller label already seen to its right. It verifies positivity, unit row sums and $E=E_*$. At allowed masses it verifies $T=T_*$. For masses above the bound it verifies that $T-T_*$ equals the excess over the bound. The quotient is then strictly smaller.

For a separate check of §3 at the first quotient of each parity in the range of Theorem 1, the program enumerates all central choices at $r=10$ and $r=9$. For every optimal type it compares the first main ceiling at $(0,2)$ to (12) and checks the equality parameters. Taking the first minimizing bit string in lexicographic order reproduces §3.4. It also tests the concrete word (19) and its reflection for that gap in every such type, using the cap of that type.

| Calculation in the appendix | $1\le r\le8$ | $r=10,9$ |
|:---|---:|---:|
| Balanced allocations | 1,016 | 254 |
| Central choices before maximization | 6,092 | 2,793 |
| Optimal oriented types | 396 | 101 |
| Physical tests at allowed masses | 3,168 | 404 |
| Physical tests above the bound | 1,576 | 202 |

These are counts of tests in one execution of the appended program. Reflections are included in the physical test counts. We do not count distinct strings here. Repeated executions of the same program do not enlarge these counts.

**Historical sample identity remains unconfirmed.** As in [M, §11.3] and [P, §9], the membership of an earlier collection of 1,566 samples is unresolved. The calculations in this note make no identification with that collection and use none of its results.

## 6. Exact reference versions

The following references identify the two audited English manuscripts used here. Their public availability and the publication status of their own dependencies have not been verified.

**[M]** *Sharp ordered trimming for eight labels at every finite atom budget*. Audited English edition dated 25 December 2026. See §1 for the optimization and equality theorems, §6 for the two configuration types, §7 for the physical order and canonical merge, and §8 for the split interval and the existence criterion.

`05-eight-label-all-finite-atomic-budgets-central-configurations-words-and-split-restrictions-english-audited-2026-12-25.md`

SHA-256 `08e79152b810d226e70a708dd7888ff918b72fd8a39800006ea6efe2323cf225`

**[P]** *Sharp split ceilings for contact and main atoms in eight-label ordered trimming*. Audited English edition dated 25 December 2026. See §§1–3 for the definitions, classification and gap reduction, §§5–6 for contact minima and optimal types, §7 for first main ceilings and the large-quotient comparison, and §§8–9 for limitations and the scope of the checks.

`05-eight-label-sharp-contact-and-main-atom-split-ceilings-english-audited-2026-12-25.md`

SHA-256 `30bc98bbe5ad2a9c10bb330c79ea287c39098db74bab4ded98a48df1c23c9082`

## Appendix. Exact enumeration and physical checks

Run the entire block in Python 3.9 or later with assertions enabled. It uses only the standard library and requires no files or external data. The contact and main rows marked `C` and `M` are printed in order $h=0,\ldots,6$. Each `order` string marks the smaller ceiling in each column, with `=` reserved for a tie. The `bits` rows give $z,h$, the bit string, $p-m$ and $q-m$. The numerical tables and the bit strings are computed from the component rules. The assertions about totals and the closest pair are checks on the output.

The code block has 6,460 bytes, 190 LF and SHA-256 `24266138726d9038e5c6fd063465604b368b56927c4907f028e4b112f08108db`. The digest covers the UTF-8 source including the final LF and excludes the fences.

~~~python
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import lcm

if not __debug__:
    raise RuntimeError("Enable assertions.")

def g(x):
    return F(2*x, x+1)

def optima(r, h, count):
    # Enumerate all central choices. Retain all ties.
    top, keep = None, []
    for S in combinations(range(7), h):
        count["allocations"] += 1
        x = tuple(r + (j in S) for j in range(7))
        A, B = sum(map(g, x[:3])), sum(map(g, x[4:]))
        t = x[3]
        L = A + B + g(t)
        for p in range(t+1):
            count["choices"] += 1
            q = t-p
            D = A-B + F(2*(q-p), t+1)
            M = L + F(8*p*q, t+1)
            score = L-D*D/M
            if top is None or score > top:
                top, keep = score, []
            if score == top:
                keep.append((x, p, q, D/M))
    assert all((x[::-1], q, p, -o) in keep for x, p, q, o in keep)
    count["types"] += len(keep)
    return top, keep

def words(x, p, q, o):
    # Contact masses first. Each label has one remaining main atom.
    H, Q = [], []
    rem = [F(1)]*9
    def block(word, a, n, w):
        word.extend([(a+1, w, "C"), (a, w, "C")]*n)
        rem[a] -= n*w
        rem[a+1] -= n*w
    for a in range(1, 9):
        W = H if a <= 4 else Q
        W.append((a, None, "M"))
        if a == 8:
            break
        t = x[a-1]
        if a == 4:
            block(H, 4, p, (1+(2*q+1)*o)/(4*(t+1)))
            block(Q, 4, q, (1-(2*p+1)*o)/(4*(t+1)))
        else:
            block(W, a, t, (1+(-o if a < 4 else o))/(4*(t+1)))
    Z = lcm(*(w.denominator for a, w, k in H+Q if k == "C"))
    def scale(word):
        out = []
        for a, w, k in word:
            y = Z*(rem[a] if k == "M" else w)
            assert y > 0 and y.denominator == 1
            out.append((a, int(y), k))
        return out
    H, Q = scale(H), scale(Q)
    assert len(H)+len(Q) == 8+2*sum(x)
    assert all(sum(w for b, w, k in H+Q if b == a) == Z
               for a in range(1, 9))
    return H, Q, Z

def reflect(word):
    return [(9-a, w, k) for a, w, k in word[::-1]]

def prefix(word):
    # end[a] uses final label exactly a, with zero for an empty class.
    end, U, C = [0]*9, [0], []
    for a, w, k in word:
        C.append(max(end[:a+1]))
        end[a] = C[-1]+w
        U.append(max(end))
    return U, C

def physical(word, D, score, extra):
    # A direct check on a split word, in units of 1/D.
    total, best, energy = [0]*10, [0]*10, 0
    for a, w, k in word[::-1]:
        assert w > 0
        energy += w*total[a-1]
        total[a] += w
        best[a] = w+max(best[a:])
    assert total[1:9] == [D]*8 and energy > 0
    assert F(energy, D*D) == 1+score/64
    assert F(max(best)-extra, D) == 4-score/16

def check_gap(H, Q, Z, score, i, j, cap, count):
    a, w, k = H[i]
    assert 0 < cap <= w
    def scale4(word):
        return [(b, 4*y, t) for b, y, t in word]
    moves = [2*cap, 4*cap, 2*(cap+w)] if cap < w else [2*w, 3*w]
    for y in moves:
        W = scale4(Q[:j]+H[:i])+[(a, y, k)]
        W += scale4(Q[j:])+[(a, 4*w-y, k)]+scale4(H[i+1:])
        assert len(W) == len(H)+len(Q)+1
        for word in (W, reflect(W)):
            physical(word, 4*Z, score, max(0, y-4*cap))
            count["allowed" if y <= 4*cap else "above"] += 1

def scan(H, Q, Z, score, count):
    U, C = prefix(H)
    R, _ = prefix(reflect(Q))
    assert U[-1] == R[-1] == Z*(4-score/16)
    V = [U[-1]-y for y in R[::-1]]
    best = {}
    for i, (a, w, kind) in enumerate(H):
        for j, v in enumerate(V):
            count["pairs"] += 1
            if U[i] > v:
                count["unreachable"] += 1
                continue
            s = v-C[i]
            assert s >= 0
            if s == 0:
                count["zero"] += 1
                continue
            count["proper" if s < w else "unit"] += 1
            if U[i] == v:
                count["equal_positive"] += 1
            cap = min(s, w)
            if kind not in best or cap*best[kind][1] < w*best[kind][0]:
                best[kind] = cap, w, i, j
    assert set(best) == {"C", "M"}
    for cap, w, i, j in best.values():
        check_gap(H, Q, Z, score, i, j, cap, count)
    return tuple(F(*best[k][:2]) for k in ("C", "M"))

counts, wins, gaps = Counter(), Counter(), []
for r in range(1, 9):
    C_row, M_row, order = [], [], ""
    for h in range(7):
        score, types = optima(r, h, counts)
        pairs = [scan(*words(*t), score, counts) for t in types]
        c = min(x for x, y in pairs)
        d = min(y for x, y in pairs)
        C_row.append(str(c))
        M_row.append(str(d))
        mark = "C" if c < d else "M" if d < c else "="
        wins[mark] += 1
        order += mark
        gaps.append((abs(c-d), r, h, c, d))
    print(r, "C", *C_row)
    print(r, "M", *M_row)
    print(r, "order", order)
print("totals C M =", wins["C"], wins["M"], wins["="])
print("closest", *min(gaps))
print("small", sorted(counts.items()))
assert (wins["C"], wins["M"], wins["="]) == (14, 42, 0)
assert min(gaps) == (F(33, 448630), 5, 4, F(9, 203), F(687, 15470))
assert sum(u == min(gaps)[0] for u, *_ in gaps) == 1
assert counts["pairs"] == sum(counts[k] for k in
                              ("unreachable", "zero", "proper", "unit"))

# Auxiliary check of the two starting quotients for the large cases.
def explicit(r, h):
    m, z = divmod(r, 2)
    t = r + (z if h else 0)
    p = m + (z if h else 0)
    x = r + (h >= 5+z)
    W = 7*r*(r+2)+h+4*(m+z)**2*(r+2-z)
    o = F(1, r*r+7*r-1) if z and h == 0 else F((h-z) % 2, W)
    y = (x+1)*(1-(2*p+1)*o)/((t+1)*(3*x+4+x*o))
    return p, t-p, x, o, y

large = Counter()
for r in (10, 9):
    for h in range(7):
        score, types = optima(r, h, large)
        P, Qn, X, O, value = explicit(r, h)
        found = []
        for x, p, q, o in types:
            H, Q, Z = words(x, p, q, o)
            U, _ = prefix(reflect(Q))
            cap = U[-1]-U[-3]
            assert p*q > 0 and cap == Q[0][1] and U[-1] == U[-2]
            y = F(cap, H[0][1])
            assert value <= y < F(1, 4)
            assert (y == value) == ((p, q, x[0], o) == (P, Qn, X, O))
            if y == value:
                found.append("".join(str(t-r) for t in x))
            check_gap(H, Q, Z, score, 0, 2, cap, large)
        assert found
        print("bits", r % 2, h, min(found), P-r//2, Qn-r//2)
print("large", sorted(large.items()))
~~~

**Research status.** This English note remains a work in progress. The independent mathematical audit of the complete English WIP and its certificate is complete. A separate final comparison of this edition with the audited draft is pending. It has not been peer reviewed or verified in Lean. External primary sources, priority and public availability of the cited versions remain unchecked.
