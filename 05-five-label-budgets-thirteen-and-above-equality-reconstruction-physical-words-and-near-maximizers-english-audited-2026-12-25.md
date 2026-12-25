# Equality in ordered trimming for five labels with at least thirteen excess atoms

*Extension 5 · English research manuscript · Work in progress · 25 December 2026*

**Scope of verification.** The sharp value and its attainment are the subject of the independently audited manuscript [V]. The present work examines where the bounds in [V, (A1)–(A9)] are strict and reconstructs every equality case. The reconstruction was first checked under explicit hypotheses. A further mathematical check addressed why every maximizer satisfies those hypotheses. The independent written mathematical audit of the complete English manuscript, including the necessity argument and both appendices, returned **PASS**. A separate reviewer’s final comparison of this edition with the original draft is pending. This is a work in progress. It has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty, priority, public availability of the cited editions and other publication dependencies remain unverified.

## Abstract

For five finitely supported probability laws we classify the configurations that attain the sharp bound for ordered trimming under a total atom budget. Every maximizer uses a balanced allocation of four positive counts. At minimum support these counts fix every atom mass. The remaining freedom in physical order is a shuffle of two alternating words, subject to a single inequality at every cut of the shuffle. One additional atom permits exactly one subdivision, with a real interval of admissible masses determined by four subsequence optima. In the first three cases there are 496, 616 and 226 minimum-support words, respectively. All positive atoms of every maximizer lie on paths with exactly one descent, and every row contains an atom free of adjacent inversions in lifted height. At each even excess budget in the range, two perturbations approach the same value while violating different parts of this structure.

## 1. The problem and the classification

Let $X_i$ be independent, with finitely supported laws $P_i$ on the real line, $1\le i\le5$. Combine all masses of one label at a common position and omit zero weights. At a tie between different labels, count one atom for each label. Write $n$ for the resulting number of labelled atoms. We require $n\le5+b$, with $b$ an integer at least 13.

For weakly increasing cuts $-\infty=c_0\le c_1\le\cdots\le c_5=+\infty$ define
$$
 T_0=\max_c\sum_{i=1}^5 P_i([c_{i-1},c_i]\cap\mathbb R),\qquad
 R=5-T_0,\qquad E=\sum_{i=1}^4\Pr(X_i>X_{i+1}).
$$
Two equal finite cuts can keep a singleton. A tie costs zero, and there is no edge from row 5 to row 1. Throughout the extremal problem take $E>0$ and put $W=4R^2/E$.

Order all positive atoms by position, breaking ties by increasing label. The resulting sequence of labels and masses is the **physical word**. The mass retained by cuts is the weight of a subsequence with nondecreasing labels. Conversely, given any such subsequence, put $c_i$ for $1\le i\le4$ at the largest selected position with label at most $i$, using $-\infty$ if there is none. These cuts retain the entire selection, possibly more. Thus $T_0$ is the maximum weight of a nondecreasing subsequence. Independence gives $E$ as the sum of the products of the masses of inverted pairs of adjacent labels. Both statistics are preserved by replacing the expanded positions with distinct increasing ranks. Reversal of order together with $i\mapsto6-i$ also preserves them. These are the conventions of [V, §1.1], [F, §1.1] and [R, §1.1].

Set
$$
 K=\left\lfloor\frac{b-1}{2}\right\rfloor,\qquad
 g(t)=\frac{2t}{t+1},\qquad
 G=G_4(K)=\sum_{i=0}^3g\left(\left\lfloor\frac{K+i}{4}\right\rfloor\right).
$$
We have $K\ge6$. The two budgets $b=2K+1,2K+2$ give limits $2K+6,2K+7$. The increments $g(t+1)-g(t)=2/((t+1)(t+2))$ are positive and strictly decreasing. Hence equality in $\sum_i g(t_i)\le G$ for four nonnegative integers of sum at most $K$ requires total $K$ and counts differing by at most one. We call this allocation balanced.

**Value theorem used here [V, §§1–9].** The largest $W$ is $25+G$, so $C_{5,5+b}=(25+G)/4$. There is an example with $2K+6$ atoms. The earlier five-label range in [F, §§1–2] and the sufficient five-label threshold $b\ge9593$ in [S, §1] and [C, §1] give context. We do not assume their structural conclusions when deriving equality.

### 1.1. Description of all equality cases

Here is a direct way to generate the maximizers. In this description each row has mass **five**. Divide each mass by five for the original probability laws. For positive integers $j$ write $\lambda_j=2/(j+1)$. Choose a balanced tuple $(l,h,k,r)$ of sum $K$ in **edge order** $12,23,34,45$, and put
$$
 (d,u,v,f)=(g(l),g(h),g(k),g(r)),\qquad z=(G-5)/2,\qquad Q=10-z.
$$
A subscript denotes the mass of a letter and an exponent denotes repetition. Form four words
$$
\begin{aligned}
 \mathsf P&=3_{f-z}\,(4_{\lambda_k}\,3_{\lambda_k})^k\,4_{5-v-f},\\
 \mathsf B&=(5_{\lambda_r}\,4_{\lambda_r})^r\,5_{5-f},\\
 \mathsf A&=1_{5-d}\,(2_{\lambda_l}\,1_{\lambda_l})^l,\\
 \mathsf S&=2_{5-d-u}\,(3_{\lambda_h}\,2_{\lambda_h})^h\,3_{d-z}.
\end{aligned}                                                    \tag{1}
$$
The six letters outside the repeated pairs are called main letters. In particular there are two main letters of row 3. The letters in the repeated pairs are the contacts. We use sans serif for words to distinguish $\mathsf P$ from the scaled energy $P$.

**Theorem 1 (classification).** For every $b\ge13$ the following rules are necessary and sufficient for equality in the value theorem.

1. **Minimum support.** The minimum is $2K+6$. Start with $\mathsf P$, interleave $\mathsf A,\mathsf B$ preserving each internal order, and finish with $\mathsf S$. At each cut of the interleaving let $i,j$ be the numbers of letters already used from $\mathsf A,\mathsf B$. Whenever $i>0$ and $j<2r+1$, require
   $$
     (l-\lfloor i/2\rfloor)\lambda_l+\lfloor j/2\rfloor\lambda_r\ \ge\ z .
     \tag{A10}
   $$
   Every such label word has a unique vector of probability masses.
2. **One more atom.** Only $b=2K+2$ allows $2K+7$ atoms. In the word $\mathsf P\mathsf B\mathsf A\mathsf S$ mark a single letter of mass $a$ and replace it by two successive occurrences of the same label. Preserve the order within every row and on every pair of consecutive rows of this expanded word. Take any linear extension of those orders. In it give the marked occurrences, in order, masses $x,a-x$. Apply both preliminary rejection tests in §8 before using (15). The extension is admissible exactly when the resulting interval is nonempty. The intervening letters can include nonadjacent labels.
3. **Positions.** Each word can be placed at distinct increasing ranks. One may also realize ties provided the stated expansion and the separate positive atoms are preserved. Two parts of a split letter at the same position would be combined under the initial convention.

In both cases $T_0=Q/5$ and $E=(25+G)/25$. Section 6 describes the paths through the atoms of a maximizer. Section 10 shows which path properties can fail along sequences approaching the maximum. The word counts in §9 distinguish reflections and disregard spacings and choices of tie groups.

### 1.2. Proof strategy

We first recover the scale and the four widths of **any** maximizer. The numerical value of the supremum alone would leave open other equality patterns. Sections 2–4 examine the losses in [V], including the cases where a count exceeds its allocation or a record has no positive length. Section 5 then uses vanishing local remainders to recover the adjacent orders and masses directly on the original support. Sections 6–8 impose the physical order conditions and prove the converse. Appendix A gives a separate check of strictness on the finite boxes. Appendix B computes the words and their intervals and checks the two perturbations.

## 2. The physical cost bounds and their local remainders

### 2.1. Passage intervals

Until the scale has been proved, use the variables of [V, §3]
$$
 Z=2R/E,\quad T=ZT_0,\quad P=Z^2E,\quad z=2Z-T,\quad
 P=W,\qquad W=12Z+4z-P.                                      \tag{2}
$$
Indeed $4ZR-Z^2E=W$. An inversion prevents retaining the two atoms together, so $R>0$. Multiplying every mass by $Z$ gives row mass $Z$. At this stage $z$ may have either sign.

On the left use rows $1,2,3$ in physical order. On the right read backwards, treating $5,4,3$ as $1,2,3$. The two-row optimum on side $i$ is $Z+L_i=2Z-d_i$, with $0\le L_i\le\min(Z,T-Z)$ and $d_i\ge z$. In particular $L_{\rm L}+L_{\rm R}\le T$.

For an atom $y$ of row 3, let $a_y$ be the largest ordered weight in rows $1,2,3$ strictly before it in the left orientation. Write $b_y=a_y+m_y$, with $m_y$ its scaled mass. Appending $y$ gives intervals $I_y=[a_y,b_y]\subset[0,T]$ in physical order with disjoint interiors. If $a'_y$ is the corresponding optimum from the right, concatenation gives $a'_y\le T-b_y$. Use the assigned interval $[T-b_y,T-a_y]$ on that side. Its left endpoint can exceed the actual optimum. Every estimate below that uses such an endpoint needs only an upper bound on the preceding optimum. We keep the reflected assignment throughout, even if a shorter prefix would have allowed an earlier interval.

Call $y$ **early** if $b_y\le L_{\rm L}$, **late** if $a_y\ge T-L_{\rm R}$, and **middle** otherwise. Positive lengths and the inequality for the two $L_i$ make these groups disjoint. Their masses are $h_{\rm R},h_{\rm L},M$ respectively. Equivalently $h_i$ is the late mass in the orientation of side $i$. Write $m$ for the number of middle atoms and $\bar i$ for the other side. Then
$$
 h_{\rm L}+h_{\rm R}+M=Z,\qquad h_i\le L_{\bar i}.
$$
Define, with $x_+=\max(x,0)$,
$$
 \tau_i=d_i-z,\quad u_i=(h_i-\tau_i)_+,\quad
 \theta_i=(\tau_i-h_i)_+,\quad \Theta=\theta_{\rm L}+\theta_{\rm R},
 \qquad s=Z+z-d_{\rm L}-d_{\rm R}.
$$
Here $\tau_i\ge0$ and $d_i+u_i=z+h_i+\theta_i\le Z$. The count calculation uses **side order**
$$
 w=(d_{\rm L},u_{\rm L},d_{\rm R},u_{\rm R}),\qquad
 t=(t_{D,\rm L},t_{U,\rm L},t_{D,\rm R},t_{U,\rm R}).
$$
Their indices are $0,1,2,3$. Thus the tuple $t$ at equality will be $(l,h,r,k)$ in this calculation. Outer indices are $0,2$. Set $A=g(t_0)+g(t_2)$, $B=g(t_1)+g(t_3)$.

### 2.2. The two lists for the inner cost and the outer displacement

Work on one side and suppress the side index. Use a cumulative coordinate in each row. Intersecting a coordinate interval with an atom only apportions its mass in cost calculations. Each portion keeps all the comparisons of the original atom.

**Outer coordinate.** Group row 2 by the amount $p$ of row 1 preceding it. If the group starts at row 2 coordinate $V$, taking that prefix of row 1 and the rest of row 2 gives $p\le L+V$. Conversely the first row 2 atom selected in any two-row subsequence proves $L=\max(\{0\}\cup\{p-V\})$. Intersect the groups with $[0,d]$, keeping positive lengths $a$ only. Their number is $t_D$. Each such group has $p\le L+V<Z$.

