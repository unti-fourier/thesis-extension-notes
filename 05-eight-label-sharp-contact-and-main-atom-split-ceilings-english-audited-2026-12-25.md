# Sharp split ceilings for contact and main atoms in eight-label ordered trimming

**Extension 5 · Supplement to the eight-label equality classification · 25 December 2026**

**English research note · Work in progress.** The mathematical conclusions of this supplement received an independent written check. The complete English text and both executable certificates have passed an independent mathematical audit. The English draft of [M] also passed an independent mathematical audit. A separate reviewer subsequently verified the final differences between that draft and the audited edition cited here. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked, priority has not been assessed and the public availability of the dependencies remains unconfirmed.

## Abstract

An extra atom at odd excess can split one letter of an optimal regular configuration. We ask how small the largest permissible fraction of the displaced part can be. Only positions admitting a positive split enter this minimum. The contact answer has fourteen formulas, indexed by the parity of the quotient on division by seven and by the remainder, with a separate finite table for quotients one through three. For each formula we give an interleaving that attains the ceiling when it is below one and permits every fraction in $(0,1)$ when the ceiling is one. When the quotient is at least nine, allowing main letters makes the first main letter or its reflection decisive after optimizing over all types and orientations. The resulting minimum is asymptotic to $1/(3r)$. The proof uses affine functions on integer intervals and exact polynomial comparisons. We include executable certificates and separate tests on physical words.

## 1. The question and its domain

### 1.1. Ordered trimming

Let $X_1,\ldots,X_8$ be independent real random variables with finitely supported probability laws $P_i$. Each label has mass one. Remove zero masses and combine masses of the same label at the same position. A position shared by several labels costs one atom per label there. Order the remaining atoms by increasing position and break ties by increasing label. This weighted string is the physical word. Distinct increasing ranks realize any such string.

For a word $W$ let $T(W)$ be the maximum weight of a nondecreasing subsequence of labels, including the empty choice. For the full word define

$$
 T=\max_{-\infty=c_0\le\cdots\le c_8=+\infty}
       \sum_{i=1}^8 P_i([c_{i-1},c_i]),\qquad
 R=8-T,\qquad E=\sum_{i=1}^7\Pr(X_i>X_{i+1}).
 \tag{1}
$$

Intervals are intersected with the real line. The cuts select a nondecreasing subsequence. Conversely, for a given such subsequence use the largest selected position through row $i$ as the internal cut $c_i$ for $1\le i\le7$, taking $-\infty$ for an empty prefix. This proves the equivalence of the two definitions of retention. The tie rule preserves every strict inversion. Thus $E$ is the sum of the products of the masses in inverted pairs of consecutive labels. We maximize $R^2/E$ for $E>0$ with a total budget of $8+b$ atoms. Consecutive subdivision at distinct ranks preserves both $T$ and $E$, so exact use and an upper budget have the same optimal value.

We study the split words using the full odd excess

$$
 b=2k+1,\qquad k=7r+h,\qquad 0\le h\le6,\qquad r\ge1 .
 \tag{2}
$$

Thus $r$ is the quotient on dividing $k$ by seven. We address $r=0$ separately in §2.3. Contact letters occur in alternating pairs. The other letters in a regular configuration are main letters. Their masses and order are specified below.

### 1.2. Which fraction is optimized?

A regular word before splitting has two components $H,Q$ with their internal orders fixed. A split replaces one letter of mass $w$ in a component by two consecutive letters of that label in that component. Letters of the other component may lie between the two physical ranks. For $H$ we measure the **early** fraction $\alpha/w$ and merge the early piece into the late one to recover the base word. For $Q$ we measure the **late** fraction and merge it into the early one. Keep the receiving rank. Reflection reverses the physical order and replaces each label $a$ by $9-a$. It exchanges these two conventions, preserving retention, energy and the measured fraction.

Fix the model, the base shuffle and the insertion gap. If a positive split attains the optimum, the **ceiling** is the supremum of its allowed fractions. A ceiling strictly between zero and one is included. A ceiling of one means that all fractions in $(0,1)$ are possible and the supremum is unattained. If no positive split attains the optimum, discard the gap. In particular an upper bound of zero forbids the split altogether.

Write $\gamma_{\rm contact}(r,h)$ for the minimum of the positive ceilings of contact letters and $\gamma_{\rm all}(r,h)$ for the same minimum with main letters included. The minima range over **all optimal regular types, both orientations and every permissible placement**. They are minima of finite nonempty sets for $r\ge1$, since adjacent subdivision is always possible. An empty class has no defined minimum. We do not assign it the value zero.

**Theorem 1.** The contact minimum is given by the 21 entries of §5.1 and the 14 cases of §5.3. For $r\ge1$ it is one exactly when $r$ is even and $h=0$. Thus the existence criterion for a proper contact restriction in [M] is recovered, with the sharp numerical ceiling in every case.

**Theorem 2.** If $r\ge9$, a first main letter of $H$ or its reflected counterpart gives the minimum over all letters. Use an optimal oriented type with $\omega\ge0$, choosing the smallest available $t_1$ among those types. With the notation of §2,

$$
 \gamma_{\rm all}(r,h)=\gamma_1=\frac{v/q}{1-d_1}
       <\gamma_{\rm contact}(r,h),\qquad
 \gamma_{\rm all}(r,h)\sim\frac1{3r}.
 \tag{3}
$$

The comparison is global. Section 8 gives exact counterexamples to lowering the uniform threshold to eight and to restricting attention to a prescribed orientation. The theorem makes no assertion about the winner among main and contact letters at every smaller quotient.

## 2. Input from the equality classification

We use the value and equality reduction of [M, §§1, 4–8]. The structural and value theorems [S] and [C] apply at eight labels for $b\ge6$. The classification of all attaining words is supplied by [M]. We spell out the input so that the scope of the optimization and the dependence on that classification are precise.

### 2.1. Regular configurations

Set

$$
 g(t)=\frac{2t}{t+1},\quad
 \delta_r=\frac{2}{(r+1)(r+2)},\quad L=7g(r)+h\delta_r .
$$

Choose seven counts $t_j=r+\varepsilon_j$ with $\varepsilon_j\in\{0,1\}$ and $\sum_j\varepsilon_j=h$. Put $t=t_4=p+q$ with $p,q$ nonnegative integers, and write

$$
 \begin{aligned}
 A&=\sum_{j<4}g(t_j),& B&=\sum_{j>4}g(t_j),\\
 D&=A-B+\frac{2(q-p)}{t+1},&
 M&=L+\frac{8pq}{t+1},\qquad \omega=\frac{D}{M}.
 \end{aligned}
 \tag{4}
$$

For $r\ge1$, the optimal regular types are precisely the maximizers of $L-D^2/M$ among these choices. With $F_b$ their common maximum, the value and the two physical quantities at equality are

$$
 C_{8,8+b}=\frac{64+F_b}{4},\qquad
 T_*=4-\frac{F_b}{16}>3,\qquad
 E_*=1+\frac{F_b}{64}.
 \tag{5}
$$

Here $L<14$ and $M\ge L>0$. Reflection reverses the seven counts, interchanges $p$ and $q$ and changes the sign of $\omega$, leaving $L-D^2/M$ unchanged. This is why an exhaustive high-side calculation over oriented types includes the low side.

The two components have main labels $1234$ in $H$ and $5678$ in $Q$. For $i=1,2,3$ put

$$
 \begin{aligned}
 x_i&=t_i,& y_i&=t_{i+4},\\
 \lambda_i&=\frac{1-\omega}{4(x_i+1)},&
 \mu_i&=\frac{1+\omega}{4(y_i+1)},\\
 d_i&=x_i\lambda_i,& f_i&=y_i\mu_i .
 \end{aligned}
 \tag{6}