Let $\mathcal N$ be the union of the nonlate passage intervals on this side. The cost of a clipped group against nonlate atoms is at least
$$
 I(p,a)=\int_{\mathcal N}\int_0^a \mathbf{1}_{\{p+t>x\}}\,dt\,dx .
$$
For a given nonlate atom the portion before it is at most $(a_y-p)_+$, by including the preceding row 1 mass whenever that portion is positive. Put $\Delta=L+V-p$. Moving the integration strip to $L+V$ increases $I$ by at most $a\Delta$, since for each $t$ the interval swept out has length $\Delta$. The cost of the group against row 1 is $a(d-V)+a\Delta$. Summing the first terms gives $(d^2+\sum a^2)/2$. The moved strips partition $[L,Z]$. We retain, in particular, the nonnegative remainders
$$
 a\Delta-I(L+V,a)+I(p,a)
$$
and the unused row 1 cost of row 2 **beyond** $d$.

For a row 3 atom with $x$ units of row 2 before it, $x>d$ implies $a_y\ge L+x$. For $L>0$ use a group attaining $p-V=L$, whose start is at most $d$, and continue in row 2 up to $x$. For $L=0$ use row 2 alone. Thus at least $[Z+L-a_y]_0^L$ units of the row 2 tail after $d$ follow the atom, where $[x]_0^c=\min(c,\max(0,x))$. Against an early atom the moved prefix integral and this tail estimate together charge exactly $Z$ per unit early mass.

**Inner coordinate.** Take the last $u$ units of row 2 and the first $u$ units of the late group. Denote their mutual inversion cost by $C_{\rm core}$. If $u=0$, put $t_U=0$. Otherwise $h=u+\tau$. There are two useful lists.

* Read late atoms backwards. Let $J_y$ be the late mass from $y$ through the end, including $y$. The successive positive increments $\ell_j$ of $(J_y-\tau)_+$ are the clipped lengths of the first $u$ late units in reverse order. At least $(J_y-\tau)_+$ units of the row 2 suffix follow $y$. For $x>d$ this follows from $Z-x\ge Z+L-a_y\ge J_y-\tau$, using $T-a_y\ge J_y$. For $x\le d$ the whole suffix follows.
* Read the positive lengths $b_j$ cut from the last $u$ units of row 2 in forward order. For an atom ending at $x>Z-u\ge d$, an ordered choice of weight $L+x$ ends at the atom. Append all subsequent late atoms. If $H_x$ is the late mass before the atom, then $T\ge L+x+h-H_x$, so $\min(H_x,u)\ge x-(Z-u)$.

Multiplying each length by the cumulative amount including it gives the two separate inequalities
$$
 C_{\rm core}\ge\frac{u^2+\sum\ell_j^2}{2},\qquad
 C_{\rm core}\ge\frac{u^2+\sum b_j^2}{2}.
$$
Use their maximum and take $t_U$ to be the smaller list size. The two bounds apply to the same products. The individual lengths in the appropriate list will matter when there is a shortage of atoms.

### 2.3. Global estimates used from the value proof

Write $\mathcal C(w,t)=w^2/g(t)$ for $t>0$ and $\mathcal C(0,0)=0$. Width and count vanish together. The preceding sums of squares give these costs by Cauchy–Schwarz. The remaining integrand for each nonlate interval is $[Z-x]_0^d+[Z+L-a_y]_0^L$. The middle intervals occur on both sides. By [V, §5, (A2)], the sum there is **at least** $Z+s$ per unit. In the central range $L_{\rm L}\le x\le T-L_{\rm R}$, the two pairs give the lower bound $(Z+L_{\rm L}-x)_++(x-\tau_{\rm R})_+$, which can be strict. For $x<L_{\rm L}$ the left pair gives $Z$ and, when $s>0$, the right pair gives at least $s$ because $b_y>L_{\rm L}$ and $s=L_{\rm L}-\tau_{\rm R}\le L_{\rm R}$. Reflection gives the other end. Hence
$$
 P\ge Z^2+sM+\sum_i\mathcal C(w_i,t_i).                        \tag{3}
$$
For $M\ge4$ we use the stronger [V, §5.1, (A3)]
$$
 W-25\le4A-9-(Z-M)(Z-4)\le4A-9 .
$$
For completeness we justify this reduction to the endpoint 4. If $s\ge0$, adding $(M-4)(4-Z-s)$ to (3) only weakens it. If $s<0$, put $p_0=Z+L_{\rm L}$, $r_0=\tau_{\rm R}$ and $\lambda=r_0-p_0=-Z-s$. The excess of the middle integrand over $Z+s$ is at least
$$
 \min\{-s,(r_0-x)_++(x-p_0)_+\}.
$$
This uses the central lower bound above inside the central range and the bound $Z$ outside. The displayed function is nondecreasing with distance from $(p_0+r_0)/2$, so the integral over the middle intervals is bounded below by its integral over the centered interval of length $M$. Moving any missing portion of that interval to its exterior cannot decrease the integral. There the cap is inactive. The untruncated maximum on that interval is $0$ for $\lambda\le-M$, $\lambda$ for $\lambda\ge M$ and $(M+\lambda)/2$ otherwise, each at most $-s=Z+\lambda$ in its applicable range. Integration gives $0$, $M\lambda$ and $(M+\lambda)^2/4$, respectively. Each is at least $(M-4)(4+\lambda)$ for $M\ge4$. In the middle case the difference is $((M+\lambda)/2-(M-4))^2$, and for $\lambda\ge M$ it is $4(\lambda-M)+16$. Thus the addition to (3) is valid for either sign of $s$. Drop the inner costs and use $4w-\mathcal C(w,t)\le4g(t)$ on the outside in (2) to obtain the stated bound.

For $0\le M\le4$, use
$$
 2z=\sum_i w_i+M-Z-\Theta,\qquad
 2s=Z+M-w_0+w_1-w_2+w_3-\Theta .
$$
Substitution in (2)–(3) gives
$$
\begin{aligned}
 W-25\le{}&-(Z-5)^2+\sum_i(2w_i-\mathcal C(w_i,t_i))\\
 &+M\left(2-\frac{Z+M-w_0+w_1-w_2+w_3}{2}\right)+(M/2-2)\Theta .
\end{aligned}                                                     \tag{4}
$$
Dropping the last term and completing squares gives [V, (A5)]
$$
 W-25\le B_0(A,B,M)
 =A+B+\frac{A-B-1}{2}M+\frac{A+B-7}{16}M^2 .                  \tag{5}
$$
Indeed the coefficients of $A,B$ in $B_0$ are $(1+M/4)^2,(1-M/4)^2$ and $B_0(A,B,4)=4A-9$. We will return to (4) with its $\Theta$ term intact.

## 3. Why the count budget is binding

The issue is whether a maximizer can satisfy $\sum t_i>K$ by using fewer physical atoms than the counts suggest. We give the local accounting because an equality argument needs the length in each additional cost and must distinguish an empty record from a genuine one.

### 3.1. Shortages and the products available to pay for them

On one side use reference counts $t_D+1,t_D+t_U+1,t_U+1$ for row 1, row 2 and the late group. The symbols $\mathrm H,\mathrm P,\mathrm Q$ here denote records from [V, §6]. A nonempty record supplies one of the lengths $a>0$ in a count list and an extra cost $a\xi$, with $\xi\ge0$.

**Outer $\mathrm H$.** If row 1 has $n_1$ atoms, $p<Z$ has only $n_1$ possible values, counting zero. Thus $n_1\ge t_D$. At equality record an outer $\mathrm H$. All possible values occur, so the first clipped group begins with $p=V=0$. Call its length $a$. The density of the increase of $I$ in moving to $L$ is at most $a-[x-L]_0^a$. Indeed the increase at $x$ is the length of $[0,a]\cap[x-L,x]$ up to endpoints. Since $|\mathcal N|=Z-h$, the unused payment in §2.2 is at least
$$
 a(h-d)+\int_{\rm middle}[x-L]_0^a\,dx .
$$
For $M=0$ this gives $\xi=(h-d)_+$ by nonnegativity.

**Substitute $\mathrm Q$.** If $M>0$ use outer records only in a pair. Let their lengths be $a_{\rm L},a_{\rm R}$. Since $T-L_{\rm L}-L_{\rm R}=d_{\rm L}+d_{\rm R}-z\ge\max(a_{\rm L},a_{\rm R})$, at every middle position
$$
 \frac{[x-L_{\rm L}]_0^{a_{\rm L}}}{a_{\rm L}}
 +\frac{[T-x-L_{\rm R}]_0^{a_{\rm R}}}{a_{\rm R}}\ge1.
$$
If neither term is saturated, the positive numerators before capping sum to at least the larger length. On adding the two unused payments divided by their own lengths we therefore get at least $Z-d_{\rm L}-d_{\rm R}$. Some side admits the rate $\xi=(Z/2-d_i)_+$. Replace the pair by one $\mathrm Q$ on a guaranteed side. Both possibilities for that side must be covered.

**Inner $\mathrm H$.** The late group has at least $t_U$ atoms. If its size equals $t_U>0$, all those atoms contribute to the $\ell$ list. The last late atom has mass $\tau+a$, where $a>0$ is the first increment in reverse order. At least $a$ units of the row 2 suffix follow it. Its excluded $\tau$ units thus contribute $a\tau$ outside the core, giving $\xi=h-u$. If the group is empty, the record is an **empty** $\mathrm H$, with $t_U=u=0$. It has no positive length or extra payment.

**Row 2 records $\mathrm P$.** Write $n_2$ for its atom count and put
$$
 p_*=(t_D+t_U+1-n_2)_+,\qquad \gamma=Z-d-u.
$$
The numbers $D',U'$ of physical row 2 atoms meeting the prefix and suffix in positive length satisfy $D'\ge t_D$, $U'\ge t_U$. At most one atom meets both. Thus $p_*\le2$. The following argument assigns $p_*$ records with rate $\xi=\gamma$ at positive-width coordinates.

* If $D'=t_D>0$, the last clipped group is represented by one prefix atom there. For its clipped length $a_D$ we have $Z-p\ge d-V=a_D$. Every unit of that atom extending into the gap $[d,Z-u]$ costs at least $a_D$ against later row 1.
* If $U'=t_U>0$, the first piece of the suffix has length $a_U$ in the $b_j$ list. At least $a_U$ late mass precedes its atom by the estimate for $H_x$. Each unit extending back into the gap costs at least $a_U$ against late mass.
* For $p_*=2$ both counts must be exact and a common atom spans the gap. Both payments are available. For $p_*=1$ with a common atom, the total excess of $D',U'$ over $t_D,t_U$ is at most one. An exact end supplies its full payment.
* For $p_*=1$ with distinct positive ends both counts are exact and the extensions into the gap cover it. If their lengths are $\gamma_D,\gamma_U$, charge $a_D\gamma_D+a_U\gamma_U\ge\min(a_D,a_U)\gamma$ at a minimizing end. With just one positive width and a shortage, every atom meets that end interval and its adjacent end atom covers the whole gap. With both widths zero, $n_2\ge1$ precludes a shortage.

In the distinct-end case the smaller length need not come from the edge that pays the larger share. Disjointness still holds. The outer gap payment uses row 2 beyond the prefix against row 1. The inner gap payment uses row 2 before the suffix against late atoms. The inner $\mathrm H$ uses the suffix against the **excluded** late mass. The core uses the suffix against the first $u$ late units. The outer $\mathrm H$ or $\mathrm Q$ uses only the unused part of the prefix displacement payment. The same physical atom may supply different portions and different edges here. These sets of charged products do not overlap. Select at most one $\mathrm P$ per side and one record per coordinate. For an inner $\mathrm P$ use the $b_j$ bound and for an inner $\mathrm H$ the $\ell_j$ bound. In each case the designated list has exactly $t_U$ entries.

### 3.2. Enough distinct coordinates

Let $e=\max(0,\sum_i t_i-K)$ and $\mu=\mathbf{1}_{\{M>0\}}$. Count the raw $\mathrm H,\mathrm P$ records before outer substitution by $\rho$. Adding the references on the two sides and the $m$ middle atoms gives
$$
 2\sum_i t_i+6-\rho+m\le n\le2K+7.
$$
There are at most eight records. Thus $e>0$ implies $\rho\ge2e-1+m$ and $1\le e\le4$ as in [V, (A4)]. We may retain just $2e-1+\mu$ records. For $\mu=1$ omit a lone retained outer $\mathrm H$, or replace two by one guaranteed $\mathrm Q$. At least $2e-1$ remain.

On either side let $D_0$ be the coordinates offering $\mathrm H$ or $\mathrm Q$ after substitution and $D_1$ those offering $\mathrm P$. The number selectable on that side is
$$
 |D_0|+\mathbf{1}_{\{D_1\setminus D_0\ne\varnothing\}}.
$$
Indeed one can take all of $D_0$ and at most one more coordinate from $D_1$. Since a side contains only two coordinates, this capacity is at least $(|D_0|+|D_1|)/2$. The two capacities therefore allow exactly $e$ distinct coordinates after discarding excess choices. A **mask** specifies the chosen records in side order, with 0 for an unused coordinate.

For $M=0$, an empty inner $\mathrm H$ implies $h_i=0$, $h_{\bar i}=Z\le L_i$, so $d_i=u_i=0$ on that side. This observation has two uses. It justifies the zero-count filter for $K=6,7$. More importantly it will exclude equality even if a mask would otherwise have only empty records.

### 3.3. The strict ranges covered by the basic quadratic

The following statements concern **equality** in the value bound. They use (5) only on $[0,4]$ and the endpoint reduction of §2.3 for every $M\ge4$. For $e=0$ one can pad the counts to sum $K$ in (5) because both multipliers are nonnegative. No padded count is used to infer a shortage or a physical equality.

**The range $K\ge60$.** Write $K=4q+\eta$ with $0\le\eta<4$. The integer $q$ is called $r$ in [V, §§7.2–9]. At total $K+e$ and outer count $i$, $A\le4-8/(i+2)$ and $B\le4-8/(K+e-i+2)$. Weighted Cauchy–Schwarz gives
$$
 \begin{aligned}
 B_0&\le8-\frac{32}{K+e+4}-\frac M2+\frac{M^2}{16},\\
 G&=8-\frac{32}{K+4}
       -\frac{2\eta(4-\eta)}{(q+1)(q+2)(K+4)}.
 \end{aligned}
$$
The last fraction is at most $1/2176<1/2000$. For $e>0$ and $e/2\le M\le4$, the decrease $M/2-M^2/16$ is at least $3e/16$, strictly larger than $32e/((K+4)(K+e+4))+1/2000$. For $e=0$, $M\ge1/8$ in this interval gives a decrease of at least $63/1024$. For $e=0$, $0<M<1/8$, if $A-B\le3/4$ the derivative in (5) is at most $-1/8+M/8<0$ and $B_0(A,B,0)\le G$. Otherwise $A+B<29/4$ and $B_0<29/4+3M/2+M^2/64<15/2\le G$. All these exclusions are strict.

**The finite range $6\le K<60$.** At a fixed total, balance each pair of counts separately for an upper bound in (5). On any closed interval $[a,4]$ check the two endpoints and also $4(A-B-1)/(7-A-B)$ when $A+B<7$ and the vertex is interior. Take the lexicographically greatest pair
$$
 \big(B_0(A,B,M)-G,\ M\big)
$$
among those tests. A pair at most $(0,0)$ excludes equality at every $M>0$, including the case of tied endpoints. The basic tests cover $e=0$ throughout and $1\le e\le4$ for $K\ge8$ on $[e/2,4]$. Appendix A checks 45,460 such maxima when totals below $K$ are included. Of these, 9,505 are the totals used after padding in [V]. All 109 zero maxima occur at total $K$ with largest maximizing argument zero.

For $K=6,7$ and $e>0$ use the **actual** tuple of sum $K+e$. The endpoint $4$ is strictly below the target for every tuple. If the maximum on $[0,4]$ is negative after subtracting $G$, the tuple is finished. Otherwise choose the smallest $\omega$ in $1/16,2/16,\ldots,4$ giving strict negativity on $[\omega,4]$. This leaves 216 of 791 tuples for $K=6$, and 269 of 1,035 for $K=7$. The largest $\omega$ are $54/16$ and $37/16$, respectively. Only the boxes of §4 remain. In particular **all** inputs with $M\ge4$ are now strictly excluded, even at $M=4$.

## 4. Strictness on the remaining boxes

Assume $e>0$ and use a mask of exactly $e$ coordinates. The following reduction records the points where strictness could be lost. We retain the symbols (A6)–(A9) of [V] as cross-references. All physical masses remain real.

### 4.1. Separation, the empty count and the cap

At a selected nonempty coordinate with original specified length $a$ and rate $\xi$, set $x=w-a$ and $j=t-1$. From the original sum of squares, keeping this length apart from the others, we have
$$
 \frac{w^2+a^2+\sum_{\rm other} a_j^2}{2}+a\xi
 \ \ge\ \mathcal C(x,j)+a(w+\xi).                              \tag{6}
$$
Indeed the left side is $((w-a)^2+\sum_{\rm other}a_j^2)/2+a(w+\xi)$, and Cauchy–Schwarz applies to the remaining lengths. For $t=1$ the remainder $x$ is zero. An unselected coordinate has $a=0$, $x=w$, $j=t$. At a selected empty $\mathrm H$ the physical values are $w=x=a=j=0$. For any $b_i\in[0,2]$,
$$
 2x-\mathcal C(x,j)\le
 \frac{b_i^2+j(2-b_i)^2}{2}-\frac{(x-b_i)^2}{2}.               \tag{7}
$$
The difference is $(x-j(2-b_i))^2/(2j)$ for $j>0$, and both sides vanish for $j=0$. Here $b_i$ is an auxiliary scalar, distinct from the budget and the inner list entries.

When $K\ge8$ we have $q=\lfloor K/4\rfloor\ge2$. Put
$$
 L_*=g(q),\quad U_*=g(q+1),\quad
 \delta=U_*-L_*=\frac{2}{(q+1)(q+2)},\quad c_*=\frac{2q}{q+2}.
$$
Then $G=4c_*+\delta K$. Use the nearest point $b_i$ of $[L_*,U_*]$ to the **original** $x$. For the physical counts,
$$
 2x-\mathcal C(x,j)\le c_*+\delta j-\frac{(x-b_i)^2}{2}.       \tag{8}
$$
For $j\le q$ the affine term in (7) at $L_*$ meets this line at $q$ and has slope $2/(q+1)^2\ge\delta$. For $j\ge q+1$ the endpoint $U_*$ gives contact at $q+1$ and slope $2/(q+2)^2\le\delta$. Projection only reduces the subtracted square. Use the formal count $t_i-1$ at every selected coordinate for summing the affine terms to $G$. A selected empty $\mathrm H$ then has formal count $-1$ and $b_i=L_*$. At that coordinate the sum needs the correction
$$
 \Delta_-=\frac{L_*^2}{2}+\delta-c_*=\frac{2}{(q+2)(q+1)^2}.
$$
No cost function is evaluated at a negative count. For $K=6,7$ use (7) with physical $j_i=\max(0,t_i-\mathbf{1}_{\{i\ {\rm selected}\}})$ throughout.

Write $y_i=w_i-b_i$. After (6)–(8) the terms besides the count contribution at a selected nonempty coordinate are
$$
 -\tfrac12(x-b_i)^2+a(2-w_i-\xi)
 =-\tfrac12 y_i^2+a(2-b_i-\xi)-\tfrac12a^2 .
$$
At this point $\xi\ge0$ is the **actual guaranteed rate**. Keep $w_i,b_i,\xi$ fixed. If $a>c=2-b_i$, replacing $a$ by $c$ on the right increases the bound by $(a-c)\xi+(a-c)^2/2>0$. This is a change of the bound only. Do not project again or change the physical list. Every genuinely positive selected length stays positive after capping. Indeed the small parameters are $1,4/3$ and the actual projected upper endpoint $g(q+1)$ is strictly less than 2 for each finite $q$. The artificial endpoint 2 used below belongs only to an enlarged test box.

### 4.2. Affine prices and five squares