$$

Thus $f_i$ is the width called $d_{i+4}$ in [M]. Between consecutive main labels $a,a+1$ insert $x_i$ pairs $(i+1,i)$ of mass $\lambda_i$ per letter for $a=i$ in $H$, and $y_i$ pairs $(i+5,i+4)$ of mass $\mu_i$ per letter for $a=i+4$ in $Q$. Define

$$
 P=\frac{1+(2q+1)\omega}{4(t+1)},\quad
 V^c=\frac{1-(2p+1)\omega}{4(t+1)},\quad
 u=pP,\quad v=qV^c .
 \tag{7}
$$

Append $p$ pairs $(5,4)$ of mass $P$ per letter to $H$ and prepend $q$ such pairs of mass $V^c$ per letter to $Q$. Omit zero counts. Each main mass starts at one and loses the incident ordinary widths in its component. The main 4 and main 5 each lose an additional $u+v$. This restores each row sum to one. The two central masses crossing into the other component are $v$ for low 4 and $u$ for high 5, where high denotes $H$ and low denotes $Q$.

All present masses are positive. For example, make a trial choice by taking $t=r$ for even $r$, and $t=r+1$ for odd $r$ with $h>0$, with $p=q$ in both cases. For odd $r$ and $h=0$ take $t=r$ and $|p-q|=1$. In all cases distribute the large ordinary counts as evenly as possible between the sides. This gives $|D|\le2/(r+1)$. Comparing the optimal loss $D^2/M$ with this trial gives

$$
 |\omega|\le\frac{2}{(r+1)L}\le\frac1{7r},\qquad
 (2t+1)|\omega|\le\frac{2r+3}{7r}<1 .
 \tag{8}
$$

Consequently $d_i,f_i<1/3$ and $u+v=[t+(p-q)\omega]/[4(t+1)]<1/3$. The formulas for a regular optimum give, with $a=\sum_i d_i$ and $c=\sum_i f_i$,

$$
 a+v=c+u=F_b/16,\qquad
 \sum_{i=1}^3\left(\frac{d_i^2}{g(x_i)}+\frac{f_i^2}{g(y_i)}\right)
       +\frac{u^2}{g(p)}+\frac{v^2}{g(q)}+uv=F_b/64 .
 \tag{9}
$$

Omit terms with zero denominator. For the first identity multiply $a+v-c-u$ and $a+c+u+v$ by eight to obtain $D-M\omega$ and $L-D\omega$. For the second, multiplying by 64 and expanding gives $L-2D\omega+M\omega^2$. Each alternating block loses one unit per pair in an optimum, by the disjoint inverted pairs and the choice of one side throughout the block. Its internal products sum to the square of the width divided by $g$ of the count. Hence $T(H)=T(Q)=T_*$ and the total internal energy is $F_b/64-uv$. Consecutive subdivision within a component preserves these identities.

### 2.2. Central transfers

For completeness, the second type of [M] occurs at odd excess with $F_b=L$ and $B>A+g(t)$, or after reflection. Use $p=0$, $q=t$ and $\omega=0$ in the mass rules, dropping the regular optimality test. Move

$$
 \xi=\frac{B-A-g(t)}{16}>0
$$

from the main 4 of $H$ to a new first letter $4_\xi$ of $Q$. This uses the extra letter. Its reflection uses a terminal 5 in $H$. There is no split left to optimize. For $r\ge1$, $|A-B|\le3\delta_r\le g(r)$ rules out the strict inequality. The possible transfer excesses are $3,5,7,9,11$.

### 2.3. The excluded quotient zero

At $k=0$ there is no contact. At $k=1,3,5$ only transfers attain the odd budget, by the parity condition in [M, §8.3]. In these four cases the contact minimum is undefined. At $k=2,4,6$ the regular contact unit is $1/8$ and all regular masses are multiples of it. All prefix weights and the split bound below are multiples as well. A positive contact ceiling is therefore one. We exclude the whole $r=0$ range from the two theorems.

## 3. From physical words to a finite set of gaps

### 3.1. The physical tests

Retain the order of each component and shuffle them. Let $H[:I]$ be its first $I$ letters and $Q[J:]$ the suffix after $J$ letters. For actual masses put

$$
 U_I=T(H[:I]),\qquad V_J=T_*-T(Q[J:]).
$$

Both arrays are nondecreasing. The equality test from [M, §7] is

$$
 \boxed{U_I\le V_J\quad\text{at every physical prefix }(I,J).}
 \tag{G}
$$

Here $I,J$ count letters already used. We recall why the two common labels cause no exception. For an attaining shuffle, every low 4 precedes every high 5. Indeed, a high 5 with some low 4 still to come would allow the high prefix restricted to labels at most 3 to retain at least $3-d_1-d_2-d_3>2$. The remaining low suffix loses at most $1+v<4/3$ from its pure optimum. These choices concatenate and exceed $T_*$. With the stated order, an optimal high prefix and low suffix can always be concatenated, giving necessity of (G).

Conversely (G) bounds every choice in the order $H$ then $Q$. In a nondecreasing choice that returns from $Q$ to $H$, the portion from the first selected $Q$ to the last selected $H$ uses only labels 4 and 5. A pure optimum of $Q$ can retain every 5 by choosing those letters in both incident blocks. Up to any low 4 or 5 it uses only those two labels. The reflected pure optimum of $H$ retains every 4 and from any high 4 or 5 onward uses only these labels. Apply (G) immediately before the first selected $Q$ and immediately after the last selected $H$. The selected initial high mass is bounded by the preceding low mass of labels 4 and 5, by restricting the pure low optimum to the remaining suffix. Likewise the selected final low mass is bounded by the following high mass of labels 4 and 5. These two bounds and the middle portion draw on disjoint masses in those rows, totaling at most $2<T_*$. This treats arbitrarily many returns.

At the first high 3, $U_I\ge2-d_1-d_2>4/3$. As long as a low 4 or 5 remains, the pure low optimum gives $V_J\le1+v<4/3$. Hence all low 4 and 5 letters precede all high 3 letters. Reflection puts all low 6 letters before all high 4 and 5 letters. The cross products on edges 3, 4 and 5 consequently sum to

$$
 v+(1-v)(1-u)+u=1+uv.
$$

Together with (9) this gives $E=E_*$ and (G) gives $T=T_*$. The forced order also identifies every 4 by its side of the first 3, and every 5 by its side of the last 6. Removing the other component exposes the unique repeated adjacent label of the split. Thus the canonical merge of §1.2 applies even if the pieces are far apart in physical rank. The component decoding and uniqueness of the unsplit masses are part of [M, §7.4].

### 3.2. Real masses and attainment of a local bound

For an unsplit regular pair, select a gap with $I<|H|$, and let the next high letter have label $a$ and mass $w$. Write $C_I$ for the best weight of a nondecreasing subsequence of $H[:I]$ ending at a label at most $a$, with zero allowed. Insert the early part of mass $\alpha$ in that gap and leave $w-\alpha$ at the original high rank. The exact condition is

$$
 \boxed{\text{The merged word satisfies (G)},\qquad
         0<\alpha<w,\qquad \alpha\le V_J-C_I .}
 \tag{S}
$$

Indeed the high optimum after the early part and before the late one is $\max(U_I,C_I+\alpha)$. There is no other high letter between them. The first new prefix gives the strongest bound by monotonicity of $V_J$. Once the late part has been read, the high profile is unchanged from the merged model. Removing the early piece and merging it into the later one can only relax the intervening prefix tests. This proves both directions and explains why the merged test is required. Apply reflection for the late part of a low letter.

A candidate gap occurs on some merged feasible path if and only if $U_I\le V_J$. Necessity is immediate. For sufficiency put $H=H_0 a_w H_1$ and $Q=Q_0 Q_1$ with prefix lengths $I,J$. The order $Q_0 H_0 Q_1 a_w H_1$ works by monotonicity. Thus each positive bound at such a gap is realized as a supremum by

$$
 \boxed{Q_0\,H_0\,a_\alpha\,Q_1\,a_{w-\alpha}\,H_1.}
 \tag{10}
$$

For every allowed $\alpha$, this physical witness has $T=T_*$ and $E=E_*$ by §3.1. The number of letters is $8+2k+1$. The gap contributes

$$
 \min\{1,(V_J-C_I)/w\}\quad\text{only if}\quad
 U_I\le V_J\ \text{and}\ V_J>C_I .
 \tag{11}
$$

In particular, $U_I=V_J$ forbids an advancing letter with $C_I=U_I$. A flat letter can still have a positive bound there. This distinction matters when minimizing over strictly positive ceilings.

## 4. Contact profiles and the affine comparison

### 4.1. Profiles of the two components

Define, for $1\le i\le4$,

$$
 B_i=i-\sum_{j<i}d_j,\qquad B'_i=i-u-\sum_{j<i}f_j,\qquad
 W_i=B_i-B'_i=u+\sum_{j<i}(f_j-d_j).
 \tag{12}
$$

In particular $W_4=v$. We describe all profile values, using a stage to mean a main letter followed by its ordinary pairs.

* In $H$, the main $i$ for $i\le3$ brings $U$ to $B_i-d_i$. Each of the $x_i$ pairs first adds $\lambda_i$ and then leaves the value unchanged, ending at $B_i$. The main 4 brings $U$ to $T_*-u$, and the last $p$ pairs raise it to $T_*$ with the same pattern and unit $P$.
* In $Q$, the first $q$ pairs bring $V$ from zero to $v$, first leaving the value unchanged, then adding $V^c$ in each pair. The main $i+4$ for $i\le3$ brings $V$ to $B'_i-f_i$. Each of its $y_i$ pairs first leaves the value unchanged and then adds $\mu_i$, ending at $B'_i$. The main 8 brings $V$ to $T_*$.

For the high profile, before a pair the best prefix may end in the smaller label by retaining all previous smaller members of the same block. On reading the larger label one gains its full mass. On reading the smaller one the best restricted predecessor has weight lower by exactly one unit, since the immediately preceding larger letter must be omitted. Thus the second letter stays flat and has $C_I=U_I-w$, whereas the first letter and every main letter have $C_I=U_I$. The start and end values follow by adding the main masses. Reflection gives the stated low profile for suffix deficits. In particular flat high letters have ceiling one at any feasible gap. A proper contact restriction can occur only at a first letter of a pair.

### 4.2. Which stages can interact?

For the general argument take $r\ge4$, and write $r=2m+e$ with $e\in\{0,1\}$ and $m\ge2$. The type calculation in §5.2 gives $|p-q|\le1$ and $p,q\ge2$. We record uniform bounds to justify discarding all unrelated stages. By (8),

$$
 d_i,f_i<\frac{29}{112},\quad
 |d_i-f_i|\le\frac1{4(r+1)(r+2)}+\frac1{14r},\quad
 \frac{11}{168}\le u,v\le\frac{17}{112}.
 \tag{13}
$$

For the middle estimate use the difference of $x/(x+1)$ at neighboring integers and the two terms involving $\omega$. For the last estimates, both $p/(t+1)$ and $q/(t+1)$ lie in $[1/3,1/2]$. Since $p,q\le m+e$, (8) gives $\max(2p+1,2q+1)|\omega|\le(r+2)/(7r)\le3/14$. Thus for $i=1,2,3$,

$$
 0<\frac{11}{168}-\frac1{60}-\frac1{28}
 \le W_i\le\frac{17}{112}+\frac1{60}+\frac1{28}<\frac{21}{100}.
 \tag{14}
$$

In particular

$$
 B'_{i+1}-f_{i+1}-B_i=1-W_i-f_i-f_{i+1}>\frac14
 \quad(i=1,2).
 \tag{15}
$$

The initial low block ends at $v<1-d_1$. For $i=2,3$ the preceding low stage ends at $B'_{i-1}<B_{i-1}<B_i-d_i$. A later low stage starts above $B_i$ by (15), or reaches $T_*$ at the last low main. Such a stage permits the whole open interval for the next high contact letter of stage $i$. A high central contact begins at or above $T_*-u>B_3>B'_3$, so only the final low value can work and the ceiling is one. This proves that proper restrictions for high contact letters require matching ordinary stages $i$ and $i+4$. The corresponding low conclusion follows by reflection. The small quotients are checked using the complete profiles.

### 4.3. Remaining pairs, including the boundary cases

Just before the advancing high letter let $\ell$ be the number of high pairs remaining in stage $i$, including the pair about to start. In the matching low stage let $n$ be the number of pairs whose second letter is still unread. The low value after the first letter of a pair is the value before that pair, so every such value can be represented by a cut after complete pairs. The ranges are

$$
 1\le\ell\le x_i,\qquad 0\le n\le y_i .
$$

At these cuts the two values are $U_I=C_I=B_i-\ell\lambda_i$ and $V_J=B'_i-n\mu_i$. Put $d=\ell-n-p$. The fraction before truncation at one is

$$
 s_i(d,n)=\frac{V_J-U_I}{\lambda_i}
   =p+d-\frac{W_i}{\lambda_i}+n\left(1-\frac{\mu_i}{\lambda_i}\right).
 \tag{16}
$$

For any integer $d$ the exact interval is

$$
 \boxed{\max(0,1-p-d)\le n\le\min(y_i,x_i-p-d),\quad n\in\mathbb Z.}
 \tag{17}
$$

Drop empty intervals. A negative value in (16) violates the merged test, zero forbids the positive insertion and a positive value gives the ceiling $\min(1,s_i)$. For $d=-1,0,1$ the interval reduces to $[0,x_i-p-d]$, since $p\ge2$ and $x_i\le y_i+1$. Its upper endpoint is at least one since $x_i\ge2m+e$ and $p\le m+e$. For $d=-2,2$ we use the **enlarged** interval $[0,y_i]$ only for inequalities. Section 6 shows that $s_i(-2,n)<0$ and $s_i(2,n)\ge\gamma_{\rm contact}$ as given by the table throughout these enlarged intervals. Changing $d$ by one changes $s_i$ by one for fixed $n$. This deals with every more distant integer without treating an enlarged endpoint as a feasible witness.

## 5. Sharp contact ceilings

### 5.1. Small quotients

The following fractions are the exact minima over the regular models and the gap test (11).

| $r$ | $h=0$ | $h=1$ | $h=2$ | $h=3$ | $h=4$ | $h=5$ | $h=6$ | Oriented models |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $1/4$ | $1/3$ | $1/6$ | $1/3$ | $1/12$ | $1/3$ | $1/9$ | 53 |
| 2 | $1$ | $2/37$ | $1/4$ | $3/41$ | $1/4$ | $1/14$ | $2/3$ | 40 |
| 3 | $4/15$ | $2/5$ | $63/215$ | $1/5$ | $12/215$ | $1/4$ | $3/44$ | 51 |