From now on $a_i$ denotes the capped variable, zero at an unused coordinate or an actual empty record. Only **after** capping, lower the rates in (6) to the following expressions, with $i'$ the mate of $i$ on its side.
$$
 \xi_i\ge
 \begin{cases}
  h_{\rm side}-w_i & \text{for H},\\
  \tfrac23(Z-w_i-w_{i'}) & \text{for P},\\
  \tfrac{17}{18}(Z/2-w_i) & \text{for Q}.
 \end{cases}
$$
The H expression uses $h-u$ for a nonempty inner record and the lower bound on $(h-d)_+$ for an outer record. The gap is nonnegative, and the Q bound follows by taking the positive part before relaxation. Use
$$
 h_{\rm L}=\frac{Z-M+w_0+w_1-w_2-w_3-\theta_{\rm L}+\theta_{\rm R}}2,
 \qquad h_{\rm R}=Z-M-h_{\rm L}.
$$
The coefficient of $\theta_i$ is $(M-4+\sum_{\rm same\ H}a_j-\sum_{\rm opposite\ H}a_j)/2$. For $K\ge8$ the remaining ranges have $M\le e/2\le2$ and caps at most $2/3$. For $K=6,7$ the caps are at most one. When $M=0$ the sign follows immediately. For $\mu=1$ every outer H has been removed, and the interval test checks $M+\sum_{\rm same\ H}a_j\le4$ at the upper endpoint and full caps. Thus setting both $\theta$ variables to zero gives an upper bound.

Let $\xi_i^0$ denote these relaxed prices with both $\theta$ variables set to zero, or zero if unused. For fixed $M,a,\mathbf b$ write
$$
\begin{aligned}
 \Phi(Z,w)&=M\left(2-\frac{Z+M-w_0+w_1-w_2+w_3}{2}\right)
       +\sum_i a_i(2-b_i-\xi_i^0-a_i/2)\\
 &=\Phi(5,\mathbf b)+D(Z-5)+\sum_iY_i y_i,\\
 C&=\begin{cases}
 0 & K\ge8,\\
 \tfrac12\sum_i(b_i^2+j_i(2-b_i)^2)-G & K=6,7.
 \end{cases}
\end{aligned}
$$
Completing squares in (4) gives the bound $C+\mathcal B$ for $W-25-G$, subject to settling the empty-count corrections, where
$$
 \mathcal B=\Phi(5,\mathbf b)+D^2/4+\tfrac12\sum_iY_i^2 .        \tag{9}
$$
The omitted squares are $(Z-5-D/2)^2$ and $(y_i-Y_i)^2/2$.

For each selected empty inner H when $q\ge2$, keep its square $(L_*+Y_i)^2/2$. The middle term contributes $-M/2$ to $Y_i$, and H on the opposite side or P on the same side contributes nonnegatively. Q gives zero there. The only possible further negative term is $-a_{i'}/2$ from outer H on that side, which requires $M=0$. Thus $Y_i\ge-1$ and
$$
 (L_*+Y_i)^2/2\ge (q-1)^2/(2(q+1)^2)\ge\Delta_- .
$$
This may tie at $q=2$. Each such square is available separately. After paying for the corrections we may test $C+\mathcal B$ over the larger box that allows even these coordinates their full caps, since it includes the physical choice $a_i=0$. For $K=6,7$ an empty H uses $j_i=0$ and its symbol is removed from the cost calculation after forming $j_i$.

### 4.3. Strict interpolation and the quantifiers in the certificate

For fixed $\mathbf b$, the coefficient of $M^2$ in (9) is $1/16$. If $d_0,y$ are the $Z,w$ slopes of a price, the coefficient of $a_i^2$ is $-1/2+d_0^2/4+\|y\|^2/2$. Setting $a_i=2-b_i$ adds $1+\partial_{w_i}\xi_i^0$ to that coefficient for the new square in $b_i$. Explicitly one obtains

| Record | Coefficient of $a_i^2$ | Coefficient of $b_i^2$ after setting $a_i=2-b_i$ |
|---|---:|---:|
| H | $1/16$ | $9/16$ |
| P | $1/18$ | $7/18$ |
| Q | $1/576$ | $11/192$ |

For instance H has $Z$ slope $1/2$ and width slopes $(-1/2,1/2,-1/2,-1/2)$ in the order $i,i'$, then the two opposite indices. The corresponding slopes for P are $2/3$ and $(-2/3,-2/3,0,0)$, and for Q they are $17/36$ and $(-17/18,0,0,0)$. When $a_i=0$, the dependence of $\mathcal B$ on $b_i$ is affine after all other caps have been chosen.

For one fixed mask, interpolate first in $M$ and each selected $a_i$ between zero and $2-b_i$, using the specified endpoints for $M$. Only when $K\ge8$, so $C=0$, interpolate next in the $b_i$ after substituting these cap choices. Separate convexity bounds the actual expression by a convex combination of vertex values. Each vertex must satisfy
$$
 C+\mathcal B\le0,\qquad
 C+\mathcal B<0\quad\text{if }M>0\text{ or some }a_i>0 .
$$
This implies **strict** inequality at every point with $M>0$ or any $a_i>0$. Indeed the first interpolation preserves each such coordinate in the weighted mean. The second preserves $M$ and the chosen affine expressions $0$ or $2-b_i$ for each $a_i$. With nonnegative coordinates a positive mean requires at least one strictly tested vertex of positive weight. Degenerate intervals simply have one endpoint. This argument also covers the enlarged box containing $b_i=2$. Choosing a new mask at each vertex would invalidate the interpolation.

**For $q\ge2$.** With $\mu=0$ use $M=0$. With $\mu=1$ cover the closed interval $[0,e/2]$. For $q=2,3,4$ use the fourfold product of $[g(q),g(q+1)]$, and for all $q\ge5$ that of $[g(5),2]$. For each record set, each possible guaranteed Q side and each of these four ranges, a single mask must work on the entire box. No zero-count filter is needed here. There are 287 minimum-size cases per range and 1,168 including larger sets. In each range 117 distinct triples $(e,\mu,\text{mask})$ occur. At $q=2$ precisely six masks fail their respective tests, all for $\mu=1$. They are 0HQP and QP0H for $e=3$, and PHQH, PHQP, QHPH and QPPH for $e=4$. All other ranges have zero failures. Every case has a working mask.

For a concrete check take $q=2$, $e=3$, $\mu=1$, H on all four coordinates, P on $0,1$ and Q guaranteed on 0. QP0H at $\mathbf b=(3/2,4/3,3/2,4/3)$, $M=3/2$ and all its selected caps gives $1267/6912>0$. The same menu contains PH0H, which works throughout the box. The failed bound concerns a relaxed vertex, with no implication that a physical counterexample exists.

**For $K=6,7$.** Retain the actual tuple from §3.3. Exclude P or outer H on a zero count, and for $\mu=0$ allow an empty inner H only when its outer count is also zero. For $\mu=0$ test just $[0,0]$. For $\mu=1$ use $[0,\min(\omega,3/4)]$ and, if $\omega>3/4$, $[3/4,\omega]$. Both intervals include their common endpoint. For each case **on each closed interval** choose one mask and one fixed $\mathbf b\in\{1,4/3\}^4$. They must work at both endpoints and for all choices of the caps. The sign test concerns the full $C+\mathcal B$.

| $K$ | Minimum-size cases | Their closed pieces | All cases | All closed pieces | Cases needing a change of the pair |
|---:|---:|---:|---:|---:|---:|
| 6 | 11,947 | 14,525 | 33,899 | 39,503 | 14 |
| 7 | 17,115 | 19,928 | 47,018 | 52,487 | 0 |

Here a pair consists of the mask and the four auxiliary scalars. The all-cases column includes the minimum-size cases. Each case admits a valid pair on each required piece. For example take $K=6$, $t=(2,1,3,2)$, $e=2$, $\mu=1$, H at $0,2$, P at $2,3$ and Q guaranteed at 2. This leaves only 00QP and $\omega=21/16$.

| Interval | One valid $\mathbf b$ | $C$ | Maximum of $C+\mathcal B$ over vertices requiring strictness |
|---|---|---:|---:|
| $[0,3/4]$ | $(4/3,1,4/3,1)$ | $0$ | $-581/6912$ |
| $[3/4,21/16]$ | $(1,1,4/3,4/3)$ | $5/18$ | $-4829/110592$ |

The first piece has only the indicated choice. The second has six valid choices, all with $C>0$. There is no common choice. The vertex $M=0$, $a=0$ on the first piece is allowed to give zero. The grid in this proof chooses upper bounds on whole intervals of real masses.

### 4.4. Six consequences for an arbitrary maximizer

We can now exclude $e>0$. If $M>0$, the strict ranges of §3.3 and the strictly interpolated bound of §4.3 cover every case. If $M=0$ and an empty H occurs, the two widths on that side vanish by §3.2. Then (5) gives $W-25\le A+B<4<G$. Otherwise every selected record has a positive original length. At least one record is selected, and its capped variable remains positive by §4.1. Again the vertex bound is strict. Thus equality forces $\sum_i t_i\le K$. For such totals §3.3 rules out all $M>0$.

At $M=0$ return to the original counts in (4). For any maximizer,
$$
 G=W-25\le \sum_i g(t_i)-(Z-5)^2-2\Theta
           -\sum_{t_i>0}\frac{(w_i-g(t_i))^2}{g(t_i)}
       \le G.                                                   \tag{10}
$$
The zero-count coordinates already have zero width. The strict increments argument in §1 and the nonnegative losses in (10) now yield the six conclusions needed for reconstruction.

1. The middle mass and its atom count vanish, $M=m=0$. The exclusion covered every admissible number of middle atoms because [V, (A4)] used their full count before reducing to $\mu$.
2. The scale is $Z=5$, and $\Theta=0$ gives $\theta_{\rm L}=\theta_{\rm R}=0$.
3. All four counts are positive, balanced and sum to $K$. In edge order they are $(l,h,k,r)$ and the widths are exactly $(d,u,v,f)$ of (1).
4. We have $2z=G-5$, $T=Q=10-z$, and $P=W=25+G$. Equation (3) is tight since its right side is $25+\sum_i g(t_i)=25+G$.
5. The two outer-pair optima are $10-d,10-f$. Every early interval ends at most at $5-d$ and every reflected early interval ends at most at $5-f$. The latter means the original late intervals start at least at $Q-(5-f)$. The actual right prefix optimum is covered by its assigned endpoint.
6. The early and late masses in the original orientation are, respectively,
   $$
      h_{\rm R}=f+v-z,\qquad h_{\rm L}=d+u-z .                  \tag{11}
   $$
   This follows from $d_i+u_i=z+h_i+\theta_i$.

In particular the allocation has been recovered before invoking any lifted-path property. Tightness in (3) at $M=0$ leaves no slack in either side's basic estimates. Their disjoint products and nonnegative remainders will now reconstruct the support without any assumption that the maximizer has the fewest possible atoms.

## 5. Recovering the atoms from zero remainders

Use the left names $d,u,l,h$ for one oriented side in this section. On the other side replace them by $f,v,r,k$. Here $h$ is a contact count, and the late **mass** is $d+u-z$. All masses are in the scale $Z=5$.

### 5.1. The outer projection, including the boundary of a group

Now $L=5-d$ and $\mathcal N\subset[0,L]$, since the nonlate group is exactly the early group on this side. In the displacement argument of §2.2, if $\Delta>0$, for every $t\in(0,a)$ the new endpoint $L+V+t$ is strictly greater than $L$. The swept interval of length $\Delta$ therefore has a positive portion outside $\mathcal N$. Its contribution to the increase of $I$ is strictly less than $\Delta$ for every such $t$. Integration gives a strictly positive unused remainder. Consequently **every positive clipped group satisfies $p=L+V$**.

Equality in the sum-of-squares bound makes all $l$ positive lengths $d/l=\lambda_l$. The preceding row 1 masses are therefore $5-d,5-d+\lambda_l,\ldots,5-\lambda_l$. The unused row 1 cost of the tail beyond $d$ must vanish. Every positive unit of that tail has $p=5$. In particular no group with fixed $p$ can cross the boundary $d$, even when the cut falls **between** two different atoms of the same group. Its clipped part would have $p<5$, and its overhang would cost a positive product. Checking only cuts through a single physical atom would miss this case. For example the two-row word $1221$ with unit letters has $Z=2$, $L=d=1$ and one group of two 2's with $p=1$. The clipped bound is 1 while the actual cost is 2.

After grouping identical comparisons in this two-row projection the order and totals are
$$
 1_{5-d}\,(2_{\lambda_l}\,1_{\lambda_l})^l\,2_{5-d}.           \tag{12}
$$
Since all displacements vanish, the contribution charged against early atoms is the full row mass 5 times their mass. No further row 2 cost against early atoms can be supplied by a displacement. Each early atom must precede **every** row 2 atom. This statement is in the expanded order, so it includes the strict-comparison convention at ties.

### 5.2. The inner projection from both lists

Keep the two portions used for $C_{\rm core}$ in §2.2. List their mass portions in physical order. At each included row 2 piece the cumulative mass of earlier included 3's is at least the cumulative included 2 mass through that piece. This is exactly the clipped $H_x$ inequality. Equivalently at each included 3 piece there is enough following 2 mass to cover the remaining included 3 mass, by the $J_y$ inequality. The first letter must be 3, and the last must be 2. Combining consecutive equal labels in the restricted order gives
$$
 3_{\alpha_1}\,2_{\beta_1}\cdots3_{\alpha_j}\,2_{\beta_j},
 \quad A_i=\sum_{a\le i}\alpha_a,\quad B_i=\sum_{a\le i}\beta_a,
 \quad A_i\ge B_i,\qquad A_j=B_j=u .
$$
There are at most as many runs of either label as positive physical pieces in its list. Thus $j\le t_U=h$, regardless of which of the two lists was shorter. Direct counting yields
$$
 C_{\rm core}=\sum_i\beta_i A_i
   \ge\sum_i\beta_i B_i
   =\tfrac12(u^2+\sum_i\beta_i^2)
   \ge u^2/g(j)\ge u^2/g(h).
$$
The core cost has to equal the last term. Strict increase of $g$ gives $j=h$. All $\beta_i$ equal $u/h=\lambda_h$, and positivity forces $A_i=B_i$ at every run, hence also $\alpha_i=\lambda_h$. In particular a longer physical list can only have subdivided a run. This argument resolves equality even when just one of the two physical lists attains the smaller count.

No inversion between a late 3 and a 2 outside the restricted product set can have positive weight. Thus every 2 before the suffix precedes every late 3, and every late 3 beyond its first $u$ units follows every 2. The boundary $5-u$ cannot cut a row 2 atom. Its positive piece in the first 2 run follows a positive 3 run, so a discarded piece of the same atom would give an omitted inversion. The boundary at late mass $u$ cannot cut a 3 atom either, because the last 3 run precedes a positive 2 run. The same argument excludes crossing either boundary by a group of distinct atoms having identical comparisons on that edge.

The row 2 mass between the outer prefix and the inner suffix is therefore $5-d-u$ in one comparison class. The final late 3 mass is $d-z$ in one comparison class. Ignoring other labels, the complete $2,3$ projection after grouping is
$$
 3_{f+v-z}\,2_{5-u}\,(3_{\lambda_h}\,2_{\lambda_h})^h\,3_{d-z}.
                                                                    \tag{13}
$$
For (13) we have used the original left orientation. Reflection produces the $3,4$ and $4,5$ projections. In particular **all early 3's precede all 2's, and all late 3's follow all 4's**.

### 5.3. Support count and recovery of the chains

A comparison class within a row consists of consecutive occurrences of that row with identical comparisons to **both** neighboring rows, using the sole neighbor at an outer row. Between members there is no intervening neighboring label. The two projections must be refined together. In particular the tail $2_{5-d}$ in (12) and the prefix $2_{5-u}$ in (13) overlap in the main class of weight $5-d-u$. The outer contact pieces and the inner ones are disjoint.

All required classes have positive mass. Indeed $d,u,v,f<2$, so the main classes of rows 2 and 4 have mass greater than one. With $K=4q+\eta$ as above,
$$
 \min(d,u,v,f)-z
 =\frac12+\frac{2q+4-\eta}{(q+1)(q+2)}>\frac12 .
$$
The late 3 main class has mass $d-z$ and, by reflection, the early one has mass $f-z$. Their sum is $5-u-v$. They are distinguished by their comparisons to rows 2 and 4. Between the two groups there are positive main classes in those rows.

The numbers of required classes in rows 1 through 5 are
$$
 l+1,\quad l+h+1,\quad h+k+2,\quad k+r+1,\quad r+1.
$$
They sum to $2K+6$. Adjacent classes of one row are separated in comparison by a positive neighboring atom, as is seen in (12)–(13) and their reflections. Each class needs at least one physical atom. There is no freedom to combine two distinct classes into one atom. At minimum support every class is a single atom. With one extra atom exactly one class has two members, with positive masses adding to its prescribed weight.

At the class level the recovered orders give two chains $\mathsf P\mathsf B$ and $\mathsf A\mathsf S$ of (1). The $3,4$ contacts end at the main 4 before the first 5, and the $1,2$ contacts end before the main 2 and its $2,3$ contacts. Across the chains every pair of equal or neighboring labels has the member of $\mathsf P\mathsf B$ first. These conditions recover exactly the row and edge orders of $\mathsf P\mathsf B\mathsf A\mathsf S$. To see sufficiency for the projections, restrict such an interleaving to each pair of neighboring rows. All within-chain and cross-chain comparisons in that pair are fixed. Conversely each chain's successive letters have equal or neighboring labels, so the projections force its internal order, including the two pieces when split. Reading the four projections recovers the run counts $l,h,k,r$ uniquely. At minimum support this fixes the masses. At the larger support the unique pair with identical neighboring comparisons identifies the split and its total mass from the label word alone.

## 6. Paths, principal atoms and the terminal comparison

Use the definitions of [S, §§1 and 3.1]. Give the expanded word distinct ranks in $(0,1)$. A path selects one positive atom per row in label order. Count a descent when the next rank is smaller. Denote the minimum for the full path by $J$, and the minimum up to rank $x$ of row $i$ by $F_i(x)$. An atom is good if it belongs to a minimizing path. Put $H_i(x)=F_i(x)+x$ and adjoin virtual endpoint atoms of heights $0,J+1$. An atom is principal if it has no incident inversion in height against a neighboring row, including a virtual neighbor.

We can now read these properties from the projections. Every 2 follows the main 1. Every late 3 follows the main 2. An early 3 precedes all 2's and hence requires one descent. Every 4 follows the early main 3 but precedes all late 3's. It has a path with one descent and cannot have a path with none. Every 5 follows the main 4 and inherits minimum one. We obtain

| Row or group | Minimum prefix descents |
|---|---:|
| 1 and 2 | 0 |
| Early 3 | 1 |
| Late 3 | 0 |
| 4 and 5 | 1 |

In particular $J=1$ and every real height is strictly below 2. The main 1 lies below every 2 in height, and the main 2 lies above every 1 and below every 3. Both main 3's lie above every 2 and below every 4. For the early main 3 the comparison with row 4 uses physical order on level one. For the late main 3 the comparison with row 2 uses physical order on level zero. The main 4 lies above every 3 and below every 5, and the main 5 lies above every 4 and below the terminal height 2. This gives a principal atom in each row. All pieces of a split main class retain these comparisons.

For any given atom choose main atoms in the other rows. The heights of the resulting path increase strictly from the initial through the terminal atom. Every early 3 precedes every 2, and every late 3 follows every 4. Hence the transition from level zero to level one is a physical descent. All other real edges of the path increase in rank. There is exactly one descent. Hence **every positive atom is good**. The terminal residual at a 5 is $F_5(x)-J=0$. In general, on an edge from $x$ to $y$ the residual is $\mathbf{1}_{\{x>y\}}+F_i(x)-F_{i+1}(y)$, taking virtual ranks $0,1$ and prefix costs $0,J$. Checking the terminal edge is necessary for the second example in §10.

## 7. Which physical interleavings attain the value?

### 7.1. An attaining order and the effect of other orders

First consider the order $\mathsf P\mathsf B\mathsf A\mathsf S$ with no extra atom. To verify its mass and cost directly, begin in the opposite block order $\mathsf A\mathsf S\mathsf P\mathsf B$. This is the expanded construction of [S, §2.1] and [V, §2] with the central main atom subdivided. In the block $(i+1,i)^j$ of common letter weight $\lambda_j$, a nondecreasing subsequence loses at least one letter from each pair. Keeping a single label throughout that block attains the bound, and successive blocks and main letters are compatible. The loss is $j\lambda_j=g(j)$ and the cost is $j(j+1)\lambda_j^2/2=g(j)$. Thus the total expanded loss and cost are both $G$. Before the central main class the best retention is $10-d$, and after it the best is $10-f$. The parts $d-z,f-z$ make the two chain optima equal to $Q$.

If $\alpha_i$ is the row $i$ mass in $\mathsf A\mathsf S$, placing the other chain first changes the cost by
$$
 \sum_{i=1}^4\{\alpha_i(5-\alpha_{i+1})-(5-\alpha_i)\alpha_{i+1}\}
   =5(\alpha_1-\alpha_5)=25 .
$$
Any ordered subsequence meeting both chains in this new order uses only 3's, of total weight $5<Q$. The optimum is $Q$ and the energy is $25+G$ in the scale of (1). In the probability scale,
$$
 T_0=Q/5,\qquad R=(25+G)/10,\qquad E=(25+G)/25 .
$$
These give $W=25+G$. Each linear extension of the reconstructed comparisons has the same energy, since only adjacent-label products enter it. Splitting a letter without changing its neighboring comparisons preserves that energy by additivity. Each chain still has an ordered choice of weight $Q$ in its own projection, including after subdivision. Thus a proposed order attains the value exactly when **no** physical nondecreasing subsequence has weight greater than $Q$.

### 7.2. Minimum support forces the two outside blocks

Suppose each class is a single atom. If the main 1 comes before the main 4, retain that 1 and then take an optimal subsequence of labels 4 and 5 in the suffix beginning at the main 4. This suffix contributes $10-v-f$. The weight is
$$
 (5-d)+(10-v-f)=Q+u-z>Q.
$$
Reflection gives the same exclusion when the main 5 comes after the main 2. Thus the whole of $\mathsf P$ comes before $\mathsf A$, and the whole of $\mathsf B$ precedes $\mathsf S$. Together with the two chain orders, this leaves exactly $\mathsf P$, a shuffle of $\mathsf A,\mathsf B$, and $\mathsf S$. Every shuffle of these two words preserves all required comparisons, since their alphabets are separated by at least two.

### 7.3. The test at every cut

A nondecreasing subsequence using a letter of $\mathsf A$ and one of $\mathsf B$ takes its chosen $\mathsf A$ letters before its chosen $\mathsf B$ letters. It cannot use $\mathsf P$ or $\mathsf S$, whose labels are respectively too large and too small. If it uses both $\mathsf P$ and $\mathsf S$, only 3's are possible. Every remaining case is contained in one of the two chains. This accounts for subsequences skipping any number of rows.

For $i>0$ the best weight in the first $i$ letters of $\mathsf A$ is $5-d+\lfloor i/2\rfloor\lambda_l$. Indeed the main 1 can always be taken, and each full descending pair contributes at most one letter. A remaining initial 2 of a partial pair can be taken together with all the 2's in the full pairs. Reflection gives the optimum $5-\lfloor j/2\rfloor\lambda_r$ in the suffix of $\mathsf B$ after $j<2r+1$ letters. At a cut with these two counts the two optima can be concatenated. Their sum is
$$
 10-(l-\lfloor i/2\rfloor)\lambda_l-\lfloor j/2\rfloor\lambda_r.
$$
Every mixed choice is covered by such a cut, and each sum is attained. This proves the necessity and sufficiency of (A10), including equality at a cut. When $z\le0$ all cuts pass.

To count the shuffles, keep the origin of the rectangle $[0,2l+1]\times[0,2r+1]$ with count one. At every other allowed integer vertex add the two incoming counts, using zero outside the rectangle or at a failed vertex. The upper right count is the number for this tuple. Reflection-fixed words require $(l,h,k,r)=(r,k,h,l)$ by uniqueness of the counts. With $m_0=2l+1=2r+1$ the first $m_0$ choices determine the second half by reflection and exchange of the two alphabets. The cut test is invariant under $(i,j)\mapsto(m_0-j,m_0-i)$, since $\lfloor(m_0-j)/2\rfloor=l-\lfloor j/2\rfloor$. The sum of the path counts on $i+j=m_0$ thus gives the number fixed.

## 8. The spare atom and the exact real interval

Suppose $b=2K+2$ and the support has $2K+7$ atoms. Section 5.3 gives exactly one class of size two. Call the earlier and later occurrences in it the first and second marks. Their positions are consecutive in their row. In the physical word they can have letters of nonadjacent labels between them. Write $a$ for the class mass in the scale of (1). Keep the two positions and give the marks weights $x,a-x$, $0<x<a$.

Let $A_{\epsilon\eta}$ be the largest weight of a nondecreasing subsequence taking the first mark exactly when $\epsilon=1$ and the second exactly when $\eta=1$, **omitting both marked weights** from the sum. Each of the four classes is nonempty, allowing the empty subsequence. Every choice belongs to one of them, so the exact optimum is
$$
 T(x)=\max\{A_{00},\,A_{10}+x,\,A_{01}+a-x,\,A_{11}+a\}.        \tag{14}
$$
This uses arbitrary subsequences. The cuts realizing an optimum may retain additional atoms, so a requirement to exclude a specified mark *by cuts* need not give the same conditional maximum.

The energy stays fixed and $T(x)\ge Q$ by §7.1. Consequently the full admissible set is empty if $A_{00}>Q$ or $A_{11}+a>Q$. Otherwise it is exactly
$$
 \boxed{\displaystyle (0,a)\cap[\,A_{01}+a-Q,\ Q-A_{10}\,].}     \tag{15}
$$
An endpoint strictly inside $(0,a)$ is included. Zero and $a$ are always excluded. Formula (15) covers all real masses, including irrational ones when the interval has positive length. Divide all masses and bounds by five for row probabilities.

### 8.1. Why the restriction can be only one-sided

Between the marks all intervening labels, if any, lie strictly on the same side of the marked label. For a split 1 or 2 they are larger, and for a split 4 or 5 they are smaller. For an early 3 they can only be 1's, since every 5 follows the main 4. For a late 3 they can only be 5's, since every 1 precedes the main 2. Row order and the neighboring comparisons exclude other 3's, 2's and 4's in these last two cases.

If the intervening letters are larger, a subsequence taking just the second mark can insert the first. No intervening letter could have been used. Thus $A_{11}\ge A_{01}$ and the lower bound in (15) is redundant. If the intervening letters are smaller, then $A_{11}\ge A_{10}$ and the upper bound is redundant. With no intervening letter both statements hold. Every nonempty interval therefore admits all positive divisions, an upper restriction, or a lower restriction. Collapsing onto the second mark in the first case and onto the first in the second preserves optimality by taking the corresponding endpoint limit in (14) and deleting the zero letter. This gives an alternative enumeration from minimum-support words.

Reflection changes the first fraction $x/a$ to $1-x/a$. A word of length $2K+7$ in the classification cannot be fixed by reflection. Its unique doubled comparison class would have to be row 3, with the two marks exchanged by reflection. The odd word length forces a central 3 strictly between them, contradicting their consecutiveness in that row. This completes the classification and its converse. $\square$

### 8.2. A strict physical-order test

Use probability masses with common denominator 30 in the following example. The first row of each display is a label word, the second its mass numerators. The minimum-support example in [V, §2] is

```text
343434545451212323
9 4 4 4 4 14 4 4 4 4 22 24 6 6 18 6 6 7
```

It has $30T_0=61$, $900(E_1,E_2,E_3,E_4)=(36,546,438,48)$ and $R^2/E=89/12$. Move part of the main 1 to an earlier position, keeping the comparisons with all 2's. In numerator units write that part as $y$.

```text
3434314545451212323
9 4 4 4 4 y 14 4 4 4 4 22 (24-y) 6 6 18 6 6 7
```

For $0<y<24$ the four adjacent energies are unchanged. In the same numerator units the four conditional weights in the order $00,10,01,11$ are $61,44,37,37$. Thus
$$
 30T_0=\max(61,44+y),\qquad \text{equality holds exactly for }0<y\le17 .
$$
Here a closed-cut selection retaining the second 1 must also retain the first 1. This explains why the $01$ conditional value is computed from subsequences. All $2^{19}$ subsets give the displayed four values after testing monotonicity. Direct evaluation of the $\binom{23}{4}=8{,}855$ weakly increasing tuples of gaps gives $30T_0=61$ at $y=17$ and $62$ at $y=18$. At 18 the quotient drops to $1936/267$.

Moving the entire main 1 of the original word to the very beginning also preserves the adjacent orders and energy. Direct evaluation of all $\binom{22}{4}=7{,}315$ cut tuples then gives $30T_0=85$ and $R^2/E=4225/1068$. Thus the physical test cannot be dropped even at minimum support.

## 9. Exact counts and mass domains

### 9.1. Counting conventions and results

The following are counts of expanded **label words**. An extra-atom word with a continuum of masses is counted once. The column “All orders” includes every linear extension of the row and neighboring-row orders before the physical retention test. For the extra atom this includes each choice of the class to be split. Identification of the unique doubled class and of the balanced tuple in §5.3 prevents multiplicity. The two counts of attaining words at an even budget refer to disjoint support sizes.

| $K$ | Minimum support | All orders | Attaining words | Fixed by reflection |
|---:|---:|---:|---:|---:|
| 6 | 18 | 14,444 | 496 | 40 |
| 7 | 20 | 22,120 | 616 | 0 |
| 8 | 22 | 11,844 | 226 | 26 |

| $K$ | $b$ | Extra support size | All orders | All positive divisions | Restricted | Total attaining | Fixed |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 14 | 19 | 450,840 | 12,518 | 4,346 | 16,864 | 0 |
| 7 | 16 | 21 | 766,692 | 17,220 | 6,136 | 23,356 | 0 |
| 8 | 18 | 23 | 449,472 | 6,822 | 2,670 | 9,492 | 0 |

### 9.2. Every type of interval in the three cases

Let $\theta=x/a$ be the fraction of the class mass at the earlier position. The following table lists **all upper restrictions** $0<\theta\le c$. For each entry there are equally many distinct words with $1-c\le\theta<1$, by reflection. The unrestricted words have $0<\theta<1$. These three possibilities exhaust the nonempty intervals by §8.1.

| $c$ for $K=6$ | Words | $c$ for $K=7$ | Words | $c$ for $K=8$ | Words |
|---:|---:|---:|---:|---:|---:|
| $1/18$ | 5 | $1/4$ | 107 | $3/14$ | 50 |
| $1/16$ | 24 | $3/11$ | 112 | $7/22$ | 452 |
| $1/14$ | 7 | $2/7$ | 77 | $1/2$ | 557 |
| $5/18$ | 30 | $1/3$ | 112 | $15/22$ | 226 |
| $7/24$ | 40 | $4/11$ | 1,008 | $3/4$ | 50 |
| $5/16$ | 107 | $3/7$ | 21 | — | — |
| $7/22$ | 224 | $5/11$ | 112 | — | — |
| $3/8$ | 224 | $1/2$ | 273 | — | — |
| $9/22$ | 504 | $6/11$ | 504 | — | — |
| $7/16$ | 31 | $4/7$ | 126 | — | — |
| $11/24$ | 40 | $7/11$ | 308 | — | — |
| $1/2$ | 168 | $2/3$ | 56 | — | — |
| $13/24$ | 112 | $8/11$ | 252 | — | — |
| $9/16$ | 161 | — | — | — | — |
| $13/22$ | 56 | — | — | — | — |
| $5/8$ | 76 | — | — | — | — |
| $15/22$ | 308 | — | — | — | — |
| $17/24$ | 56 | — | — | — | — |

The upper-restricted columns sum to 2,173, 3,068 and 1,335. Including the unrestricted type and the reflected restrictions gives 37, 27 and 11 different normalized intervals. Appendix B gives the exact **probability mass** interval for each individual word. Its function `regions(K)` returns three objects. The first maps minimum-support strings to the probability masses in order. In the second, the entry for a string is $(p,q,a_0,L_0,U_0)$, where the positions are zero-based and $a_0=a/5$. The first mark may carry any probability mass in $(0,a_0)\cap[L_0,U_0]$, the second the remainder. For the split in §8.2 the entry is $(5,12,24/30,0,17/30)$. The last object gives the six counts checked by the program.

### 9.3. How the enumeration was checked

In Appendix B let $X=\mathsf P\mathsf B$ and $Y=\mathsf A\mathsf S$, with the marked letter doubled within its own chain when required. To append a letter of $Y$, all earlier required letters in $X$ must already have appeared. It is enough to remember the last index of a letter of $X$ differing by at most one in label from that letter of $Y$. There is no reverse requirement. Each path in the two prefix lengths gives exactly one extension. The unrestricted count uses all paths. To list feasible words the program discards a prefix if a subsequence of unmarked letters already exceeds $Q$. A zero-weight mark cannot increase the optimum over the unmarked word, since it can be deleted. For each surviving complete extension the four selection states compute (14) without sampling $x$.

The ordinary subsequence update for a letter $i$ of mass $m$ replaces the best weight ending at $i$ by $m$ plus the largest current weight ending at a label at most $i$. For a mark, either skip it or move to the state recording its inclusion, adding zero. Each mark occurs once, so that state is newly reached. Impossible states are distinguished from zero. This proves the recurrence for all four conditional optima. The code checks the midpoint and every allowed internal endpoint by direct retention and energy calculations in doubled integer units.

As a separate check, a recurrence on the five row-prefix lengths imposed the preceding-neighbor counts of each letter in the reference word. It propagated subsequence maxima for all four states and counted completions. It agreed with both tables of §9.1 and with the counts of upper and lower restrictions. A second minimum-support comparison propagated the five best retained weights along the two-chain extensions and compared the results with (A10) for the 131 balanced allocations with $6\le K\le40$. The sums were 1,688,416,598,646,156 extensions and 3,289,607,591,088 attaining orders. These are dynamic-programming counts. The separate checks are supplementary, and the large counts were obtained without materializing that many strings.

A further check recomputed both two-row optima, the forward and reflected passage bounds, the six consequences of §4.4, the comparison groups and suffix pieces, the two directions of path descent minimization, principal atoms and the terminal bound. It used integer products of inverted pairs and the actual physical words.

| $K$ | Minimum-support tests | Extra-atom tests at midpoints and included interior bounds | Total |
|---:|---:|---:|---:|
| 6 | 496 | 21,210 | 21,706 |
| 7 | 616 | 29,492 | 30,108 |
| 8 | 226 | 12,162 | 12,388 |

All 64,202 evaluations agreed. These checks test specific masses. The real-interval assertion follows from (14)–(15).

## 10. Near-maximizers at every even excess budget in the range

Fix $K\ge6$ and $b=2K+2$. In this section keep the **fixed** row mass five of (1) even for the perturbed laws. We do not rescale them by their new $2R/E$. Let $E_*=(25+G)/25$ and $R_*=(25+G)/10$ in probability units. Both examples have $2K+7$ positive atoms at distinct physical ranks. They preserve $R_*$ exactly.

### 10.1. A path with zero descents

Choose $l$ maximal among the four balanced counts. For $K=4q+\eta$ and $\delta=g(q+1)-g(q)$ we have
$$
 d-\lambda_l-z=
 \begin{cases}
  1/2 & \eta=0,\\
  1/2+(4-\eta)\delta/2 & 1\le\eta\le3 .
 \end{cases}
$$
Use the shuffle consisting of the first two letters of $\mathsf A$, then all of $\mathsf B$, then the rest of $\mathsf A$. In (A10) the smallest tested left side is $d-\lambda_l$, so this is an attaining word. Just before $\mathsf B$ insert a 3 of mass $\tau$, taken from the final main 3 of $\mathsf S$, where $0<\tau\le1/2$. That main letter stays positive by §5.3. All row totals are preserved.

The unaltered chain $\mathsf P\mathsf B$ gives $Q$. A subsequence omitting the new atom cannot gain weight. For a subsequence through it the best admissible prefix has weight $5-d+\lambda_l$. Indeed the only competitor before the first two letters of $\mathsf A$ is all the early 3 mass $f+v-z$, and the two choices cannot be joined. Each of the two row 3 group masses is at most $5/2+\delta<3$, by balance. Taking the initial $1,2$ of $\mathsf A$ gives weight greater than 3. After the new 3 the available ordered suffix uses either $\mathsf B$ with optimum 5, or only the remaining late 3's with weight below 3. Thus the best weight through the new atom is
$$
 10-d+\lambda_l+\tau\le Q.
$$
The main 1, the first contact 2, the inserted 3, a 4 in $\mathsf B$ and its final 5 form a path with no descent. Therefore $J=0$.

At its new position the transferred 3 mass has $5-\lambda_l$ units of 2 after it, an increase of that amount per unit transferred. The mass of 4 before it drops by $f$. Its original position was after all 2's and all 4's. Hence
$$
 T_0=Q/5,\qquad E=E_*+\tau(5-\lambda_l-f)/25 .                 \tag{16}
$$
The increase is strictly positive.

### 10.2. One descent with a bad terminal atom

Start instead with $\mathsf P\mathsf B\mathsf A\mathsf S$. Move mass $0<\tau\le1/2$ from the main 5 to a new 5 at the very beginning. The donor has mass $5-f>3$. The chain $\mathsf A\mathsf S$ still attains $Q$. An ordered subsequence using the new first letter can contain only 5's, of total mass five. Every other choice has at most its old weight. All of row 4 now follows the transferred mass, whereas it preceded the donor. Thus
$$
 T_0=Q/5,\qquad E=E_*+\tau/5 .                                 \tag{17}
$$
The first four rows keep their old prefix minima. The old 5's have prefix cost one and the new first 5 has prefix cost two, since it precedes every 4. Accordingly $J=1$ but the new atom is bad, its height is $2+x>2$ at its rank $x$, and its terminal residual is one.

By (16) and (17), in both examples $R^2/E=R_*^2/(E_*+c\tau)$ with $c>0$. This tends strictly from below to $(25+G)/4$ as $\tau\downarrow0$. In particular no positive tolerance at any such fixed budget can impose the one-descent conclusion on all near-maximizers. Even after imposing $J=1$, a positive tolerance cannot guarantee goodness of every atom or the strict terminal height bound. The examples concern exact support properties, and make no claim about a metric stability estimate or the odd budgets.

Appendix B checks both families at $\tau=1/2,1/7,1/101$ for every $K=6,\ldots,263$ and for $511,1024,4795,4796$. This yields 1,572 distributions checked for mass, budget, retention, energy and the relevant prefix minima.

## 11. Verification and limits of the calculation

The proof of the value and attainment is credited to [V]. Its published status is unconfirmed. The use made here of [V, (A1)–(A9)] requires more than the final non-strict estimate. Sections 2–4 identify the strictly excluded parameters and the circumstances in which every original local remainder vanishes. Sections 5–8 use those consequences on the given positive support. No minimization over supports is used to pass from one maximizer to another.

The rational certificate printed in [V, Appendix A] was extracted and run again with assertions enabled. Its 3,541 bytes, including 94 LF characters, have SHA-256 `09fac5b5ff15f9e774f261cba8328d9f5a543c26a9047428331a61961a9865de`. Its basic, large-range and small-budget counts agreed with the corresponding minimum checks above. The older exhaustive integer search for small budgets is unnecessary for the equality argument and was not rerun here.

**Appendix A of this manuscript** uses a different evaluation of (9). It enumerates sets of at least the required size, including all minimal sets, and forms masks by taking subsets of available records. At a vertex, write $H_i,P_i,Q_i$ locally for the separated length of each type, zero for every other type. Put $H_\Sigma=\sum H_i$, and likewise for P and Q. The slopes in §4.2 are
$$
\begin{aligned}
 D&=-\tfrac12(M+H_\Sigma)-\tfrac23 P_\Sigma-\tfrac{17}{36}Q_\Sigma,\\
 Y_i&=\tfrac12((-1)^iM+H_\Sigma)-H_{i'}
       +\tfrac23(P_i+P_{i'})+\tfrac{17}{18}Q_i.
\end{aligned}
$$
At a chosen endpoint $a_i=0$ or $2-b_i$, so $a_i(2-b_i-a_i/2)=a_i^2/2$. This gives
$$
 \Phi(5,\mathbf b)=M(2-M/2+H_\Sigma/2)+\tfrac12\sum_i a_i^2
                    +5D+\sum_i b_iY_i .
$$
The function `extrema` keeps separate maxima for the origin in $(M,a)$ and for all vertices requiring strictness. A missing category is represented by `None`. The indicator of strictness uses the actual endpoint lengths, including a possible zero cap. The tests for broad and short ranges have the quantifiers in §4.3.

**Appendix B** uses integer units $U=2\operatorname{lcm}(l+1,h+1,k+1,r+1)$ per unit of scaled mass. Its row total is $5U$, its retention target $UQ$ and its energy target $U^2(25+G)$. It uses two negative markers solely to distinguish the positions in (14). The physical evaluations always give them positive masses. The direct numerical checks in §8.2 and the separate recurrences and structural evaluations in §9.3 supplement the printed programs.

Both appendices below are standalone Python programs using the standard library. Run each in a fresh namespace with assertions enabled. The checks here used Python 3.13.15 and exact integer or rational comparisons. The digests cover each UTF-8 program from its first import through the LF following its last line, excluding the fences.

| Program | Bytes | LF | SHA-256 |
|---|---:|---:|---|
| A | 7,307 | 203 | `91bbca172e89ac6621b9acc881dd0317900d443ea1fc5da621f685d7dcf1e881` |
| B | 6,844 | 198 | `028ecc200a8c544d6c8f5097cf36705d8a6fead5f2e0d41905a734c2c6362b2a` |

## References and edition information

The filenames and SHA-256 digests identify the editions of 25 December 2026 used here. We cite the audited English editions of [V], [F] and [R]. For [S] and [C] we cite the same English publication candidates as [V]. We confirmed that the mathematical passages cited from each candidate are byte-for-byte identical to those in its audited edition. Public availability remains unconfirmed.

**[V]** *Sharp ordered trimming for five labels with at least thirteen excess atoms*. The value theorem, the construction and the inequalities (A1)–(A9), §§1–9 and Appendix A.

`05-five-label-finite-atomic-budgets-thirteen-and-above-sharp-values-english-audited-2026-12-25.md`

SHA-256 `e94eb4e7a0f009b1672af95706c518a98b3c6067908674699d8947e12dc57d3d`

**[F]** *Sharp ordered trimming for five labels with eight through twelve excess atoms*. Five-label budgets 8–12, conventions and construction, §§1–2.

`05-five-label-finite-atomic-budgets-eight-through-twelve-english-audited-2026-12-25.md`

SHA-256 `4a3033c062fedcfc21d71574a00f6beaa44ef300b935d05ffae0a5fee65ceac6`

**[S]** *A structural reduction for ordered trimming with a finite atom budget in small dimensions*. Path definitions, the sufficient five-label threshold, the folded construction and the terminal edge, §1, §2.1 and §3.1. Manuscript dated 24 December 2026. English publication candidate of 25 December 2026.

`05-small-dimension-atomic-budget-structural-reduction-english-public-2026-12-25.md`

SHA-256 `537ab941849f7b7a14e8d0d013e5976ecc107d46ff8def55228ff9164dede992`

**[C]** *Central optimization and exact ordered trimming under a total atom budget*. The sufficient five-label range of the earlier sharp formula, §1. English publication candidate of 25 December 2026.

`05-central-optimization-closed-form-large-atomic-budgets-english-public-2026-12-25.md`

SHA-256 `bb4fe772774145436b30c398798d766055698181710465a15b75264566214a6b`

**[R]** *Sharp ordered trimming for six labels with 6 to 191 extra atoms*. Physical order, closed cuts and the tie convention, §1.1.

`05-six-label-finite-atomic-budgets-six-through-one-hundred-ninety-one-english-audited-2026-12-25.md`

SHA-256 `033e84876c0baee40e04332891d6054a7b01b53a33aa4d4a705f9b2521332882`

## Appendix A. Rational checks for strictness

```python
from fractions import Fraction as F
from functools import cache
from itertools import combinations, product

assert __debug__
I = range(4)

def g(n):
    return F(2*n, n+1)

def target(K):
    return sum(g((K+i)//4) for i in I)

def two(n):
    return g(n//2) + g((n+1)//2)

def peak(K, A, B, left):
    u, v, w = A+B-target(K), (A-B-1)/2, (A+B-7)/16
    pts = [left, F(4)]
    if w < 0 and left < -v/(2*w) < 4:
        pts.append(-v/(2*w))
    return max((u+v*m+w*m*m, m) for m in pts)

def basics():
    total = stated = zeros = 0
    for K in range(6, 60):
        for n in range(K+1+(4 if K >= 8 else 0)):
            for i in range(n+1):
                value, m = peak(K, two(i), two(n-i), F(max(0, n-K), 2))
                assert value < 0 or (value == 0 and m == 0 and n == K)
                total += 1
                stated += n >= K
                zeros += value == 0
    assert (total, stated, zeros) == (45460, 9505, 109)
    print("basic", total, stated, zeros)

@cache
def menus(e, mu, zero):
    ans = []
    need = 2*e-1+mu
    for size in range(need, 9):
        for subset in combinations(range(8), size):
            H = {i for i in I if 2*i in subset}
            P = {i for i in I if 2*i+1 in subset}
            if P & zero or H & zero & {0, 2}:
                continue
            if not mu and any(i-1 not in zero for i in H & zero):
                continue
            for side in ((0, 2) if mu and {0, 2} <= H else (None,)):
                records = [(i, "H") for i in H if i%2 or not mu]
                records += [(i, "P") for i in P]
                if side is not None:
                    records.append((side, "Q"))
                offered = set()
                for group in combinations(records, e):
                    if len(dict(group)) != e:
                        continue
                    sides = [i//2 for i, s in group if s == "P"]
                    if len(set(sides)) != len(sides):
                        continue
                    offered.add("".join(dict(group).get(i, "0") for i in I))
                assert offered
                ans.append((size == need, tuple(sorted(offered))))
    return ans

@cache
def vertex(s, b, M):
    a = tuple(2-b[i] if s[i] != "0" else F(0) for i in I)
    H, P, Q = ([x if ch == kind else F(0) for x, ch in zip(a, s)]
               for kind in "HPQ")
    D = -(M+sum(H))/2 - F(2, 3)*sum(P) - F(17, 36)*sum(Q)
    Y = [((-1)**i*M + sum(H))/2 - H[i^1]
         + F(2, 3)*(P[i]+P[i^1]) + F(17, 18)*Q[i] for i in I]
    base = M*(2-M/2+sum(H)/2) + sum(x*x for x in a)/2
    val = base + 5*D + sum(b[i]*Y[i] for i in I)
    val += D*D/4 + sum(y*y for y in Y)/2
    return val, bool(M or any(a))

@cache
def extrema(p, b, M):
    bins = [[], []]
    for sub in product(*[("0", s) if s != "0" else ("0",) for s in p]):
        v, strict = vertex("".join(sub), b, M)
        bins[strict].append(v)
    return tuple(max(z, default=None) for z in bins)

def box(p, b, lo, hi, C):
    for i in (0, 2):
        if hi + sum(2-b[j] for j in (i, i+1) if p[j] == "H") > 4:
            return False
    for m in (lo, hi):
        null, pos = extrema(p, b, m)
        if null is not None and null+C > 0:
            return False
        if pos is not None and pos+C >= 0:
            return False
    return True

@cache
def broad(q, e, mu, p):
    ends = (g(q), g(q+1) if q < 5 else F(2))
    return all(box(p, b, F(0), F(mu*e, 2), 0) for b in product(ends, repeat=4))

def large():
    for q in range(2, 6):
        cases = minimum = 0
        offered, failed = set(), set()
        for e, mu in product(range(1, 5), (0, 1)):
            for small, ps in menus(e, mu, frozenset()):
                works = []
                for p in ps:
                    offered.add((e, mu, p))
                    if broad(q, e, mu, p):
                        works.append(p)
                    else:
                        failed.add((e, mu, p))
                assert works
                cases += 1
                minimum += small
        expected = {(3, 1, p) for p in ("0HQP", "QP0H")}
        expected |= {(4, 1, p) for p in ("PHQH", "PHQP", "QHPH", "QPPH")}
        assert failed == (expected if q == 2 else set())
        assert (cases, minimum, len(offered)) == (1168, 287, 117)
        print("large", q, cases, minimum, len(failed))
    b = (F(3, 2), F(4, 3))*2
    assert vertex("QP0H", b, F(3, 2)) == (F(1267, 6912), True)
    assert broad(2, 3, 1, "PH0H")

@cache
def options(K, t, p, lo, hi):
    j = [max(0, t[i]-(p[i] != "0")) for i in I]
    actual = "".join(ch if n else "0" for n, ch in zip(t, p))
    ans = {}
    for b in product((F(1), F(4, 3)), repeat=4):
        C = sum(b[i]**2 + j[i]*(2-b[i])**2 for i in I)/2 - target(K)
        if box(actual, b, lo, hi, C):
            ans[p, b] = C
    return ans

def small(K):
    total = residual = cases = minimum = pieces = minpieces = changes = 0
    longest = F(0)
    for e in range(1, 5):
        n = K+e
        for a, b, c in product(range(n+1), repeat=3):
            if a+b+c > n:
                continue
            t = (a, b, c, n-a-b-c)
            A, B = g(a)+g(c), g(b)+g(t[3])
            total += 1
            assert peak(K, A, B, F(4))[0] < 0
            if peak(K, A, B, F(0))[0] < 0:
                continue
            residual += 1
            end = next(F(i, 16) for i in range(1, 65)
                       if peak(K, A, B, F(i, 16))[0] < 0)
            longest = max(end, longest)
            zero = frozenset(i for i in I if not t[i])
            for mu in (0, 1):
                cut = min(end*mu, F(3, 4))
                spans = [(F(0), cut)]
                if cut < end*mu:
                    spans.append((cut, end))
                for minimal, ps in menus(e, mu, zero):
                    cases += 1
                    minimum += minimal
                    good = []
                    for lo, hi in spans:
                        choices = {}
                        for p in ps:
                            choices.update(options(K, t, p, lo, hi))
                        assert choices
                        good.append(set(choices))
                        pieces += 1
                        minpieces += minimal
                    changes += not set.intersection(*good)
    result = total, residual, cases, minimum, pieces, minpieces, changes, 16*longest
    assert result == {6: (791, 216, 33899, 11947, 39503, 14525, 14, 54),
                      7: (1035, 269, 47018, 17115, 52487, 19928, 0, 37)}[K]
    print("small", K, *result)

def example():
    t, p = (2, 1, 3, 2), "00QP"
    s, u, c, end = F(1), F(4, 3), F(3, 4), F(21, 16)
    assert (True, (p,)) in menus(2, 1, frozenset())
    A, B = g(2)+g(3), g(1)+g(2)
    assert peak(6, A, B, end)[0] < 0 <= peak(6, A, B, end-F(1, 16))[0]
    first = options(6, t, p, F(0), c)
    last = options(6, t, p, c, end)
    assert first == {(p, (u, s, u, s)): 0}
    assert len(last) == 6 and min(last.values()) > 0
    assert not set(first) & set(last)
    for b, lo, hi, C, want in (
        ((u, s, u, s), F(0), c, F(0), -F(581, 6912)),
        ((s, s, u, u), c, end, F(5, 18), -F(4829, 110592))):
        assert options(6, t, p, lo, hi)[p, b] == C
        assert max(extrema(p, b, m)[1] for m in (lo, hi)) + C == want

basics()
large()
small(6)
small(7)
example()
```

## Appendix B. Physical words, real intervals and perturbations

```python
from fractions import Fraction as F
from math import lcm
from functools import cache
from itertools import combinations
from collections import Counter

assert __debug__

def allocations(K):
    q, r = divmod(K, 4)
    for high in combinations(range(4), r):
        yield tuple(q+(i in high) for i in range(4))

def blocks(t):
    l, h, k, r = t
    U = 2*lcm(*(j+1 for j in t))
    N = 5*U
    a, b, c, e = (2*U//(j+1) for j in t)
    d, u, v, f = l*a, h*b, k*c, r*e
    G = d+u+v+f
    z = (G-N)//2
    Q = 2*N-z
    assert 2*z == G-N and min(d, u, v, f)-z > U//2
    P = [(3, f-z)] + [(4, c), (3, c)]*k + [(4, N-v-f)]
    B = [(5, e), (4, e)]*r + [(5, N-f)]
    A = [(1, N-d)] + [(2, a), (1, a)]*l
    S = [(2, N-d-u)] + [(3, b), (2, b)]*h + [(3, d-z)]
    return U, Q, (25*U+G)*U, z, P, B, A, S

def physical(word):
    best, seen = [0]*6, [0]*7
    energy = 0
    for i, x in word:
        assert 1 <= i <= 5 and x > 0
        best[i] = max(best[:i+1])+x
        energy += x*seen[i+1]
        seen[i] += x
    assert len(set(seen[1:6])) == 1
    return max(best), energy, seen[1]

def levels(word):
    f = [0]*len(word)
    for i in range(2, 6):
        v = 1+min(f[j] for j, (k, _) in enumerate(word) if k == i-1)
        for j, (k, _) in enumerate(word):
            if k == i-1:
                v = min(v, f[j])
            if k == i:
                f[j] = v
    return min(f[j] for j, (k, _) in enumerate(word) if k == 5), f

def pathcount(t, U, z):
    l, h, k, r = t
    m, n = 2*l+1, 2*r+1
    dp = [[0]*(n+1) for i in range(m+1)]
    dp[0][0] = 1
    for i in range(m+1):
        for j in range(n+1):
            if i and j < n and (l-i//2)*(2*U//(l+1)) + (j//2)*(2*U//(r+1)) < z:
                continue
            if i:
                dp[i][j] += dp[i-1][j]
            if j:
                dp[i][j] += dp[i][j-1]
    fixed = sum(dp[i][m-i] for i in range(m+1)) if t == t[::-1] else 0
    return dp[m][n], fixed

def extensions(X, Y, Q):
    n, m = len(X), len(Y)
    need = [max((j for j, (k, _) in enumerate(X, 1) if abs(k-i) <= 1),
                default=0) for i, _ in Y]
    @cache
    def number(a, b):
        if a == n or b == m:
            return 1
        return number(a+1, b) + (number(a, b+1) if a >= need[b] else 0)
    def walk(a, b, best, seq):
        if (a, b) == (n, m):
            yield seq
            return
        for k, chain, j in ((0, X, a), (1, Y, b)):
            if j == len(chain) or (k and a < need[b]):
                continue
            i, x = chain[j]
            new = best.copy()
            new[i] = max(new[:i+1])+max(0, x)
            if new[i] <= Q:
                yield from walk(a+1-k, b+k, new, seq+[chain[j]])
    return number(0, 0), walk(0, 0, [0]*6, [])

def interval(word, a, Q):
    # Two markers of weights -1 and -2 specify the earlier and later parts.
    best = [[0]*6] + [[None]*6 for j in range(3)]
    for i, x in word:
        for mask, row in enumerate(best):
            if x < 0 and (mask & (-x)):
                continue
            cand = [u for u in row[:i+1] if u is not None]
            if not cand:
                continue
            if x > 0:
                row[i] = max(cand)+x
            else:
                best[mask | (-x)][i] = max(cand)
    z, u, v, w = (max(x for x in row if x is not None) for row in best)
    lower, upper = max(0, v+a-Q), min(a, Q-u)
    if z <= Q and w+a <= Q and lower <= upper and upper > 0 and lower < a:
        return lower, upper

def key(word):
    return "".join(str(i) for i, x in word)

def reflect(s):
    return "".join(str(6-int(i)) for i in s[::-1])

def regions(K):
    plain, extra = {}, {}
    raw = split = fixed = grid = 0
    for t in allocations(K):
        U, Q, E, z, P, B, A, S = blocks(t)
        N = 5*U
        n, f = pathcount(t, U, z)
        grid += n
        fixed += f
        X, Y = P+B, A+S
        count, seqs = extensions(X, Y, Q)
        raw += count
        for w in seqs:
            assert physical(w) == (Q, E, N)
            assert key(w) not in plain
            plain[key(w)] = tuple(F(x, N) for i, x in w)
        for j, (i, a) in enumerate(X+Y):
            u = (X+Y)[:j]+[(i, -1), (i, -2)]+(X+Y)[j+1:]
            cut = len(X)+(j < len(X))
            count, seqs = extensions(u[:cut], u[cut:], Q)
            split += count
            for w in seqs:
                bounds = interval(w, a, Q)
                if bounds is None:
                    continue
                lo, hi = bounds
                assert (lo == 0 or hi == a) and lo < hi
                s = key(w)
                assert s not in extra
                p, q = w.index((i, -1)), w.index((i, -2))
                extra[s] = (p, q, F(a, N), F(lo, N), F(hi, N))
                for x in {lo+hi, 2*lo, 2*hi}:
                    if 0 < x < 2*a:
                        test = [(k, 2*y if y > 0 else x if y == -1 else 2*a-x)
                                for k, y in w]
                        assert physical(test) == (2*Q, 4*E, 2*N)
    assert grid == len(plain) and fixed == sum(s == reflect(s) for s in plain)
    assert all(plain[reflect(s)] == plain[s][::-1] for s in plain)
    hist = Counter()
    full = 0
    for s, (p, q, a, lo, hi) in extra.items():
        assert s != reflect(s)
        assert extra[reflect(s)] == (len(s)-1-q, len(s)-1-p, a, a-hi, a-lo)
        full += lo == 0 and hi == a
        if hi < a:
            hist[hi/a] += 1
    result = raw, grid, fixed, split, len(extra), full
    assert full+2*sum(hist.values()) == len(extra)
    print("words", K, *result)
    print("upper", " ".join(f"{b}:{hist[b]}" for b in sorted(hist)))
    return plain, extra, result

def near(K):
    t = next(t for t in allocations(K) if t[0] == max(t))
    U, Q, E, z, P, B, A, S = blocks(t)
    N = 5*U
    lam, f = A[1][1], N-B[-1][1]
    assert 2*(t[0]*lam-lam-z) >= U
    for den in (2, 7, 101):
        def scale(w):
            return [(i, den*x) for i, x in w]
        w = scale(P+A[:2])+[(3, U)]+scale(B+A[2:]+S)
        w[-1] = (3, w[-1][1]-U)
        assert len(w) == 2*K+7 and levels(w)[0] == 0
        assert physical(w) == (den*Q, den**2*E+den*U*(N-lam-f), den*N)
        w = [(5, U)]+scale(P+B+A+S)
        j = len(P+B)
        w[j] = (5, w[j][1]-U)
        J, Fp = levels(w)
        assert len(w) == 2*K+7 and (J, Fp[0]) == (1, 2)
        assert physical(w) == (den*Q, den**2*E+den*U*N, den*N)

for K, expected in ((6, (14444, 496, 40, 450840, 16864, 12518)),
                    (7, (22120, 616, 0, 766692, 23356, 17220)),
                    (8, (11844, 226, 26, 449472, 9492, 6822))):
    plain, extra, result = regions(K)
    assert result == expected
    if K == 6:
        assert extra["3434314545451212323"] == (5, 12, F(24, 30), F(0), F(17, 30))
tests = list(range(6, 264))+[511, 1024, 4795, 4796]
for K in tests:
    near(K)
print("perturbations", 6*len(tests))
```

**Research status.** The independent written mathematical audit of the complete English draft returned **PASS**. It covered the strictness analysis, the necessity and sufficiency of the equality conditions, the physical-word calculations, the near-maximizer examples and both programs. A separate final comparison of this edition with the original draft is pending. Peer review, Lean verification, external primary-source checks, priority and public availability remain unconfirmed.