Here is an exhaustive finite proof, implemented in Appendix B. For each $r,h$ choose all $h$-subsets of the seven count positions and all $p=0,\ldots,t$. Keep exactly the choices giving the largest rational value in (4)–(5), including ties. Construct the two words. For each next high letter $(a,w)$ store the current maximum $U_I$ and the best weight $C_I$ with last label at most $a$. To update the array of best weights with last label at most $j$, take the maximum with $C_I+w$ for each $j\ge a$. The alternatives are precisely omitting and using the new letter. Apply the same recursion to the reflected low word to get all suffix weights. For every $I<|H|$ and $0\le J\le |Q|$ apply (11), retaining the smallest value on contact letters. Because both orientations are enumerated, this includes every low split. The 144 models give 74,664 position pairs before filtering. This is finite even for real masses since (S) has already eliminated the continuous parameter. The construction (10) proves feasibility of each selected gap.

For example, at $b=15$, $r=1,h=0$, take all seven counts equal to one, $p=1,q=0,\omega=-1/7$. In units of $1/28$ the first high main weighs 24 and the next high letter is a 2 of weight 4. After the first low main and its ordinary pair, $28V_3=25$. Thus $I=1,J=3$ gives the ceiling $(25-24)/4=1/4$. The example in [M, §8.2] uses $p=0,q=1$ and a different gap with ceiling $1/3$. Each value governs its own word, and the smaller one is the contact minimum.

### 5.2. All optimal types for $r=2m+e$, $m\ge2$

Let $a_0,b_0$ count the ones in $\varepsilon_1,\varepsilon_2,\varepsilon_3$ and $\varepsilon_5,\varepsilon_6,\varepsilon_7$, respectively, and let $z=\varepsilon_4$. The integer identity of [C, §3.1] gives

$$
 D/\delta_r=a_0-b_0+(q-p)(r+2-z)\equiv k\pmod 2 .
 \tag{18}
$$

For $e=1,h=0$ the bits all vanish. The smallest possible $|p-q|$ is one, and exactly the two nearest splits minimize $|D|$ and maximize $M$. In every other case choose $z=e$, $p=q=m+e$ and $|a_0-b_0|\le1$. These counts exist since $0\le h-e\le6$ in this branch. They realize $|D|/\delta_r=0$ or $1$ according to parity. Any unequal split has $|D|/\delta_r\ge r+1-3\ge2$, so in the odd case it has magnitude at least three. Its denominator satisfies

$$
 M\le L+2(r+1)<2\left(L+\frac{2r^2}{r+1}\right),
$$

and the quantity in parentheses is at most the trial denominator. This excludes the larger magnitude even after division by $M$. In the even case a nonzero numerator already loses. Equal splits force $z=e$ and the smallest absolute imbalance. This proves exhaustiveness with every permutation on either side included.

The numbers of oriented types follow by evaluating $\binom3{a_0}\binom3{b_0}$ for each allowed pair of counts and summing, with the two exceptional center choices included.

| $e$ | $h=0$ | $h=1$ | $h=2$ | $h=3$ | $h=4$ | $h=5$ | $h=6$ | Total |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 6 | 9 | 18 | 9 | 6 | 1 | 50 |
| 1 | 2 | 1 | 6 | 9 | 18 | 9 | 6 | 51 |

### 5.3. The fourteen formulas and attaining data

Use the positive polynomials

$$
 \begin{aligned}
 D_h(m)&=4m^3+18m^2+14m+(h+1)/2\quad(h=1,3,5),\\
 I(m)&=2m^4+14m^3+26m^2+17m+4,\\
 J(m)&=4m^4+32m^3+79m^2+76m+24 .
 \end{aligned}
 \tag{19}
$$

The bit string is $\varepsilon_1\cdots\varepsilon_7$, the stage $i$ starts at one, and $d$ is the signed offset in (16). The displayed $\Gamma$ is $\gamma_{\rm contact}(r,h)$.

| $e$ | $h$ | $\Gamma$ | Bits | $p$ | $i$ | $d$ | $n$ |
|---:|---:|:---|:---:|---:|---:|---:|---:|
| 0 | 0 | $1$ | 0000000 | $m$ | 1 | 1 | 0 |
| 0 | 1 | $m(m+1)/D_1(m)$ | 0000100 | $m$ | 1 | 0 | 0 |
| 0 | 2 | $1/(2m+2)$ | 1000010 | $m$ | 2 | 0 | 0 |
| 0 | 3 | $m(m+1)/D_3(m)$ | 0100110 | $m$ | 1 | 0 | 0 |
| 0 | 4 | $1/(2m+2)$ | 1100101 | $m$ | 3 | 0 | 0 |
| 0 | 5 | $m(m+1)/D_5(m)$ | 0110111 | $m$ | 1 | 0 | 0 |
| 0 | 6 | $(m+1)/(2m+1)$ | 1110111 | $m$ | 1 | 1 | 0 |
| 1 | 0 | $(m+1)^2/[(2m+1)(m+4)]$ | 0000000 | $m+1$ | 1 | 0 | 0 |
| 1 | 1 | $(m+1)/(2m+3)$ | 0001000 | $m+1$ | 1 | 0 | 0 |
| 1 | 2 | $I(m)/J(m)$ | 0001100 | $m+1$ | 2 | 0 | 0 |
| 1 | 3 | $m/(2m+3)$ | 0011100 | $m+1$ | 2 | 0 | 0 |
| 1 | 4 | $(m+1)^2(m+2)/J(m)$ | 1101001 | $m+1$ | 3 | $-1$ | $m+1$ |
| 1 | 5 | $1/(2m+2)$ | 1101011 | $m+1$ | 2 | 0 | 0 |
| 1 | 6 | $(m+2)/(4m^2+22m+18)$ | 1101111 | $m+1$ | 1 | 0 | 0 |

All rows have the types just proved optimal. Set $\ell=p+n+d$. When $n=0$, $\ell$ is $m$ or $m+1$, between one and $x_i$. In the remaining row, odd $r$ with $h=4$, we have $p=m+1$, $q=m+1$, $i=3$, $x_3=2m+1$, $y_3=2m+2$, $n=m+1$ and $\ell=2m+1$. In particular the third high main has just been read. This row needs the indicated low cut inside its stage.

Choose complete-pair cuts

$$
 I_0=i+2\left(\sum_{j=1}^i x_j-\ell\right),\qquad
 J_0=2q+i+2\left(\sum_{j=1}^i y_j-n\right).
 \tag{20}
$$

The next high letter is $i+1$ with mass $\lambda_i$. Substitution into (16) gives $s_i(d,n)=\Gamma$ in all fourteen rows. The identity and sign checks in §6 certify these substitutions for every $m$. Thus $V_{J_0}-U_{I_0}=\Gamma\lambda_i>0$. Use (10) at this gap with $\alpha=\Gamma\lambda_i$ when $\Gamma<1$. For $\Gamma=1$ take any fraction in $(0,1)$ and approach one from below. This proves the upper bounds on the minima with actual feasible words. The lower bounds follow next.

## 6. A certificate for every integer $m\ge2$

### 6.1. Positive denominators and degree bounds

For a fixed parity, bit string and offset $p-m$, define integer polynomials

$$
 \begin{aligned}
 a_*&=r+1,\qquad b_*=r+2,\qquad
 l_j=b_*-\varepsilon_j=\frac{a_*b_*}{t_j+1},\\
 K&=14r b_*+2h+8pq\,l_4,\qquad
 N=2(a_0-b_0)+2(q-p)l_4,\qquad Z=4K a_*b_* .
 \end{aligned}
 \tag{21}
$$

Then $K=a_*b_* M>0$, $N=a_*b_* D$, $\omega=N/K$, and $Z$ is a common mass denominator. Use tildes for multiplication by $Z$. In the certificate $X_i,Y_i$ denote scaled letter masses. The integer units are

$$
 X_i=\widetilde\lambda_i=(K-N)l_i,\quad
 Y_i=\widetilde\mu_i=(K+N)l_{i+4},\quad
 \widetilde P=[K+(2q+1)N]l_4,\quad
 \widetilde V^c=[K-(2p+1)N]l_4 .
$$

All are positive by (8). Use $\widetilde d_i=x_iX_i$, $\widetilde f_i=y_iY_i$ and
$\widetilde W_1=p\widetilde P$, $\widetilde W_{i+1}=\widetilde W_i+\widetilde f_i-\widetilde d_i$. Equation (16) becomes

$$
 s_i(d,n)=\frac{(p+n+d)X_i-nY_i-\widetilde W_i}{X_i}.
 \tag{22}
$$

All endpoints, adjacent integers used below and the witness choices are affine in $m$. The offset $p-m$ is fixed, as is $q-p$. The degrees of $K,N$ are at most three and one. Those of $Z$, each unit, each scaled width and the numerator of (22) are at most five, four, five and five, respectively. A chart numerator or denominator has degree at most four. Each comparison between (22) and the chart thus has degree at most nine after cross multiplication. The main comparisons in §7 have degree at most ten. In particular a common bound of eleven is safe throughout. All denominators cleared are strictly positive.

### 6.2. Integer sign verification

For any of the resulting polynomials $P_0$ of degree at most eleven, at a specified starting integer $m_0$ use

$$
 P_0(m_0+j)=\sum_{a=0}^{11}\binom ja\,\Delta^aP_0(m_0)
 \qquad (j=0,1,2,\ldots),
 \tag{23}
$$

where $\Delta P_0(m)=P_0(m+1)-P_0(m)$. This follows from the binomial expansion of the shift operator $(1+\Delta)^j$, since higher differences vanish. The twelve consecutive values from $m_0$ determine the initial differences. All zero differences certify an identity. Nonnegative differences certify nonnegativity, and a positive constant term additionally certifies strict positivity. For contact comparisons $m_0=2$. In Appendix A the largest nonzero difference index is eight. The a priori degree bound, together with (23), is what makes this an all-integer certificate.

For each chart row the code verifies the identity with (22) at its stated witness, positivity and the sign of $1-\Gamma$ (identity for $e=h=0$, strict positivity otherwise). For a general test of (22) classify its value at $m_0$ by sign. In the negative case certify strict positivity of the negated numerator. In the zero case certify the numerator identity. In the positive case certify $s_i(d,n)-\Gamma\ge0$ by cross multiplication. Since $\Gamma>0$, this also proves the positive sign for the entire range.

### 6.3. Endpoint and neighbor rules

There are $101\cdot3\cdot5=1,515$ affine functions of $n$ indexed by the oriented type, high stage and $d=-2,-1,0,1,2$. Use the two endpoints $0,N_0$ with $N_0=y_i$ at $|d|=2$ and $N_0=x_i-p-d$ otherwise. Signs in the table refer to the raw slack (22), from left to right.

| Endpoint signs | Number | Extra integer tested |
|:---:|---:|:---|
| $-,-$ | 727 | none |
| $+,+$ | 727 | none |
| $0,0$ | 29 | none |
| $0,-$ | 6 | none |
| $-,0$ | 6 | none |
| $0,+$ | 6 | $1$ |
| $+,0$ | 6 | $N_0-1$ |
| $-,+$ | 4 | $1$ for $e=0$, $N_0-1$ for $e=1$ |
| $+,-$ | 4 | $N_0-1$ for $e=0$, $1$ for $e=1$ |

When neither endpoint is positive, affinity excludes a positive value between them. When both are positive, the smaller one suffices. If a zero endpoint faces a positive one, the nearest positive integer position to that endpoint has the smallest positive slack. For opposite signs the additional point is the inward neighbor of one endpoint. The code certifies that this neighbor has the sign of the **other** endpoint. There is no integer strictly between adjacent positions. On the rest of the interval both ends have that same sign and the preceding argument applies. This is the reason no real root rounding is needed.

The 1,515 lines give 3,050 individual comparisons, since $2\cdot1515+12+8=3050$. All $d=-2$ lines have two negative endpoints, and all $d=2$ lines have two positive endpoints certified at least $\Gamma$. By (17) and the unit change in $d$, every positive feasible value of (16) is at least $\Gamma$. Taking the minimum with one respects this lower bound. The other contacts have only full ceilings if feasible, by §4. Together with (20) and the finite proof for small quotients, this proves Theorem 1.

## 7. When main letters are allowed

### 7.1. The three nontrivial main comparisons

Each main letter has $C_I=U_I$, so the first strictly larger low value gives the smallest positive ceiling for that letter. Use $r\ge4$ in this local calculation. At main 1 the high prefix is empty. The first positive low value appears just after its first central pair and equals $V^c=v/q$. Thus the first main ceiling in each orientation is

$$
 \gamma_1(T_0)=\frac{V^c}{1-d_1}<\frac14 ,
 \tag{24}
$$

where $T_0$ denotes the oriented type. The bound follows from $V^c\le(17/14)/[4(t+1)]$ and (13). The gap $I=0,J=2$ and early mass $\alpha=V^c$ give the word (10) at the included cap.

For main $i+1$ with $i=1,2$, the high value is $B_i$ and the low stage $i$ ends below it since $W_i>0$. The next low main brings the value strictly above it by (15). Hence the ceiling is the minimum of one and

$$
 \frac{1-W_i-f_i-f_{i+1}}{1-d_i-d_{i+1}}>\frac14.
 \tag{25}
$$

For main 4 the low value $B'_3$ is below $B_3$, and only the final value $T_*$ is larger. The main mass is $T_*-u-B_3$, so the ceiling is one. This accounts for every high main letter. Reflection accounts for the low ones.

### 7.2. Choice of orientation and comparison with all contacts

Now suppose $r\ge9$. In each parity and remainder family, consider the optimal types of §5.2. Choose one with $\omega\ge0$ and then the smallest possible $t_1$ there. Such a type exists by reflection. The sign of $\omega$ is independent of $m$ by (18). Within the nonnegative group the values of $p,q,\omega$ are fixed for fixed $r,h$. Indeed the only unequal splits have $e=1,h=0$, when the sign selects the order. In the other families $p=q$ and the sign selects the ordinary imbalance. Thus minimizing $t_1$ minimizes $d_1$ and hence (24) in that group. The lexicographically first allowed bit string with nonnegative sign does this. Denote this reference type by $T_+$.

The remaining inequalities are certified by (23), now starting at $m_0=5-e$ so that $r\ge9$ in both parities. Here are all polynomial tests for the main letters, with the units of §6.1.

* For each oriented type compare (24) to the reference. Take the numerator of the difference by cross multiplication using the pair $(\widetilde V^c,Z-\widetilde d_1)$ at each type. It is identically zero for the same $t_1$ and $N$ as the reference, and strictly positive otherwise.
* For each of the other two nontrivial main comparisons take $4(Z-\widetilde W_i-\widetilde f_i-\widetilde f_{i+1})-(Z-\widetilde d_i-\widetilde d_{i+1})$. Both polynomials are strictly positive, confirming (25) independently of the elementary estimate.

These give $101\cdot3=303$ comparisons. The test for a tie is independent of $m$, since the possible $N$ in a family differ only in sign or all vanish. Finally compare $\Gamma$ to (24) for $T_+$ in each of the fourteen rows. All fourteen cross differences are strictly positive. In the odd rows $h=2,4$, the reference has $t_1=r$, so $Z-\widetilde d_1$ contains the factor $r+2=2m+3$. The chart denominator also contains it, since

$$
 J(m)=(2m+3)(2m^3+13m^2+20m+8).
$$

The code cancels this positive common factor from the cross difference. All other comparisons use the displayed numerators directly. The exact difference tests, including degrees, are in Appendix A.

It follows that (24) at $T_+$ gives the minimum over all letters, including the low letters through reflection. Since $p,q=r/2+O(1)$, we have $M=2r+O(1)$ and $D=O(1/r)$ in these families, uniformly in the remainder. Therefore $\omega=O(r^{-2})$, $V^c\sim1/(4r)$ and $1-d_1\to3/4$. This proves (3) and Theorem 2.

## 8. Two limits on the conclusion

These examples follow from the exact formulas. The finite profile scans in §9 verify both comparisons independently of the polynomial certificate. The selected contact witnesses are also checked directly as physical words.

**The uniform starting quotient cannot be lowered to eight.** Take $r=8,h=1$, so that $k=57$ and $b=115$. The six possible types have $p=q=4$ and a single large ordinary count. According as it is the first count, another high count or a low count, (24) gives $298/8379$, $298/8409$ or $121/3362$. Thus even the smallest first main ceiling exceeds the contact value

$$
 \frac{20}{601}<\frac{298}{8409}.
$$

The other main ceilings exceed $1/4$ by §7.1. For the contact take the bits $0000100$, $\omega=-1/1201$, $i=1$, $\ell=4$, $n=0$. Here $\lambda_1=601/21618$ and $4\lambda_1-u=10/10809$. The ratio is $20/601$, with its attaining word given by (10).

**A prescribed high orientation can favor a contact above the threshold.** Let $r=10,h=1$, so $k=71$, $b=143$. Keep the bits $0000100$ and split only on the high side. Now $p=q=5$, $\omega=-1/2041$, $\lambda_1=1021/44902$ and $5\lambda_1-u=15/22451$. Stage one with $\ell=5,n=0$ gives $30/1021$. In this orientation $V^c=513/22451$ and $1-d_1=17346/22451$. The resulting order is

$$
 \underbrace{\frac{1015}{34702}}_{\text{global first main}}
   <\underbrace{\frac{30}{1021}}_{\text{specified contact}}
   <\underbrace{\frac{171}{5782}}_{\text{specified first main}}.
$$

For the leftmost value take the bits $0010000$ and $\omega=1/2041$ in (24). The sharp global result thus requires comparison of the oriented types.

## 9. Reproduction and the scope of the calculations

The two appendices use integer arithmetic and exact rational arithmetic from the Python standard library. The calculation uses Python 3 with the standard integer least common multiple function. Run them in order in one namespace with assertions enabled. They need no files or external data. Appendix A supplies the polynomial certificates in §§5–7. The exhaustive part of Appendix B for $r=1,2,3$ proves the 21 small entries by (11). The remaining calculations in Appendix B are auxiliary checks.

The separate check constructs actual components from (4), (6) and (7), computes the prefix arrays without the stage formulas, and scans every high insertion position paired with every low prefix. It takes $1\le r\le13$ and $0\le h\le6$. For $r\ge4$ the maximizing sets obtained by optimizing over the integer central splits are compared with §5.2. For each chart entry tested, the indicated model and cuts are used to construct a physical word. For the small quotients a minimizing gap is selected by the scan. For every $9\le r\le13$ and every remainder the first main witness is checked as well.

For a proper ceiling, test half the allowed mass, the exact upper mass and the midpoint between the upper mass and the whole letter. For a ceiling of one, test half the letter. Include the reflection of each such word. The direct physical recursion scans from right to left, appends the best possible suffix to each new label, and counts the mass of the next smaller label to its right for the inversion products. It checks every row sum, positivity and $E=E_*$ in these tests. For the two allowed masses at a proper bound it checks $T=T_*$. For the larger mass it checks the exact excess in retention over $T_*$, hence a strictly smaller quotient at the same positive cost.

| Calculation | Count |
|:---|---:|
| Oriented regular models at $1\le r\le13$ | 649 |
| Pairs of positions before filtering | 2,576,964 |
| Models in the exhaustive small calculation | 144 |
| Position pairs in that calculation | 74,664 |
| Selected contact gaps | 91 |
| Selected first main gaps | 35 |
| Physical words at allowed masses, including reflections | 492 |
| Physical words above the cap, including reflections | 240 |

There are 120 proper gaps and six with ceiling one in the selected set. The counts therefore give $120\cdot4+6\cdot2=492$ allowed cases and $120\cdot2=240$ negative controls. The finite tests check particular words and masses. The full intervals of real masses follow from (G) and (S), and the infinite range of integers from the difference certificates.

**Historical sample identity remains on hold.** The membership of a previous collection of 1,566 samples has not been established. The counts here describe the calculations defined in this supplement. None of the conclusions requires identifying that earlier collection.

## 10. Companion manuscripts

The dependence on [M] is mathematical, in particular for the completeness of the two configuration types. Its publication status and the availability of the cited versions are unconfirmed. The filenames and SHA-256 digests identify the texts used. The versions of [S] and [C] cited here are those prepared for publication. Their mathematical passages used here agree with the corresponding audited versions.

**[M]** *Sharp ordered trimming for eight labels at every finite atom budget*. Audited English edition dated 25 December 2026. This is the edition on which publication of this supplement depends. See §1 for the problem and value, §§4–6 for the reduction and equality types, §7 for physical interleavings and decoding, §8 for the mass interval, example and existence criterion, and §12 for the companion versions.

`05-eight-label-all-finite-atomic-budgets-central-configurations-words-and-split-restrictions-english-audited-2026-12-25.md`

SHA-256 `08e79152b810d226e70a708dd7888ff918b72fd8a39800006ea6efe2323cf225`

**[S]** *A structural reduction for ordered trimming with a finite atom budget in small dimensions*. Manuscript dated 24 December 2026, publication candidate dated 25 December 2026. The structural reduction in §1 applies for eight labels at excess at least six.

`05-small-dimension-atomic-budget-structural-reduction-english-public-2026-12-25.md`

SHA-256 `537ab941849f7b7a14e8d0d013e5976ecc107d46ff8def55228ff9164dede992`

**[C]** *Central optimization and exact ordered trimming under a total atom budget*. Publication candidate dated 25 December 2026. The value theorem in §1 covers our range. Section 3.1 gives the integer imbalance identity. The value result leaves the full equality classification open in that manuscript.

`05-central-optimization-closed-form-large-atomic-budgets-english-public-2026-12-25.md`

SHA-256 `bb4fe772774145436b30c398798d766055698181710465a15b75264566214a6b`

**[N]** *Sharp ordered trimming for seven labels with six to eighteen extra atoms*. Audited English manuscript dated 25 December 2026. See §1 for the seven-label range and §7.1 for the two-row equality conditions (N15) used in the reduction in [M].

`05-seven-label-finite-atomic-budgets-six-through-eighteen-and-extremal-words-english-audited-2026-12-25.md`

SHA-256 `9223e32f87387c3d7a90446bbb93420f486d66dac0acc2f418984b5218ee2aa6`

**[6]** *Sharp ordered trimming for six labels with 6 to 191 extra atoms*. Audited English manuscript dated 25 December 2026. Theorem 1 specifies the six-row range, included here to distinguish the companion problems.

`05-six-label-finite-atomic-budgets-six-through-one-hundred-ninety-one-english-audited-2026-12-25.md`

SHA-256 `033e84876c0baee40e04332891d6054a7b01b53a33aa4d4a705f9b2521332882`

## Appendix A. Polynomial certificate

The code uses zero-based stage indices internally. The witness table uses one-based indices. The negative entry in the last column of the code represents $m+1$. In the sign verifier the mode 'w' means weak nonnegativity and '0' means an identity. All other modes require strict positivity after any change of sign. The function for comparing two fractions takes the difference of cross products.

The code block has 5,676 bytes, 182 LF and SHA-256 `28c20142193d4002f03180bb9d40cba55be2f6831e256a9e380b9273288c18cd`. The digest covers the UTF-8 code including its final LF and excludes the fences.

~~~python
from itertools import combinations
from collections import Counter
from functools import lru_cache
assert __debug__

# Order of each row: upper counts, offset in p=m+offset, stage, d, n.
# A negative last entry stands for m+1.
rows = [
    ("0000000",0,1, 1, 0), ("0000100",0,1, 0, 0),
    ("1000010",0,2, 0, 0), ("0100110",0,1, 0, 0),
    ("1100101",0,3, 0, 0), ("0110111",0,1, 0, 0),
    ("1110111",0,1, 1, 0),
    ("0000000",1,1, 0, 0), ("0001000",1,1, 0, 0),
    ("0001100",1,2, 0, 0), ("0011100",1,2, 0, 0),
    ("1101001",1,3,-1,-1), ("1101011",1,2, 0, 0),
    ("1101111",1,1, 0, 0)
]

def types(e,h):
    for pos in combinations(range(7),h):
        z = ''.join(str(int(i in pos)) for i in range(7))
        a = z[:3].count('1')
        b = z[4:].count('1')
        if e and not h:
            yield (e,z,0)
            yield (e,z,1)
        elif int(z[3]) == e and abs(a-b) <= 1:
            yield (e,z,e)

@lru_cache(None)
def data(m,T):
    e,z,j = T
    r,p = 2*m+e,m+j
    a,b = r+1,r+2
    x = [r+int(c) for c in z]
    q = x[3]-p
    l = [b-int(c) for c in z]
    K = 14*r*b + 2*z.count('1') + 8*p*q*l[3]
    N = 2*(z[:3].count('1')-z[4:].count('1')) + 2*(q-p)*l[3]
    den = 4*K*a*b
    X = [(K-N)*j for j in l[:3]]
    Y = [(K+N)*j for j in l[4:]]
    U = (K+(2*q+1)*N)*l[3]
    V = (K-(2*p+1)*N)*l[3]
    D = [s*t for s,t in zip(X,x[:3])]
    E = [s*t for s,t in zip(Y,x[4:])]
    W = [p*U]
    for d,f in zip(D,E):
        W.append(W[-1]+f-d)
    assert W[-1] == q*V
    return x,p,q,den,X,Y,U,V,D,E,W,N

def slack(m,T,i,d,n):
    x,p,q,Z,X,Y,U,V,D,E,W,N = data(m,T)
    return ((p+n+d)*X[i]-n*Y[i]-W[i],X[i])

def witness(m,e,h):
    z,j,i,d,f = rows[7*e+h]
    T = e,z,j
    n = m+1 if f<0 else f
    x,p = data(m,T)[:2]
    assert 1 <= p+n+d <= x[i-1] and 0 <= n <= x[i+3]
    return T,i-1,d,n

def target(m,e,h):
    return slack(m,*witness(m,e,h))

def chart(m,e,h):
    if not e:
        if h==0:
            return 1,1
        if h%2:
            return m*(m+1),4*m**3+18*m**2+14*m+(h+1)//2
        return (m+1,2*m+1) if h==6 else (1,2*m+2)
    J = 4*m**4+32*m**3+79*m**2+76*m+24
    I = 2*m**4+14*m**3+26*m**2+17*m+4
    return [((m+1)**2,(2*m+1)*(m+4)),(m+1,2*m+3),
            (I,J),(m,2*m+3),((m+1)**2*(m+2),J),
            (1,2*m+2),(m+2,4*m**2+22*m+18)][h]

def cross(a,b):
    return a[0]*b[1]-b[0]*a[1]

deg = Counter()
calls = Counter()
def certify(name,seq,mode='+'):
    calls[name] += 1
    c = []
    assert len(seq)==12 and all(type(x) is int for x in seq)
    while seq:
        c.append(seq[0])
        seq = [b-a for a,b in zip(seq,seq[1:])]
    if mode=='0':
        assert not any(c), (name,c)
    else:
        assert min(c)>=0 and (mode=='w' or c[0]>0), (name,c)
    deg[name] = max(deg[name],max((i for i,z in enumerate(c) if z),default=0))

def sign(x):
    return '+' if x>0 else '-' if x<0 else '0'

def contact(e,h,T,i,d):
    def end(m):
        x,p = data(m,T)[:2]
        return x[i+4] if abs(d)==2 else x[i]-p-d
    def test(choice):
        seq = []
        for m in range(2,14):
            n = end(m)+choice[1] if choice[0] else choice[1]
            assert 0<=n<=end(m)
            seq.append(slack(m,T,i,d,n))
        s = sign(seq[0][0])
        if s=='+':
            certify('contact',[cross(a,chart(m,e,h))
                               for m,a in enumerate(seq,2)],'w')
        else:
            certify('contact',[-a for a,b in seq],s)
        return s
    pair = test((0,0))+test((1,0))
    count[pair] += 1
    if abs(d)==2:
        assert pair == ('--' if d<0 else '++')
    if pair in ('0+','+0'):
        assert test((0,1) if pair=='0+' else (1,-1))=='+'
    if pair in ('-+','+-'):
        near_left = (pair=='-+') != bool(e)
        assert test((0,1) if near_left else (1,-1)) == pair[int(near_left)]

count = Counter()
families = [0,0]
for e in range(2):
    for h in range(7):
        models = list(types(e,h))
        families[e] += len(models)
        assert witness(2,e,h)[0] in models
        certify('identity',[cross(target(m,e,h),chart(m,e,h)) for m in range(2,14)],'0')
        certify('positive',[chart(m,e,h)[0] for m in range(2,14)])
        certify('ceiling',[b-a for a,b in (chart(m,e,h) for m in range(2,14))],
                '0' if (e,h)==(0,0) else '+')
        for T in models:
            for i in range(3):
                for d in range(-2,3):
                    contact(e,h,T,i,d)
assert families==[50,51] and sum(count.values())==1515
assert calls['contact']==3050 and deg['contact']==8
print('families',families,'lines',sum(count.values()),'signs',sorted(count.items()))

def mainfrac(m,T,i):
    x,p,q,Z,X,Y,U,V,D,E,W,N = data(m,T)
    top = V if i==0 else Z-W[i-1]-E[i-1]-E[i]
    bot = Z-D[i]-(D[i-1] if i else 0)
    return top,bot

def pick(e,h):
    return min(T for T in types(e,h) if data(2,T)[-1]>=0)

def separate(m,e,h,R):
    z = cross(chart(m,e,h),mainfrac(m,R,0))
    if e and h in (2,4):
        assert R[1][0]=='0' and z%(2*m+3)==0
        return z//(2*m+3)
    return z

def maincheck(m,T,i,R):
    a,b = mainfrac(m,T,i)
    if i==0:
        return cross((a,b),mainfrac(m,R,0))
    return 4*a-b

for e in range(2):
    for h in range(7):
        R = pick(e,h)
        ms = range(5-e,17-e)
        certify('separation',[separate(m,e,h,R) for m in ms])
        for T in types(e,h):
            tie = (T[1][0],data(2,T)[-1]) == (R[1][0],data(2,R)[-1])
            for i in range(3):
                seq = [maincheck(m,T,i,R) for m in ms]
                certify('main',seq,'0' if i==0 and tie else '+')
assert calls['main']==303 and calls['separation']==14 and max(deg.values())==8
print('comparisons',sorted(calls.items()))
print('degrees',sorted(deg.items()))
~~~

## Appendix B. Small quotients and direct physical checks

Continue after Appendix A in the same namespace. The third field of a letter marks a main letter by zero and a contact by a positive integer. The component construction, full profile scan and direct physical recursion use the original mass formulas. Appendix A supplies the predicted types, values and witness cuts for the comparisons starting at $r=4$.

The code block has 5,425 bytes, 176 LF and SHA-256 `4aa7e2ad7f788f3d4d2a68fa02533a2bf1b21fcc53a05bb54d1501712cb64090`. The digest covers the UTF-8 code including its final LF and excludes the fences.

~~~python
# Continue in the namespace of Appendix A.
from fractions import Fraction as F
from math import lcm

small = [
    '1/4 1/3 1/6 1/3 1/12 1/3 1/9',
    '1 2/37 1/4 3/41 1/4 1/14 2/3',
    '4/15 2/5 63/215 1/5 12/215 1/4 3/44'
]
tot = Counter()

def g(j):
    return F(2*j,j+1)

def models(r,h):
    out = []
    for pos in combinations(range(7),h):
        z = ''.join(str(int(i in pos)) for i in range(7))
        x = [r+int(c) for c in z]
        t = x[3]
        A,B = sum(map(g,x[:3])),sum(map(g,x[4:]))
        L = A+B+g(t)
        for p in range(t+1):
            q = t-p
            D = A-B+F(2*(q-p),t+1)
            M = L+F(8*p*q,t+1)
            out.append((L-D*D/M,z,p,D/M))
    top = max(a[0] for a in out)
    return [a for a in out if a[0]==top]

def rev(H):
    return [(9-a,w,c) for a,w,c in H[::-1]]

def build(r,item):
    score,z,p,om = item
    x = [r+int(c) for c in z]
    t = x[3]
    q = t-p
    u = F(p,4*(t+1))*(1+(2*q+1)*om)
    v = F(q,4*(t+1))*(1-(2*p+1)*om)
    def side(cnt,slope,k,d):
        mass = [g(j)*(1-slope)/8 for j in cnt]
        w = [F(0)]+mass+[u+v]
        H = []
        for a in range(1,5):
            H.append((a,1-w[a-1]-w[a],0))
            if a<4:
                j = cnt[a-1]
                H.extend([(a+1,w[a]/j,a),(a,w[a]/j,a)]*j)
        if k:
            H.extend([(5,d/k,4),(4,d/k,4)]*k)
        return H
    H = side(x[:3],om,p,u)
    Q = rev(side(x[::-1][:3],-om,q,v))
    Z = lcm(*(w.denominator for a,w,c in H+Q))
    def integer(H):
        return [(a,int(w*Z),c) for a,w,c in H]
    return integer(H),integer(Q),Z,score

def profile(word):
    best = [0]*9
    U,C = [0],[]
    for a,w,c in word:
        C.append(best[a])
        new = best[a]+w
        for j in range(a,9):
            best[j] = max(best[j],new)
        U.append(best[8])
    return U,C

def physical(W,Z,score,excess):
    dp = [0]*10
    mass = [0]*10
    products = 0
    for a,w,c in W[::-1]:
        assert w>0
        products += w*mass[a-1]
        mass[a] += w
        dp[a] = w+max(dp[a:])
    assert mass[1:9]==[Z]*8
    assert F(products,Z*Z)==1+score/64 and products>0
    assert F(max(dp),Z)==4-score/16+excess
    tot['above' if excess else 'optimal'] += 1

def exercise(bundle,i,j):
    H,Q,Z,score = bundle
    U,C = profile(H)
    R,_ = profile(rev(Q))
    V = U[-1]-R[len(Q)-j]
    a,w,c = H[i]
    assert C[i]==U[i]<V
    cap = min(w,V-C[i])
    assert cap>0
    for z in ([cap,2*cap,w+cap] if cap<w else [w]):
        # z represents twice the early mass in integer units.
        left = Q[:j]+H[:i]
        mid = Q[j:]
        right = H[i+1:]
        def twice(S):
            return [(x,2*y,k) for x,y,k in S]
        W = twice(left)+[(a,z,c)]+twice(mid)+[(a,2*w-z,c)]+twice(right)
        excess = F(max(0,z-2*cap),2*Z)
        physical(W,2*Z,score,excess)
        physical(rev(W),2*Z,score,excess)
    return F(cap,w)

def scan(bundle):
    H,Q,Z,score = bundle
    U,C = profile(H)
    R,_ = profile(rev(Q))
    T = U[-1]
    assert T==R[-1]==Z*(4-score/16)
    V = [T-x for x in R[::-1]]
    best = {}
    for i,(a,w,c) in enumerate(H):
        for j,v in enumerate(V):
            tot['pairs'] += 1
            if v<U[i] or v<=C[i]:
                continue
            key = (F(min(w,v-C[i]),w),C[i]!=U[i],i,j)
            b = bool(c)
            if b not in best or key<best[b]:
                best[b] = key
    return best

for r in range(1,14):
    m,e = divmod(r,2)
    size = 0
    for h in range(7):
        group = models(r,h)
        size += len(group)
        if r<=3:
            tot['small models'] += len(group)
        bundles = {(item[1],item[2]):build(r,item) for item in group}
        scans = {k:scan(b) for k,b in bundles.items()}
        contact_min = min((v[True],k) for k,v in scans.items())
        main_min = min(v[False][0] for v in scans.values())
        if r<=3:
            (val,flat,i,j),key = contact_min
            assert not flat and val==F(small[r-1].split()[h])
        else:
            assert {(e,z,p-m) for z,p in bundles}==set(types(e,h))
            val = F(*chart(m,e,h))
            T,s,d,n = witness(m,e,h)
            _,z,j0 = T
            x = [r+int(c) for c in z]
            p = m+j0
            key = z,p
            ell = p+d+n
            i = s+1+2*(sum(x[:s+1])-ell)
            j = s+1+2*(x[3]-p+sum(x[4:5+s])-n)
            assert bundles[key][0][i][2]==s+1 and val==contact_min[0][0]
        if r==1 and h==0:
            assert scans['0000000',0][True][0]==F(1,3)
        assert exercise(bundles[key],i,j)==val
        tot['contact'] += 1
        if r>=9:
            T = pick(e,h)
            assert main_min==F(*mainfrac(m,T,0))<val
            assert exercise(bundles[T[1],m+T[2]],0,2)==main_min
            tot['main'] += 1
        if (r,h) in ((8,1),(10,1)):
            k0 = '0000100',m
            if r==8:
                assert val==F(20,601)<main_min==F(298,8409)
            else:
                assert main_min==F(1015,34702)<val==F(30,1021)
                assert val<scans[k0][False][0]==F(171,5782)
            assert scans[k0][True][0]==val
        if r==3 and h==6:
            tot['small pairs'] = tot['pairs']
    assert size==([53,40,51][r-1] if r<=3 else 50+e)
    tot['models'] += size
assert (tot['models'],tot['small models'],tot['pairs'])==(649,144,2576964)
assert (tot['contact'],tot['main'],tot['optimal'],tot['above'])==(91,35,492,240)
print('finite checks',sorted(tot.items()))
~~~

**Research status.** This supplement remains a work in progress. The independent mathematical audit of the full English draft is complete. A separate reviewer’s final comparison of this edition with that draft is pending. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked, priority has not been assessed and public availability of the cited versions remains unconfirmed.
