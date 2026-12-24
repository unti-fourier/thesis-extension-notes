# Sharp ordered trimming at every finite atom budget and a six-variable reduction for prescribed label sizes

**Extension 5. English research manuscript, 24 December 2026. Work in progress.**

**Verification status.** The corrected written mathematics of (G1)–(G36), including the central optimization, passed an independent mathematical audit. The complete English text and its supplementary computations have also passed an independent full-text audit. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.

## Abstract

For independent real random variables in a prescribed order, write $E$ for the sum of the probabilities of strict descents at consecutive labels. Let $R$ be the least total mass lost when each law is restricted to its own interval in an ordered system of closed cuts. We determine the sharp constant in $R^2\le C E$ for every finite budget of labelled atoms when $n\ge20$. The answer depends on the parity of the number of labels and, for even chains, on the distribution of an integer remainder across the middle of the chain. Under an explicit arithmetic condition a single spare atom removes the entire imbalance penalty. For odd chains we characterize the extremal words and count them by a recurrence when the budget leaves no spare atom.

The main structural step is a variation of all rows along a path with as few descents as possible. An explicit polynomial inequality forces each row of a maximizer to contain a letter free of lifted inversions. The remaining interactions occupy disjoint intervals between such letters. This argument also gives an exact finite family of rational quadratic programs in at most six continuous variables for prescribed, ordered support bounds when $n\ge28$. Two examples show how the order of the bounds and the use of the central atom affect the answer.

## 1. Model and statements

### 1.1. Conventions

Let $P_1,\ldots,P_n$ be purely finitely supported probability measures on $\mathbb R$. Take independent $X_i\sim P_i$. Merge coincident atoms within each label and discard zero masses. An atom at a location used by several labels counts once for each such label. Write $a_i=\#\operatorname{supp}P_i$. For cuts $-\infty=c_0\le c_1\le\cdots\le c_n=+\infty$, intersect each closed interval with the real line and put
$$
 E=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1}),\qquad
 T=T_{\rm cl}=\max_c\sum_{i=1}^nP_i([c_{i-1},c_i]),\qquad R=n-T.
$$
Repeated finite cuts can retain a singleton. An interval with both endpoints equal to the same infinity is empty. Empty blocks still impose the order between earlier and later retained labels. There is no comparison from $n$ to $1$. A tie costs zero.

Use the notation of the companion finite-budget paper [F],
$$
 C_{n,N}=\sup\{R^2/E:E>0,\ \textstyle\sum_i a_i\le N\},\qquad
 N=n+b,\quad b\in\mathbb Z_{\ge0}.
$$
For fixed positive integer bounds $\mathbf c=(c_1,\ldots,c_n)$ on the individual support sizes we write $C(\mathbf c)$, using $a_i\le c_i$ for every $i$. We will use the letter $c$ also for a mass share, always without a subscript. We distinguish the excess for one input from the maximum excess by writing
$$
 \mathcal F=4R^2/E-n^2,\qquad F_{n,b}=4C_{n,n+b}-n^2.
$$
Thus an increment of one in $F_{n,b}$ increases the sharp ratio by $1/4$. Equality classifications throughout concern positive energy. At $E=0$ all mass can be retained.

Write $\ell=n-1$, the number of comparisons. For $t,r\in\mathbb Z_{\ge0}$ put
$$
 \begin{aligned}
 g_t=g(t)&=\frac{2t}{t+1},\qquad
 \delta_r=g_{r+1}-g_r=\frac2{(r+1)(r+2)},\\
 k&=\ell r+h,\qquad 0\le h<\ell,\\
 G_\ell(k)&=\max_{\substack{t_i\in\mathbb Z_{\ge0}\\ \sum_{i=1}^\ell t_i\le k}}\sum_{i=1}^{\ell}g_{t_i}
         =\ell g_r+h\delta_r .
 \end{aligned}
 \tag{G1}
$$
The increments strictly decrease. Moving one unit from a largest entry to a smallest one strictly improves the sum whenever they differ by at least two. Since every increment is positive the maximum uses the full budget. Its allocations, called balanced below, consist of $h$ entries $r+1$ and $\ell-h$ entries $r$. For a fraction $x^2/g_t$ at $t=0$ we impose $x=0$ and set the cost to zero. This is a constraint as well as a convention.

### 1.2. All total budgets

**Theorem 1.** Suppose $n\ge20$. All the following values are attained with positive rational masses at distinct integer positions. The values for an exact budget equal those for an upper budget.

For odd $n=2m+1$,
$$
 \boxed{\displaystyle
 C_{n,n}=m^2,\qquad
 F_{n,b}=G_\ell\!\left(\left\lfloor\frac{b-1}{2}\right\rfloor\right)
 \quad(b\ge1).}
 \tag{G2}
$$
In particular,
$$
 F_{n,b}=\left\lfloor\frac{b-1}{2}\right\rfloor
 \qquad(1\le b\le 2n-1,\ n\ \text{odd}).
 \tag{G3}
$$

For even $n=2m$ let $k=\lfloor b/2\rfloor$, $k=\ell r+h$ and $L=G_\ell(k)$. In the sparse range,
$$
 \boxed{\displaystyle
 F_{n,b}=
 \begin{cases}
 k,& k\ \text{even or } b\ \text{odd},\\
 k-1/k,&k\ \text{odd and }b\ \text{even}
 \end{cases}
 \quad(0\le k\le\ell-1).}
 \tag{G4}
$$

Here is the general even formula. Take $F_{n,b}=0$ when $k=0$. For $k\ge1$ use balanced allocations in (G1). For each of them put
$$
 \begin{gathered}
 A=\sum_{i<m}g_{t_i},\quad B=\sum_{i>m}g_{t_i},\quad
 t=t_m=p+q,\qquad p,q\in\mathbb Z_{\ge0},\\
 D=A-B+\frac{2(q-p)}{t+1},\qquad
 M=L+\frac{8pq}{t+1},\\
 \boxed{\displaystyle F^{\rm ord}=\max\left(L-\frac{D^2}{M}\right).}
 \end{gathered}
 \tag{G5}
$$
The maximum runs over the allocations and central splits just specified. The exact answer is $F_{n,b}=L$ under the following condition and $F_{n,b}=F^{\rm ord}$ otherwise,
$$
 \boxed{\displaystyle b\ \text{odd},\qquad
 \min(h,\ell-1-h)>r(r+2).}
 \tag{G6}
$$
This is precisely the possibility of a strict imbalance $|B-A|>g_t$ in a balanced allocation with a spare atom. If $k$ is even then $F^{\rm ord}=L$ anyway.

For odd $k$ the finite maximum in (G5) has the following closed form,
$$
 F^{\rm ord}=L-\frac{\rho^2}{L+\kappa},\qquad
 \begin{array}{c|cc}
 \text{condition}&\rho&\kappa\\ \hline
 h=0&2/(r+1)&2(r-1)\\
 h>0,\ r\ \text{odd}&\delta_r&2(r+1)^2/(r+2)\\
 r\ \text{even},\ \min(h-1,\ell-h)\ge r&\delta_r&2r\\
 r\ \text{even},\ \min(h-1,\ell-h)<r&\delta_r&2r^2/(r+1).
 \end{array}
 \tag{G7}
$$
When $h=0$ and $k$ is odd, $r$ is odd. The final two lines therefore have $h>0$. In particular (G7) contains no quotient with $L=0$.

As a check, the excesses at $b=1,2,3,4,5,6,7$ are $0,0,1,1,2,2,3$ for odd $n$ and $0,0,1,2,2,8/3,3$ for even $n$. The values through $b=5$ agree in the overlapping ranges with [F], [P], [Q] and [S]. In the notation of [F], $g_t=2\phi(t)$. For sufficiently large $r$ the spare test (G6) fails and the third line of (G7) cannot apply. The other lines then recover the large-budget expression in [F].

### 1.3. Structure, enumeration and prescribed supports

**Theorem 2.** For odd $n\ge21$ and $b\ge1$ all positive-energy maximizers are the words described in Section 9, after the tie convention of Section 2. For odd $b$ an exact recurrence counts their distinct weighted rank words. For even $b$ one additional subdivision within a level is allowed and the exact weight test applies.

**Theorem 3.** For $n\ge28$ and any ordered list of positive integer support bounds, $C(\mathbf c)$ is determined by the finite family of rational quadratic programs in Section 10. Each program uses at most six continuous variables, independently of the sizes of the supports. The optimum has a rational witness. The number of discrete choices and faces is allowed to depend on all the bounds.

Section 11 treats three related questions. It solves an unordered small-budget problem for odd chains, gives a fixed consecutive run of binary labels for which a genuinely asymmetric central contact is optimal, and determines the minimum contact budget for saturation of a capacity bound without a split principal row in an odd chain. The last assertion concerns capacity saturation and has a different quantifier from Theorem 1.

## 2. Words, existence and independent lower bounds

### 2.1. Physical order

A letter $i_w$ means mass $w>0$ at label $i$. Order the atoms by physical position, breaking ties by increasing label. A subsequence is ordered when its labels are nondecreasing. Letters retained by a closed cut form an ordered subsequence. Conversely, for each internal cut use the greatest position selected at any label up to its index, with value $-\infty$ if there is none. These cuts retain every letter of the proposed ordered subsequence. Consequently $T$ is exactly the maximum weight of such a subsequence.

Independence gives $E$ by summing products of weights over pairs in which $i+1$ precedes $i$. Sorting ties as above preserves both quantities on replacing positions by distinct ranks. Every law is nonempty, so zero energy forces all positive letters to be ordered by transitivity. Conversely $T=n$ forces zero energy. Simultaneous reversal of the word and replacement of $i$ by $n+1-i$ preserves $T,E$. For ordered support bounds the list of bounds must then also be reversed.

Splitting a letter into consecutive positive copies of the same label preserves both quantities. Any ordered subsequence meeting a copy can take the whole run. This justifies padding to an exact total or to prescribed exact multiplicities, after rank expansion. For a finite word at distinct physical ranks the half-open convention $[c_{i-1},c_i)$ gives the same $T$, since internal cuts can be placed between successive retained blocks. No half-open upper bound in the presence of arbitrary shared positions is intended. For example, take the first $n-1$ laws at zero and the last at zero and $-1$ with masses $1-\epsilon,\epsilon$. For $0<\epsilon<1$ the half-open optimum is one and $E=\epsilon$.

### 2.2. Existence and the one-atom case

Consider two consecutive rows. At a cut delete the left mass above it and the right mass below it. Denote the minimum of their sum by $d$ and the strict inversion cost by $P$. In distinct ranks, assign mass coordinates from the right of the left row and the left of the right row. Each atom occupies an interval of length equal to its mass. At coordinates $x,y$ the two positions must be inverted if $x+y<d$. Otherwise the cut between them would cost at most $x+y$. Since $d$ is at most the smaller row mass, this gives $P\ge d^2/2$. This argument works for unnormalized submeasures too. Mass coordinates are a way to count pairs, and a cut never divides one physical atom.

For the $n-1$ pairs take minimizing cuts. If $\sum d_i<1$, some mass of every intermediate row survives both of its cuts. They are therefore in the required order, and $R\le\sum d_i$. In particular $R^2/E\le2\ell$ when $0<E<1/(2\ell)$. A deterministic word consisting of two ascending runs of lengths $\lfloor n/2\rfloor,\lceil n/2\rceil$, with the first run entirely above the second in physical position, gives $E=1$ and ratio $\lfloor n/2\rfloor^2>2\ell$ for $n\ge20$. This word fits every set of positive support bounds.

There are finitely many possible rank words for fixed finite bounds. On the product of their closed mass simplexes $E$ is continuous and $T$ is a finite maximum of linear forms. The preceding comparison keeps a maximizing sequence away from zero energy. Compactness, followed by deletion of zero letters, gives a maximizer with positive masses on its actual support. All variational arguments below use this actual support.

For one atom per row let $j$ count strict descents in the sequence of positions in label order. Then $E=j$ and an ascending run gives $T\ge\lceil n/(j+1)\rceil$. For $j\ge2$ the ratio is at most $n^2j/(j+1)^2\le2n^2/9<(n-1)^2/4$ for $n\ge20$. For $j=1$ the preceding two runs attain the upper bound. In particular, odd $b=0$ must be treated separately. At $n=21$ the positions $11,\ldots,21,1,\ldots,10$ give $T=11$, $E=1$ and $4R^2/E=400$, below $n^2-1=440$. Neither the near-capacity lower bound below nor a forced division of a principal row applies to this case.

### 2.3. A construction rule for contacts

The following witnesses are built directly in physical order. Their verification uses no structural assertion about a maximizer.

In a component of increasing labels a contact at $i$ with $t_i>0$ cells and width $d_i>0$ means that after the main letter of $i$ and before that of $i+1$ we insert
$$
 \big((i+1)_{d_i/t_i},\ i_{d_i/t_i}\big)^{t_i}.
$$
Deduct $d_i$ from each of the two main allocations. For $t_i=0$ put $d_i=0$ and use no cells. Each cell consists of two equal masses on consecutive labels in inverted order. An ordered subsequence loses at least one of each pair, and retaining all the letters of one label in each contact attains the total loss $\sum_i d_i$. Between different contacts everything is ordered, including when contacts share a label. Within one contact the number of inverted products is $t_i(t_i+1)/2$. Its cost is $d_i^2/g_{t_i}$.

We write $H$ for the component on the smaller labels at high physical positions and $L_{\rm w}$ for the component on the larger labels at low physical positions. The subscript distinguishes the word $L_{\rm w}$ from the scalar capacity $L$. In the witnesses put all of $L_{\rm w}$ before all of $H$. If the label ranges overlap in one or two labels, an ordered subsequence using both words can use only the overlap. Its mass is at most one or two respectively. The pure component optima in our applications exceed two.

### 2.4. Odd witnesses

Let $n=2m+1$, $s_0=m+1$, and use $K=\lfloor(b-1)/2\rfloor$ for $b\ge1$. Take a balanced allocation of $K$ over the $\ell$ contacts. Set
$$
 S=\sum_i g_{t_i},\qquad A=\sum_{i<s_0}g_{t_i},\qquad B=\sum_{i\ge s_0}g_{t_i},
 \qquad c=\frac12+\frac{A-B}{2n}.
$$
Use $H$ on $1,\ldots,s_0$ with share $c$ of $s_0$ and $L_{\rm w}$ on $s_0,\ldots,n$ with share $1-c$. Each other label has allocation one in its component. Use Section 2.3 with $d_i=g_{t_i}/n$. The two halves have $m$ comparisons each. Balance gives $|A-B|\le m\delta_{\lfloor K/\ell\rfloor}\le m$, hence both shares exceed $1/4$. A central share loses at most $2/n$ and any other main letter loses at most $4/n$. All main letters are positive. The same conclusion holds with any allocation satisfying $S\le m$.

The two component optima are $m+c-A/n$ and $m+1-c-B/n$. They agree. The cross-component products on the two edges incident to $s_0$ are $1-c$ and $c$. Hence
$$
 T_*=\frac n2-\frac S{2n},\qquad E_*=1+\frac S{n^2},\qquad \mathcal F=S.
$$
This uses $n+1+2K$ atoms. In particular, writing $k=\lfloor b/2\rfloor$ and $L=G_\ell(k)$, the lower bound is at least $\max(0,L-1)$. For $k>\ell$ the deficit is at most $1/3$, since the increment from $k-1$ to $k$ is then at most $\delta_1$. At $k=\ell$ the deficit can still be one.

### 2.5. Even witnesses with matched cells

Let $n=2m$. Use the data of (G5) and $w=D/M$. The ordinary contacts have widths $g_{t_i}(1-w)/n$ on the left and $g_{t_i}(1+w)/n$ on the right. Denote their total widths by $a=A(1-w)/n$ and $b'=B(1+w)/n$. Put
$$
 u=\frac{2p[1+(2q+1)w]}{n(t+1)},\qquad
 v=\frac{2q[1-(2p+1)w]}{n(t+1)}.
$$
A zero count means zero width. Use these formulas here when the widths and remaining masses are nonnegative, as verified below for the choices needed. Omit zero letters.

Write $X=m,\ Y=m+1$. The word $H$ has the ordinary rows $1,\ldots,m$ and ends with $p$ cells $(Y_{u/p},X_{u/p})$. The word $L_{\rm w}$ begins with $q$ cells $(Y_{v/q},X_{v/q})$ and has the ordinary rows $m+1,\ldots,n$. Remove an empty block without evaluating its quotient. The main letters of $X,Y$ have masses $1-d_{m-1}-u-v$ and $1-d_{m+1}-u-v$ respectively. Each other main mass is one minus the sum of its incident widths.

The pure optima are $m-a-v$ and $m-b'-u$. The difference of the two losses multiplied by $n$ is $D-Mw=0$. Summing the two losses gives $(L-Dw)/n$. The three cross-component costs sum to $v+(1-v)(1-u)+u=1+uv$. The cost from the cells and the extra product is
$$
 e=\frac{a^2}{A}+\frac{(b')^2}{B}+\frac{u^2}{g_p}+\frac{v^2}{g_q}+uv
   =\frac{L-2Dw+Mw^2}{n^2}.
$$
Thus, with $S=L-D^2/M$, the result is again $T_*=n/2-S/(2n)$ and $E_*=1+S/n^2$. The number of atoms is at most $n+2k$.

For $1\le k\le\ell-1$ take $t=0$ and spread the $k$ unit contacts as evenly as possible between the two sides. Then $|D|\le1$, $|w|\le1$ and $S\ge k-1/k$. This includes zero width at $k=1$. For $k=0$ use the two deterministic runs.

For $r\ge1$ take $t=r$. Split the $h$ larger ordinary counts as equally as possible between the two sides, and choose $p,q$ as equally as possible with the sign that offsets the ordinary difference. Then
$$
 |D|\le\frac2{r+1},\qquad
 M\ge L+2(r-1),\qquad
 L-S\le\frac4{(r+1)^2(L+2(r-1))}.
$$
Here $L\ge\ell$ and $(2t+1)|w|<4/L$. More generally the minimizing choices proved in Section 8.7 have $t\le r+1$ and $|D|\le2/(r+1)$, so $(2t+1)|w|\le5/L<1$. Thus positive counts have positive widths, $u+v<4/n$ and each ordinary width is below $4/n$. The main masses are positive. In all these constructions $S\le2\ell$ so that $T_*>2$.

### 2.6. One spare atom

Suppose $b$ is odd and $B>A+g_t$ after reflection if needed. Use the ordinary widths $d_i=g_{t_i}/n$ and let
$$
 p=0,\quad q=t,\quad u=0,\quad v=g_t/n,\quad
 \xi=\frac{B-A-g_t}{2n}>0.
$$
Insert an additional $X_\xi$ at the very start of $L_{\rm w}$, before its central cells, decreasing the high main mass of $X$ by $\xi$. For $q=0$ this is the only low letter of $X$. Since $B\le2(m-1)$ we have $\xi<1/2$ and the main masses are positive. The losses on the two sides are $A/n+v+\xi$ and $B/n-\xi$. Both equal $L/(2n)$. The extra letter has no within-component cost. The two nonzero possible cross terms are $v+\xi$ and $1-v-\xi$, which sum to one. Thus $E=1+L/n^2$ and $\mathcal F=L$, using at most $n+2k+1$ atoms.

The lower bounds in Sections 2.4–2.6 establish $4C_{n,n+b}\ge n^2+\max(0,L-1)$ for the total-budget problem except when $n$ is odd and $b=0$. No step in this construction uses the upper bounds to follow.

## 3. Minimum descents and variations of an extremizer

### 3.1. Heights and all residuals

Use distinct ranks rescaled to $(0,1)$. A row is a label. A path chooses one letter of each row in label order. Let $J$ be the fewest descents on a path and $f_i(x)$ the fewest up to position $x$ in row $i$. Thus $f_1=0$ and
$$
 f_{i+1}(y)=\min_x\{f_i(x)+I(x,y)\},\qquad I(x,y)=\mathbf1_{\{x>y\}}.
$$
Include virtual unit atoms at $0$ and $1$ with prefix costs $0$ and $J$, respectively. They add no physical descent. Set $H(x)=f_i(x)+x$ at a real position and use virtual heights $0,J+1$. The notation $H(x)$ for height is distinguished by its argument from the high word $H$.

For $x<x'$ in one row, $0\le f_i(x)-f_i(x')\le1$. This follows by comparing the costs from each possible predecessor. Thus the span of the heights in one row is strictly below one. Always sort by height within a lifted row, including when its physical order wraps around a level boundary. On consecutive rows, including the virtual endpoints, put
$$
 \begin{aligned}
 r(x,y)&=I(x,y)+f_i(x)-f_{i+1}(y)
       =\lceil H(x)-H(y)\rceil=\mathbf1_{\{H(x)>H(y)\}},\\
 E&=J+e,\qquad
 e=\sum_{i=0}^n\sum_{x,y}P_i(x)P_{i+1}(y)r(x,y).
 \end{aligned}
 \tag{G8}
$$
Here $P_i(x)$ means the mass of the letter, with the stated convention at a virtual endpoint. The recurrence gives $r\ge0$ and, for each $y$, some predecessor $x_0$ gives zero. Then $H(x_0)<H(y)$, so $H(x)<H(x_0)+1<H(y)+1$ for any predecessor. This proves the indicator identity, including at the terminal edge. Summing along a path telescopes to its descent count minus $J$, and taking expectations proves the second line. A shortest path has strictly increasing heights.

### 3.2. One-row variation

Fix a maximum among distributions with the given upper bounds on supports or the given total budget. The same argument applies when the individual bounds may be permuted. We retain the positive letters of this maximizer. Put
$$
 s=\sqrt E,\qquad M_0=2R/s,\qquad \delta=2E/R=4s/M_0.
$$
For a real letter $x$ put $d(x)$ equal to the sum of the masses of its residual-inversion neighbors on the previous and next rows, including virtual ones. Call a letter **principal** if $d(x)=0$. This is stronger than merely being on a shortest path.

Move $t>0$ of mass from $x$ to $y$ in a common row. The rank word and the residual indicators remain fixed for sufficiently small $t$. Every cut changes its retained mass by at most $t$, so $R(t)\ge R-t$. The energy changes by precisely $t(d(y)-d(x))$. The inequality $(R-t)^2/E(t)\le R^2/E$ at small $t$ gives $d(y)-d(x)\ge-2E/R$. Interchanging the two letters yields
$$
 \boxed{|d(x)-d(y)|\le\delta\quad(x,y\text{ in the same row}).}
 \tag{G9}
$$
No infinitesimal mass is taken from an absent letter.

### 3.3. Simultaneous variation along a shortest path

Choose any shortest path $w=(w_1,\ldots,w_n)$ and write $w_0,w_{n+1}$ for the endpoints. Let $p_n$ be the residual cost of the terminal edge, the mass of real terminal letters with height greater than $J+1$. For small $t>0$ use the probability laws
$$
 P_i(t)=(1+t)P_i-t\,\delta_{w_i}.
$$
All masses remain nonnegative and the support can be kept unchanged. Every retained sum is at most $1+t$ times its former value. Hence $R(t)\ge R-tT$ and maximality gives $E'(0)\ge-2TE/R$.

An internal product contributes twice its former cost to the derivative before subtracting contributions at the chosen letters. A terminal product contributes its cost once because the virtual mass is fixed. The initial cost is zero. Thus $e'(0)=2e-p_n-\sum_{i=1}^n d(w_i)$. Since $J$ is fixed,
$$
 \boxed{\displaystyle
  \sum_{i=1}^{n}d(w_i)+p_n
  \le 2e+\frac{2TE}{R}
  =\frac{4ns}{M_0}-2J.}
 \tag{G10}
$$
Equivalently one may include the virtual endpoint degree $p_n$ in the sum. It is charged exactly once.

## 4. Pair costs, clipping and a missing principal letter

### 4.1. The two-row inequality with a count

Use any strictly ordered ranks and two consecutive rows of arbitrary nonnegative total mass. A participant is a positive letter belonging to an inverted pair of the two rows. Let $t$ be the smaller of their two participant counts, $d$ the minimum deletion needed for order, and $P$ the product cost. Then
$$
 \boxed{P\ge d^2/g_t.}
 \tag{G11}
$$
Nonparticipants can always be kept. The left nonparticipants precede every right letter and the right nonparticipants follow every left letter. If $t=0$ then $d=P=0$. Otherwise reverse both orders if necessary so the left row has $t$ participants. Read them from right to left with masses $a_j$ and cumulative sums $A_j$, where $A_0=0$. The right mass $b_j$ strictly before the $j$-th participant is at least $(d-A_{j-1})_+$. A cut just after that letter proves this bound.

Since the left participants can all be removed, $A_t\ge d$. Set $\lambda_j=\min(a_j,(d-A_{j-1})_+)$. Then $\sum_j\lambda_j=d$ and
$$
 P=\sum_j a_jb_j
 \ge\sum_j\lambda_j\left(d-\sum_{k<j}\lambda_k\right)
 =\frac12\left(d^2+\sum_j\lambda_j^2\right)
 \ge\frac{t+1}{2t}d^2.
$$
If $d>0$ and equality holds, all $\lambda_j=d/t$. Each $b_j$ is positive by participation, so any $a_j>\lambda_j$ makes the first comparison strict. The cumulative lower bounds on the $b_j$ are equalities as well. Reading from left to right, each successive left participant is preceded by exactly one further block of right mass $d/t$. There are no participating right letters after the last left participant. Thus the participants, up to subdivision within a block, have order
$$
 \boxed{\big((i+1)_{d/t},\,i_{d/t}\big)^t.}
 \tag{G12}
$$
Reflection gives the same display. Conversely these blocks attain (G11). Consecutive copies within either block leave its deletion and cost unchanged. The side with exactly $t$ participants has no subdivision at equality. Subdividing at least one block on each side would increase that smaller count.

### 4.2. Clipping to a shortest path

For this section $L$ can be any upper bound on $\sum g_{t_i}$ for the comparisons remaining below. It suffices to take $L=G_\ell(\lfloor b/2\rfloor)$ for total budgets. For prescribed bounds one can take the largest such sum over all nonnegative integer counts satisfying $1+t_{i-1}+t_i\le c_i$ with $t_0=t_n=0$, allowing only the permitted permutations of the bounds. In particular $0\le L\le2\ell$.

Write $W_i=H(w_i)$. Clip row $i$ to the open interval $(W_{i-1},W_{i+1})$. This keeps its anchor $w_i$. The discarded portions are disjoint within the row. The lower portion is precisely the cost against $w_{i-1}$, the upper portion the cost against $w_{i+1}$. Summing these quantities over rows gives $\sum_i d(w_i)+p_n$. Every remaining letter on row $i$ lies strictly between the neighboring anchors. For an inversion on edge $i,i+1$ both participating letters must therefore lie in $(W_i,W_{i+1})$. These open intervals are disjoint and contain no anchor.

Apply (G11) inside each such interval. Denote the minimum local deletion by $d_i$ and smaller participant count by $t_i$. Both incident sides use at least $t_i$ letters in addition to the anchors, so $2\sum_i t_i\le b$, and the individual bounds above hold. A cut in each gap leaves all the anchors. All surviving rows are ordered in height by transitivity. They lie in levels $0,\ldots,J$ and within any one level are ordered in physical position. Each level separately is an attainable subsequence, so their total mass is at most $(J+1)T$. By Cauchy–Schwarz,
$$
 \sum_i d_i\le\sqrt{\sum_i g_{t_i}}\sqrt{\sum_i P_i^{\rm gap}}\le\sqrt{Le},
$$
where $P_i^{\rm gap}$ denotes the product cost in the gap. With (G10) this gives
$$
 \boxed{\displaystyle
 n-(J+1)T\le\frac{4ns}{M_0}-2J+\sqrt{L(s^2-J)}.}
 \tag{G13}
$$

### 4.3. A row with large residual cost

For every problem considered below the deterministic witness gives $M_0\ge n-1$. Since $T\ge1$, $s=2R/M_0\le2$, whence $\delta\le8/(n-1)<1/2$ for $n\ge20$.

Suppose a row lacks a principal letter and take the first such row $i$. In the preceding row every degree is at most $\delta$ by (G9), or the predecessor is the initial virtual letter with degree zero. Use its last letter in height order. At least $1-\delta$ mass of row $i$ lies after this predecessor. Let $x$ be the first letter of that mass. Its incoming degree is zero, so some successor $y$ lies below it. All the mass from $x$ onward, at least $1-\delta$, contributes to the incoming degree of $y$.

For a real successor, (G9) gives a whole row of degrees at least $1-2\delta$. If the successor is virtual, $x$ itself has outgoing degree one and row $i$ has degrees at least $1-\delta$. Thus in either case the cost incident to a single real row, counting each incident edge once, is at least $1-2\delta$.

Perform the clipping of Section 4.2 and in this row retain only its anchor, at additional cost at most one. Clipping already orders both neighbors against this anchor. All remaining gap costs therefore come from edges disjoint from the incident edges just charged, and their sum is at most $e-1+2\delta$. We use the cost of those edges in the original laws, so there is no assumption that the clipped-out letters survive. Substituting $T=n-M_0s/2$ and $\delta=4s/M_0$ gives
$$
 \boxed{\displaystyle
 \left(\frac{(J+1)M_0}{2}-\frac{4n}{M_0}\right)s
 \le J(n-2)+1+\sqrt{L\left(s^2-J-1+\frac{8s}{M_0}\right)}.}
 \tag{G14}
$$

## 5. A polynomial certificate and the two levels

### 5.1. Three hypotheses for the structural argument

Use one of the following rows. Each imposes $M_0^2\ge W$ on the maximum of the problem under consideration and uses an admissible $L$ from Section 4.2.

| Minimum $n$ | $W$ | Sufficient input |
|---:|---:|---|
| 20 | $n^2+L-1$ | An independently constructed excess at least $L-1$ |
| 23 | $n^2$ | An independently attained ratio at least $n^2/4$ |
| 28 | $(n-1)^2$ | Arbitrary positive ordered support bounds |

For the first row, Sections 2.4–2.6 supply the input for the total budget outside the deterministic odd exception. These are alternative hypotheses. In particular, for $20\le n<28$ a large unrestricted optimum does not supply the same lower bound in a problem with prescribed supports.

### 5.2. The strict inequality

For $j=0,1,2,3$ let $A_0=(j+1)W-8n$. We need
$$
 \boxed{\displaystyle
 \Phi=(A_0^2-4WL)((j+1)W+16)
       -\big(2W(j(n-2)+1)+4A_0\big)^2>0.}
 \tag{G15}
$$
Here $0\le L\le2(n-1)$. The expression $A_0$ is positive in all three rows. In particular (G15) implies $A_0^2>4WL$.

For clarity we derive this criterion. In (G14) decreasing $M_0$ to $\sqrt W$ decreases the left side and increases the right side. With $j=J$ put
$$
 a_0=\frac{A_0}{2\sqrt W},\qquad U=s+\frac4{\sqrt W},\qquad
 c_0=j+1+\frac{16}{W}.
$$
The radicand before multiplication by $L$ is $U^2-c_0\ge0$ by the incident-cost bound, even if $L=0$. For $a_0^2>L$, $a_0>0$ and $U\ge\sqrt{c_0}$, the minimum of $a_0U-\sqrt{L(U^2-c_0)}$ is $\sqrt{(a_0^2-L)c_0}$. Squaring the expression and subtracting $(a_0^2-L)c_0$ gives the square $(a_0\sqrt{U^2-c_0}-\sqrt L\,U)^2$. The expression itself is positive. Equality is attainable, including at $U=\sqrt{c_0}$ when $L=0$.

But (G14) requires this minimum to be at most $j(n-2)+1+4a_0/\sqrt W$. Multiplying the difference of the squares by $4W^2$ gives exactly $\Phi$. Strict positivity contradicts a missing principal row.

### 5.3. Reproducible coefficient proof

For each threshold $n_0$ in the table set
$$
 n=n_0+X,\quad U_0=1+Y,\quad L_0=2(n-1)Y,\quad L=L_0/U_0.
$$
Set $W_0=U_0W$ and $A_1=(j+1)W_0-8nU_0$. The polynomial $U_0^3\Phi$ equals
$$
 (A_1^2-4W_0L_0)((j+1)W_0+16U_0)
 -U_0\big(2W_0(j(n-2)+1)+4A_1\big)^2.
$$
It has degrees at most six in $X$ and three in $Y$. Appendix A computes all coefficients without floating point arithmetic. To justify its integer packing, use $\|P\|_1$ for the sum of absolute coefficients. We have
$$
 \|n\|_1\le29,\quad \|U_0\|_1=2,\quad
 \|L_0\|_1\le60,\quad \|W_0\|_1\le1900,\quad
 \|A_1\|_1\le8100.
$$
An upper bound for the norm of the whole polynomial is
$$
 (8100^2+4\cdot1900\cdot60)(4\cdot1900+32)
 +2(2\cdot1900\cdot94+4\cdot8100)^2<10^{13}.
$$
Evaluate at $X=2^{64}$ and $Y=X^7$. Each monomial has its own exponent $i+7j'$ for $0\le i\le6$, $0\le j'\le3$. Each actual coefficient has absolute value below $10^{13}$. The extracted digits lie strictly between zero and $10^{13}$ and the final quotient is zero. Two such signed representations coincide coefficient by coefficient, by reducing their difference modulo $2^{64}$ and dividing successively. This proves that every coefficient is positive.

The following entries are the sums of the 28 coefficients in the indicated polynomial. For each row the four minima are $1,4,11,28$, respectively.

| $n_0$ | $j=0$ | $j=1$ | $j=2$ | $j=3$ |
|---:|---:|---:|---:|---:|
| 20 | 149672960 | 292515840 | 2724024320 | 12116326400 |
| 23 | 389578752 | 754089984 | 5280399360 | 23141449728 |
| 28 | 1274068992 | 2102575104 | 11703451648 | 53207433216 |

For $X,Y\ge0$ this establishes (G15) through the entire half-open interval $0\le L<2(n-1)$. At $L=2(n-1)$ use the coefficient of $Y^3$, since $U_0^3/Y^3$ tends to one. It too is strictly positive for every $X\ge0$. Thus all 336 signs, including the two capacity endpoints, are accounted for. Appendix B gives a second coefficient computation.

### 5.4. Excluding the other descent counts

We have $J\le E\le4$. For $J=0,1,2,3$ the contradiction to (G14) shows that every row has a principal letter. If $J=4$ then $e=0$ and every letter is principal. With a principal in every row, any chosen real letter can be joined to principal letters in all other rows without real-edge residuals. At the terminal row no letter can have terminal residual one, since all its degrees are at most $\delta<1$ by (G9). Consequently every real letter lies on a shortest path, and all real heights are in $(0,J+1)$.

Now choose a principal in every row as anchor in Section 4.2. No clipping is needed. Therefore
$$
 n-(J+1)T\le\sqrt{L(E-J)},\qquad
 M_0^2\le \frac{4(n^2J+L)}{(J+1)^2}.
$$
The second inequality follows from $(J+1)R\le nJ+\sqrt{L(E-J)}$ and Cauchy–Schwarz. For $J=0$ the upper bound is at most $8(n-1)$. For $J=2,3,4$ it is at most $4(2n^2+2(n-1))/9$ because both $J/(J+1)^2$ and $1/(J+1)^2$ decrease in this range. These are strictly below the corresponding $W$ in the table. For example, for the last row the second strict comparison reduces to $n^2-26n+17>0$, and in the first row it suffices to compare with $n^2-1$. We have proved
$$
 \boxed{J=1,\quad\text{every row has a principal letter, and every letter lies on a shortest path}.}
 \tag{G16}
$$
The two levels are zero and one. Within each level physical order agrees with lifted order. We call level zero $H$ and level one $L_{\rm w}$, even when the physical word interleaves the levels. The first row is entirely on level zero and the last entirely on level one. Reversal exchanges the levels, since the minimum suffix cost through a letter is $1-f_i(x)$.

## 6. Capacity and the location of the middle

### 6.1. Decomposition of the lifted word

All principal letters of row $i$ lie above every letter of row $i-1$ and below every letter of row $i+1$ in height order. A letter of row $i$ before its principal block is inverted with a predecessor if it is nonprincipal. A letter after the block is inverted with a successor if it is nonprincipal. There can be no nonprincipal letter between two principal letters of the same row. More explicitly, the incoming participants lie below the last predecessor, the outgoing participants above the first successor, and the principals between those thresholds. The thresholds are strictly ordered because a principal exists. Thus each nonprincipal belongs to exactly one interval of interaction between consecutive principal blocks. Other rows cannot enter that interval, by the inequalities against principals in the intervening rows. The two sides at a row cannot share a participant.

Let $d_i,t_i$ be the minimum deletion and the smaller participant count at edge $i$ in this full lifted order. Write $S_0=\sum_i g_{t_i}$ and $z=n/2-T$, so $2R=n+2z$. The variable $z$ here is half the variable $n-2T$ used in [Q]. Retaining an optimal ordered choice in each interval and all the principal letters gives two separately attainable physical subsequences. Since the gaps contain all residual costs, (G11) gives
$$
 \begin{gathered}
 2z\le\sum_i d_i,\qquad e=E-1\ge\sum_i d_i^2/g_{t_i},\\
 \boxed{\displaystyle \mathcal F\le S_0\le L.}
 \tag{G17}
 \end{gathered}
$$
Indeed $n+2z\le n+\sqrt{S_0e}$ and $(n+\sqrt{S_0e})^2\le(n^2+S_0)(1+e)$. Equality $\mathcal F=S_0$ forces equality throughout, including (G11) in every gap, and
$$
 d_i=g_{t_i}/n,\qquad z=S_0/(2n),\qquad e=S_0/n^2.
$$
For $S_0=0$ this says $z=e=0$. For either parity we also have
$$
 \boxed{(n\sqrt e-\sqrt L)^2\le (L-\mathcal F)E.}
 \tag{G18}
$$
If $L-\mathcal F\le1$ and $n\ge20$, then $s<1.1$. In fact $n\sqrt{s^2-1}-s$ is increasing for $s>1$, and at $s=1.1$ it exceeds $\sqrt{2(n-1)}$ already at $n=20$, with the difference increasing in $n$. If $L\le n-1$ the same comparison at $1.05$ against $\sqrt{n-1}$ gives $s<1.05$. When $\mathcal F\ge0$ these bounds imply $\delta<4.4/n$ and $\delta<4.2/n$, respectively.

### 6.2. A one-sided estimate

The levels of successive principal blocks are ordered. At most one row can have principal letters in both levels. If that happens we call it a split principal row. A full principal row on one level means that all its principal letters are there. Other letters of the row may occur across the boundary.

Suppose a level has $a_0=n/2+\Delta$ full principal rows with $\Delta>0$. Reflect if needed so they form the initial segment $1,\ldots,a_0$ on level zero. Put $A=\sum_{i<a_0}g_{t_i}$, $u_0=\sum_{i<a_0}d_i$, $v_0=\sum_{i\ge a_0}d_i$. All the letters of the first $a_0-1$ rows are on level zero. Among letters of row $a_0$ any mass $\varepsilon$ on level one consists of participants against the next row. They are all inverted with its first letter in height order. By (G9) this letter has degree at most $\delta$. Thus $\varepsilon\le\delta$ and $\varepsilon=0$ if the boundary comparison has no participants. If there is no next row take $\varepsilon=0$.

Keeping this level through row $a_0$ gives $T\ge a_0-u_0-\varepsilon$. Combine $z\le u_0-\Delta+\varepsilon$ with $2z\le u_0+v_0$. For $0\le\lambda\le1$ we have
$$
 n+2z\le n-2\lambda(\Delta-\varepsilon)+(1+\lambda)u_0+(1-\lambda)v_0.
$$
Here $\Delta\ge1/2>\varepsilon$. Use the two capacities $A$ and $S_0-A$ in Cauchy–Schwarz, increase $S_0$ to $L$ in the term with coefficient $(1-\lambda)^2$, and use $(\Delta-\varepsilon)^2\le\Delta^2$. This proves
$$
 \boxed{\displaystyle
 \mathcal F\le L-2\lambda\{2n(\Delta-\varepsilon)-2A+L\}
                   +\lambda^2(L+4\Delta^2).}
 \tag{G19}
$$

### 6.3. Exclusion of a majority for the total budget

Take $k=\lfloor b/2\rfloor$, $L=G_\ell(k)$, with $b\ge1$ for odd $n$. Sections 2.4–2.6 give $\mathcal F\ge\max(0,L-1)$ at a maximum.

For $k\le\ell$ we have $L=k$. The estimates $g_t\le t$ and $g_t\le(2+t)/3$ for integer $t\ge0$ give
$$
 A\le\min(k,(2(a_0-1)+k)/3),\qquad
 2A-L\le a_0-1.
$$
For the latter bound take the smaller of $k$ and $(4(a_0-1)-k)/3$. For $k>\ell$ use
$$
 2g_t\le2g_r+t\delta_r .
$$
After clearing denominators the difference has the sign of $t^2-(2r+3)t+2r(r+2)$. At $r=1$ this is $(t-2)(t-3)\ge0$ for integral $t$. For $r\ge2$ the discriminant is negative. Thus
$$
 2A-L\le (2\Delta-1)g_r+\ell r\delta_r
          \le 4\Delta+\ell/3,
$$
using $r\delta_r\le1/3$. In particular the common bound $2A-L\le n/2+4\Delta$ applies in both ranges.

For $\Delta\ge1$ take $\lambda=1/5$ in (G19). Use $2n\varepsilon<8.8$, $L\le2n$ and $\Delta^2\le n\Delta/2$. It follows that
$$
 L-\mathcal F\ge0.72 n\Delta-0.28n-1.6\Delta-3.52>1
$$
already at $n=20,\Delta=1$. This contradicts the independent lower bound. The decimals in these estimates are exact terminating rationals.

For odd $n=2m+1$ it remains to exclude $\Delta=1/2$. If $k\le\ell$ and the boundary has no contact, then $\varepsilon=0$, $2A-k\le m$ and (G19) with $\lambda=3/10$ gives a deficit at least $0.6(n-m)-0.09(k+1)>1$. If there is a contact, at least one slot is spent on that edge, so
$$
 2A-k\le\min\{k-2,(4m-2-k)/3\}.
$$
The same $\lambda$ gives a deficit at least
$$
 0.6\{n-8.4-\min(k-2,(4m-2-k)/3)\}-0.09(k+1).
$$
This decreases up to $k=m+1$ and increases afterwards. The least value over $m\ge10$ is $1.08$ at $m=10,k=11$. Finally, for $k>\ell$ the sharper dense estimate at $\Delta=1/2$ is $2A-L\le\ell/3$. Taking $\lambda=1/5$ gives a deficit at least
$$
 0.4(n-8.8-\ell/3)-0.04(2\ell+1)>1/3
$$
for $n\ge21$. This contradicts the dense odd lower bound in Section 2.4.

It follows by counting full principal rows on the two levels that
$$
 \boxed{\begin{array}{ll}
 n=2m+1,\ b\ge1:&\text{row }m+1\text{ has principals on both levels},\\
 n=2m:&\text{row }m\text{ has a high principal and row }m+1
       \text{ a low principal}.
 \end{array}}
 \tag{G20}
$$
For even $n$ a principal split, if present, may be at either of the indicated rows. One does not infer that each has principals on only one level. For odd $n$ the conclusion fails at $b=0$, as illustrated in Section 2.2.

## 7. Completion of the odd value

A split principal row costs a further atom beyond the anchors and the two sides of every contact. In (G20) for odd $n$ this gives
$$
 \boxed{\displaystyle
  1+2\sum_i t_i\le b,\qquad
  \mathcal F\le G_\ell(\lfloor(b-1)/2\rfloor).}
 \tag{G21}
$$
Section 2.4 attains this bound without invoking (G20). Together with Section 2.2 this proves (G2), and $G_\ell(K)=K$ for $0\le K\le\ell$ proves (G3). In equality the contact counts are balanced and exhaust $\lfloor(b-1)/2\rfloor$ slots. The other equality requirements of (G17) apply including at $K=0$.

## 8. The central comparison and the even value

### 8.1. Two levels at a specified boundary

We first use only (G16). Choose $1\le j<n$ with a level-zero principal at $X=j$ and a level-one principal at $Y=j+1$. Such a choice exists because the first and last rows have their indicated levels and the principal levels are ordered. Use $j=m$ for (G20) in the even case. The more general choice is needed in Section 10.

All rows before $X$ lie entirely on the high level and those after $Y$ entirely on the low level. This follows from order against the two designated principals. Let $x$ be the low mass of $X$ and $y$ the high mass of $Y$. On the central edge consider the within-level inversions separately. Let $p,q$ be the smaller participant counts at high and low level, and $u,v$ the respective minimum deletions. Then $y\ge u$, $x\ge v$. Write
$$
 \begin{aligned}
 A&=\sum_{i<j}g_{t_i},& a&=\sum_{i<j}d_i,\\
 B&=\sum_{i>j}g_{t_i},& b'&=\sum_{i>j}d_i,\qquad
 \Delta=j-n/2.
 \end{aligned}
$$
The ordinary comparisons on the left and right are wholly within their levels as far as participation is concerned. For instance low $X$ cannot precede row $j-1$ in height. In this section $t_j=p+q$ counts the two within-level comparisons. This may differ from the smaller participant count of the entire lifted central comparison in (G17).

Reflect both orders if necessary so that $\xi=x-v-y+u\ge0$. The boundary index then changes from $j$ to $n-j$ and any ordered bounds are reversed. Within $H$ one can keep mass $j-x+y-a-u$ and within $L_{\rm w}$ mass $n-j+x-y-b'-v$. The choices on neighboring edges coexist because the missing or surviving arms are separated by their principal letters. The lifted cross-level residual cost is precisely $xy$. It occurs on the single central comparison. Thus
$$
 \boxed{\begin{aligned}
 a+v+\xi&\ge z+\Delta,\qquad b'+u-\xi\ge z-\Delta,\\
 e&\ge a^2/A+(b')^2/B+u^2/g_p+v^2/g_q+xy .
 \end{aligned}}
 \tag{G22}
$$
The inequalities continue to hold if $x,y$ contain parts of split principal rows.

### 8.2. The spare atom and normalization

Let $\sigma=1$ if there are more than $q$ low $X$ letters, and $\sigma=0$ otherwise. There are at least $q$ such letters and at least $p$ high $Y$ letters. The high principal of $X$ and the low principal of $Y$ are separate from all these letters and all participants. Count the ordinary arms against their own rows. Then
$$
 \boxed{\begin{gathered}
 2\sum_i t_i+\sigma\le b,\qquad
 1+t_{i-1}+t_i+\sigma\mathbf1_{\{i=j\}}\le a_i,\\
 x'=v+\xi\le x,\qquad y'=u\le y,\qquad x'-y'=x-y,\qquad
 x'y'\le xy.
 \end{gathered}}
 \tag{G23}
$$
Here $a_i$ is the original number of atoms of the indicated row in the oriented word, and $t_0=t_n=0$. The two masses are reduced by the same amount $y-u$. Return the surplus to the respective main masses.

Use matched cells of total width $u$ on the high central comparison. When $\sigma=1$ use a separate first low $X_\xi$ followed by $q$ matched cells of total width $v$. The resulting low cost is $v^2/g_q$. In particular, for the full-capacity construction at an even middle with $p=0$ the ordinary widths are explicitly $d_i=g_{t_i}/n$ for every $i\ne m$, the central width is $v=g_q/n$ and $\xi=(B-A-g_q)/(2n)$. This gives the witness of Section 2.6 whenever the indicated difference is positive.

For $\sigma=0$ and $q=0$ one has $x=0$ and thus $v=\xi=0$. For $\sigma=0$ and $q>0$ the cost requires a separate calculation. All $q$ low $X$ letters then participate in the low comparison.

### 8.3. Truncation with no spare letter

Read the $q$ low $X$ letters from left to right in low order, with masses $a'_i$ and cumulative masses $C_i$, and let $B_i$ be the total low $Y$ mass strictly before the $i$-th one. A cut after that letter shows $v\le x-C_i+B_i$. Set $\eta=x-v\ge\xi$ and take
$$
 \lambda_i=(C_i-\eta)_+-(C_{i-1}-\eta)_+,\qquad C_0=0 .
$$
Then $\sum_i\lambda_i=v$, $0\le\lambda_i\le a'_i$ and $B_i\ge\sum_{k\le i}\lambda_k$. If $a'_1\ge\eta$, the cost of the first letter includes at least $\eta\lambda_1$ in addition to $\lambda_1^2$. If the truncation passes the first letter then $\lambda_1=0$. Hence in both cases the actual cost $\sum_i a'_iB_i$ is bounded below by
$$
 \begin{aligned}
 \Psi_q(v,\xi)&=\frac{v^2}{2}+
 \min_{\substack{\lambda_i\ge0\\\sum_i\lambda_i=v}}
 \left(\frac12\sum_i\lambda_i^2+\xi\lambda_1\right)\\
 &=\boxed{\begin{cases}
 (v+\xi)^2/g_q-\xi(v+\xi),&v\ge(q-1)\xi,\\
 v^2/g_{q-1},&v\le(q-1)\xi .
 \end{cases}}
 \end{aligned}
 \tag{G24}
$$
For $q>1$, fixing $\lambda_1$ makes all remaining coordinates equal at the minimum. Minimizing the resulting quadratic on $[0,v]$ gives $\lambda_1=(v-(q-1)\xi)_+/q$. For $q=1$ one simply has $\lambda_1=v$, and the first line always applies. At the common endpoint $q=1,v=0$ the second formula uses the zero-capacity convention. These computations also give $\Psi_q(v,\xi)\ge v^2/g_q$.

To realize the first line set $w_0=(v+\xi)/q$. Use the low sequence $Y_{w_0-\xi},X_{w_0}$ followed by $q-1$ pairs $Y_{w_0},X_{w_0}$. Its total $X$ mass is $v+\xi$ and its total $Y$ mass is $v$. A cut before the first $X$ costs at least $v$ and after any complete pair costs exactly $v$. Moving past a $Y$ alone can only raise the cost. The inverted products give the first expression. At the common boundary the first $Y$ has zero mass and is omitted. For the second line use a separate $X_\xi$ followed by $q-1$ matched pairs of total width $v$ on either side. This uses at most $q$ low letters of $X$ and at most $q-1$ of $Y$, preserves deletion $v$ and costs $v^2/g_{q-1}$. Reclassify this case as $\sigma=1$ with $q$ reduced by one. If $v=0$, unused pairs can simply be removed.

For $\sigma=0$ the normal form requires $\xi=0$ at $q=0$, and $v\ge(q-1)\xi$ at $q>0$. When excluding interior optima we assign the common boundary to the spare representation so that the first $Y$ in a nonempty ordinary low block is strictly positive.

### 8.4. Realization, balancing and active constraints

The normalizations just made are legitimate for an extremizer. First replace each ordinary interaction separately, preserving its deletion $d_i$, by $t_i$ equal matched cells with total width $d_i$ on each side. No side needs more mass or letters than its original participants, by (G11) and the option of discarding a whole side. For the central edge replace the high participants by $p$ matched cells and use the low block of Sections 8.2–8.3. The low $Y$ mass needed for this block is $v$, and the high $X$ mass for its counterpart is $u$. The moves $x\mapsto x'$, $y\mapsto y'$ can only increase the allocations available for the designated high $X$ and low $Y$ principals. With $d_0=d_n=0$, the resulting main masses are
$$
 1-d_{i-1}-d_i\quad(i\notin\{j,j+1\}),\qquad
 1-d_{j-1}-x'-u,\qquad 1-d_{j+1}-u-v.
$$
They are strictly positive at this replacement of a positive extremizer, since each retains at least the mass of its designated positive principal. The two central expressions are used in place of any formula involving an ordinary $d_j$.

Put $L_{\rm w}$ before $H$, taking the words in increasing row order with the indicated cell blocks, the high central block last and the low central block first. Within a component the interactions are ordered relative to one another. Its best weight is the sum of its allocations less the individual deletions. This follows by concatenating optimal subsequences of each block with the main letters. The best weights are
$$
 j-a-v-\xi,\qquad n-j-b'-u+\xi .
$$
An ordered subsequence using both words is confined to $X,Y$ and weighs at most two. At a maximizer (G17) gives $2z\le\sqrt{Le}\le\sqrt{6(n-1)}$, so $T\ge(n-\sqrt{6(n-1)})/2>2$. The replacement thus has retention at most the old $T$ by (G22).

On the three possible cross-component comparisons the products sum to
$$
 x'+(1-x')(1-u)+u=1+x'u .
$$
At $j=1$ the absent first term is zero since $x'=0$. At $j=n-1$ the absent last term is zero since $u=0$. These facts follow from the first and last levels in (G16). Hence the replacement has energy at most the old energy, and at least one. Either a strict increase of the deletion or a strict decrease of the energy would contradict maximality. The replacement is therefore also a maximizer.

Only now redistribute ordinary widths on a common side. Vary two positive widths by opposite small amounts. The main masses remain positive. Both component optima stay fixed and mixed subsequences still weigh at most two. Stationarity of the sum of the ordinary costs forces the quantities $d_i/g_{t_i}$ to agree on that side. A single positive contact already has this property. Thus $d_i=g_{t_i}a/A$ on the left and $d_i=g_{t_i}b'/B$ on the right, with the zero-capacity convention. In particular the quadratic costs $a^2/A$ and $(b')^2/B$ are exact. This two-step argument avoids assuming in advance that proportional widths fit each row.

If $A>0$ then $a>0$ because the counted ordinary comparisons have positive deletions. Slack in $a+v+\xi\ge z+\Delta$ would allow a small decrease in $a$ at fixed $z$, lowering energy and preserving the retention bound. The corresponding argument applies to $B>0$. Thus **both capacity inequalities are active when $A,B>0$**. We will handle a missing ordinary side separately.

For use with the transformed counts write $S=A+B+g_{p+q}$. Since
$$
 \frac{u^2}{g_p}+\frac{v^2}{g_q}+uv
 =\frac{(u+v)^2}2+\frac12\left(\frac{u^2}p+\frac{v^2}q\right)
 \ge\frac{(u+v)^2}{g_{p+q}},
$$
adding the capacity inequalities and using (G24) gives $\mathcal F\le S$. Terms with zero counts are deleted. The inequality is strict if $u\xi>0$. This bound uses the transformed counts, even if the original lifted comparison had more participants. The balancing comparison in Section 8.7, which uses only this bound and the independent lower bounds of Section 2, permits us to take these counts balanced for $k\ge2$. When counts are changed on the boundary of (G24), apply the comparison after reclassification.

### 8.5. Eliminating a positive shift

Return to the even total budget with $j=m$ and $\Delta=0$. For $k\ge2$ the independent lower bound gives $\mathcal F>0$, so $z>0$. In a dense balanced allocation ($r\ge1$) both $A$ and $B$ are at least $m-1\ge9$. If the universal value $L$ is already attained by Section 2, it is unnecessary to exclude further maximizers. Otherwise we show that $\xi>0$ cannot occur in the normalized maximizer.

**No spare letter.** Here $q>0$ and $v>(q-1)\xi$. Put $x'=v+\xi$, so $x'>q\xi$. At fixed $z,u$, with both ordinary constraints active, the cost that depends on $x',\xi$ is
$$
 \frac{(z-x')^2}{A}+\frac{(z-u+\xi)^2}{B}
       +\frac{(x')^2}{g_q}-\xi x'+ux'.
$$
All sufficiently small perturbations of these two variables are feasible in the dense case, using the active equations to adjust $a,b'$. The strict main masses and the positive first low letter were established above. The determinant of half the Hessian is
$$
 \left(\frac1A+\frac1{g_q}\right)\frac1B-\frac14
 \le (1/9+1)/9-1/4<0.
$$
At a stationary point some direction lowers the cost, and at a nonstationary point a first-order descent does so as well.

In the sparse range $r=0$ the only case still requiring an upper bound below $L$ has odd $k\ge3$ and $b=2k$. Indeed the other cases reach $L$ as shown in Section 8.7. Now $q=1$, $p=0$, $u=0$, $A+B=k-1$, and $0<\xi<x'$. We have $B>0$, since $b'\ge z+\xi$. Thus $b'=z+\xi$. If $A=0$, we must have $x'=z$ at a minimum. Otherwise decrease $x'$ at fixed $\xi$, using $2x'-\xi>0$. Stationarity in $\xi$ now requires $B=2+2\xi/x'\in(2,4)$, impossible for the even integer $B=k-1$.

For $A>0$ we have $a=z-x'>0$. The two first derivatives give
$$
 2(z-x')/A=2x'-\xi,\qquad 2(z+\xi)/B=x',\qquad
 B=2A+2+(2-A)\xi/x'.
$$
At $A=1$ this is strictly between four and five. At $A=2$ it gives $B=6$, $z=3x'-\xi$ and $e=z^2/2$. Then $\mathcal F\le8$ by Cauchy–Schwarz, whereas $k=9$ supplies $9-1/9$. At $A\ge3$ one has $B>A+4$ since $\xi/x'<1$ and $(1+1/A)/B-1/4<0$. This rules out all the sparse interior cases without a spare.

**A spare letter.** The sparse case with $b$ odd already has the full value. In the dense case set $\lambda_H=a/A$, $\lambda_L=b'/B$. Both are positive. At fixed $z$ the two active constraints give $a=z-v-\xi$ and $b'=z-u+\xi$. The cost is
$$
 a^2/A+(b')^2/B+u^2/g_p+v^2/g_q+u(v+\xi).
$$
Vary $\xi$ freely in a small interval. Vary $u$ if $p>0$ and $v$ if $q>0$, keeping the corresponding variable fixed at zero otherwise. The derivatives give
$$
 \lambda_H=\lambda_L+u/2,\qquad v=g_q\lambda_L,\qquad
 2\lambda_L=2u/g_p+v+\xi\quad(p>0).
 \tag{C1}
$$
The relation for $v$ follows from its derivative and the first relation when $q>0$ and from $v=0$ when $q=0$. The two capacities must both be active to make this calculation.

For $p=0$ we obtain $2\xi=(B-A-g_q)\lambda_L$. Thus $B-A>g_t$ and the spare construction attains $L$. For $p>0$, subtract the active constraints to obtain
$$
 (B-A)\lambda_L=(A/2-1)u+v+2\xi.
$$
Eliminating both copies of $\xi$ gives
$$
 \boxed{(B-A+g_q-4)\lambda_L
       =(A/2-1-4/g_p)u=(A/2-3-2/p)u.}
 \tag{C2}
$$
Alternatively eliminate only $v+\xi$ to get
$$
 \boxed{(B-A-2)\lambda_L=(A/2-1-2/g_p)u+\xi>0.}
 \tag{C3}
$$
Indeed $A\ge9$ and $g_p\ge1$. Hence $B-A>2>g_t$. Changing the central split to $p=0,q=t$ and using Section 2.6 attains $L$ with the same total budget. The former point has $u\xi>0$, so it is strictly worse.

There is also a direct check from (C2). If $p\ge2$ or $A\ge10$, then $A/2-3-2/p\ge0$ and $B-A\ge4-g_q>2$. Otherwise $p=1$ and $9\le A<10$. Balance forces $r=1$ since $r\ge2$ would give $A\ge9g_2=12$. Thus $t\le2$, $q\le1$, and $0<u/\lambda_L<1$ by (C1). The coefficient in (C2) is at least $-1/2$ and $4-g_q\ge3$, giving $B-A>5/2$.

**An exact check on the coefficient.** Replacing $4/g_p$ by $2/g_p$ on the right in (C2) is false. Take $n=22$, $b=63$, $k=31$, and let $t_i=1$ for $1\le i\le10$ and $i=21$, $t_i=2$ for $11\le i\le20$. Use $p=q=1$ and $\sigma=1$. Then $A=10$, $B=13$, and
$$
 (\lambda_L,\lambda_H,u,v,\xi,z)=\frac1{187}(8,9,2,8,4,102).
$$
Both active equations hold with $a=90/187$, $b'=104/187$. All active widths and main masses are positive. Besides (C1) the point satisfies $(\lambda_H+\lambda_L)(n+2z)=2(1+e)$, the stationarity equation in $z$ for the ratio. The erroneous equation would read $0=4/187$. The correct (C2) has zero on both sides.

For completeness the first smaller even dimension allowed here, $n=20$, has no counterexample of this balanced dense interior type. For $r\ge2$ the ordinary difference is at most $9\delta_r\le3/2$, contrary to (C3). For $r=1$ we have $9\le A,B\le12$ and $p+q\le2$. With $q=0$ and $p=1$ we have $u/\lambda_L<1$ and (C2) gives $B-A>7/2$. With $q=0$ and $p=2$ the right coefficient in (C2) is positive so $B-A>4$. With $p=q=1$, (C1) gives $u/\lambda_L<1/2$ and (C2) forces $B-A>11/4$. This difference is a multiple of $1/3$ and at most three, so $A=9,B=12$. In that case (C2) has zero left side and strictly negative right side. This minimality check concerns these stationary equations only.

The mass data in Appendices D and E give actual words at distinct ranks. With 85 letters the stationary word has $T=115/11$, $E=127/121$, $\mathcal F=24$. With the same number of letters, the spare construction has $p=0$, $q=2$, $\xi=5/132$, $T=1379/132$, $E=1525/1452$, $\mathcal F=73/3$. Their ratios differ by $1/12$. Thus the stationary word detects an error in an elimination step and also demonstrates why a stationary point alone cannot certify the maximum.

### 8.6. The ordinary central quadratic form

For $\xi=0$ put $t=p+q$ as above. In the two central variables $u,v$ the matrix of $u^2/g_p+v^2/g_q+uv$ has diagonal entries $1/g_p,1/g_q$ and off-diagonal entries $1/2$. On its active coordinates it is positive definite. Its inverse is
$$
 Q^{-1}=2\left(\begin{pmatrix}p&0\\0&q\end{pmatrix}
       -\frac1{t+1}\begin{pmatrix}p^2&pq\\pq&q^2\end{pmatrix}\right).
$$
Delete any zero coordinate, including both if $t=0$. Weight the first and second capacities in (G22) by $1-w,1+w$ for $|w|\le1$. Apply Cauchy–Schwarz with a constant coordinate of cost one and coefficient $n$, ordinary coefficients $1-w,1+w$, and central coefficients $(1+w,1-w)$. With $S=A+B+g_t$ this yields
$$
 \begin{aligned}
 \mathcal F
 &\le A(1-w)^2+B(1+w)^2+
       (1+w,1-w)Q^{-1}(1+w,1-w)^\top\\
 &=S-2Dw+\left(S+\frac{8pq}{t+1}\right)w^2,\\
 \mathcal F&\le S-\frac{D^2}{S+8pq/(t+1)}\quad(S>0),
 \qquad D=A-B+\frac{2(q-p)}{t+1}.
 \end{aligned}
 \tag{G25}
$$
The minimizing weight is admissible since $|D|\le S$. For the balanced choices giving (G5) the equality widths are precisely those of Section 2.5. If $S=0$ the bound $\mathcal F\le0$ in Section 8.4 suffices.

### 8.7. Integer choices, the denominator difference and the exceptional small slot

We give the balancing comparison first. It is independent of the stationary calculation and of the assumption of balance in Sections 8.5–8.6. For a normalized optimizer Section 8.4 gives $\mathcal F\le S=\sum_i g_{t_i}$ and $\sum_i t_i\le k$. The bound applies after any reclassification in (G24). For $r\ge1$, losing one slot loses at least $\delta_r$. In a full allocation outside balance the last improving transfer to reach balance costs at least $\delta_r-\delta_{r+1}$ in reverse. Indeed the two balanced outputs of that last transfer are $(r,r)$, $(r,r+1)$ or $(r+1,r+1)$ up to order. The possible gains are $\delta_{r-1}-\delta_r$, $\delta_{r-1}-\delta_{r+1}$ and $\delta_r-\delta_{r+1}$, the last being smallest. Yet Section 2.5 gives
$$
 \boxed{\displaystyle
 L-\mathcal F\le\frac{4}{(r+1)^2(L+2(r-1))}
 <\frac{4}{(r+1)(r+2)(r+3)}=\delta_r-\delta_{r+1}.}
 \tag{G26}
$$
The strict inequality follows from $L\ge19$ and $(r+2)(r+3)/(r+1)=r+4+2/(r+1)$. Thus all the normalized counts are balanced. For $r=0,k\ge2$ losing a slot loses one and unequalizing two unit slots loses at least $2-g_2=2/3$. The constructed deficit is at most $1/k<2/3$. This proves the claim used in Section 8.5. It also shows that an even budget $b=2k$ then has no room for a spare letter.

For a balanced allocation with $t=r$ put $X_0$ equal to the number of larger ordinary counts on the high side. The integer $2X_0-h$ runs by twos from $-c_0$ to $c_0$, where $c_0=\min(h,\ell-1-h)$. For $t=r+1$ the analogous integer $2X_0-h+1$ runs from $-c_1$ to $c_1$ by twos, where $c_1=\min(h-1,\ell-h)$ and this choice requires $h>0$. These ranges follow by giving each side exactly $m-1$ ordinary positions.

The maximum of $|A-B|$ is $c_0\delta_r$ or $c_1\delta_r$ respectively. The corresponding thresholds $g_t/\delta_r$ are $r(r+2)$ and $(r+1)^2$. Since $c_1\le c_0+1$, the second strict test implies the first. This proves (G6) as the spare test. At equality of the threshold the extra mass would be zero. In particular $r=0$, odd $k$ with $1\le k\le\ell-1$ implies $1\le h\le\ell-2$, so if $b$ is odd the spare construction is available.

For the ordinary denominator and numerator one has
$$
 D/\delta_r=
 \begin{cases}
 2X_0-h+(q-p)(r+2),&t=r,\\
 2X_0-h+1+(q-p)(r+1),&t=r+1 .
 \end{cases}
$$
Each expression has the parity of $k$, because $\ell$ is odd. If $k$ is even, $r,h$ have the same parity. Use $t=r$ when $r$ is even and $t=r+1$ otherwise. The central count is even and both the central and the ordinary differences can be zero.

For odd $k$ we detail the minimization of $D^2/M$.

* If $h=0$, $t=r$ is odd and the ordinary difference is zero. Taking $|p-q|=1$ minimizes $|D|$ and maximizes $pq$. This gives $\rho=2/(r+1)$ and $\kappa=2(r-1)$.
* If $r$ is odd and $h>0$, $h$ is even. Take $t=r+1$, $p=q$ and an ordinary difference of one unit $\delta_r$. The odd parity forces at least this difference. The maximal extra denominator is $2(r+1)^2/(r+2)$, larger than $2(r-1)$ for $t=r$.
* If $r$ is even, $h$ is odd. For $t=r$ one obtains $|D|=\delta_r$ and extra denominator $\kappa_0=2r^2/(r+1)$ by splitting $p=q$. For $t=r+1$ the maximal extra denominator is $\kappa_1=2r$, with $|q-p|=1$. An ordinary difference cancelling all but one unit then exists precisely for $c_1\ge r$. The least possible absolute value of such an ordinary integer is $r$, which is even. When $c_1\ge r+2$, the absolute value $r+2$ also gives $|D|=\delta_r$, with the opposite sign of the residual difference. If $c_1<r$, any central imbalance has magnitude at least one and the final difference has magnitude at least $3\delta_r$. It cannot win through the denominator. Indeed $\kappa_1-\kappa_0=2r/(r+1)<2$ and, when this case occurs, $r\ge2$ and $L\ge19$. Hence $(L+\kappa_1)/(L+\kappa_0)<1+2/19<9$.

These choices meet the positivity checks of Section 2.5 for $r\ge1$. In the sparse case we can always use the construction with $t=0$ and the nearest ordinary balance for the ordinary value. This proves (G7), and accounts for every branch of (G5) when $k\ge2$.

For $k=0$ the capacity bound is zero and the deterministic example attains it. At $k=1,b=3$ the spare construction gives one, the full capacity. At $k=1,b=2$ we cannot force all slots to be used. Apply (G22)–(G23) directly with $\Delta=0$. With one ordinary slot there is no central slot or spare and one ordinary side is empty, forcing $z\le0$. With a central slot alone, either $p=1,q=0$, in which case $v=\xi=0$, or $p=0,q=1$, in which case $u=0$ and the second bound gives $z\le-\xi$. With no slot even a separate spare gives $z\le-\xi$. These exhaust the possibilities and $\mathcal F\le0$ follows from $E\ge1$. The two deterministic runs suffice. This proves all of (G4)–(G7) and completes Theorem 1.

## 9. Odd extremal words and their enumeration

### 9.1. The words on the two levels

Let $n=2m+1\ge21$, $b\ge1$, $K=\lfloor(b-1)/2\rfloor$, $S=G_\ell(K)$ and $s_0=m+1$. Choose any balanced allocation of $K$. The data are
$$
 \boxed{\begin{gathered}
 d_i=g_{t_i}/n,\qquad
 c=\tfrac12+\tfrac12\left(\sum_{i=1}^m d_i-\sum_{i=m+1}^{2m}d_i\right),
 \qquad T_*=\tfrac n2-\tfrac S{2n},\\
 H:\ 1,\ldots,s_0\ \text{with share }c\text{ of }s_0,\qquad
 L_{\rm w}:\ s_0,\ldots,n\ \text{with share }1-c\text{ of }s_0.
 \end{gathered}}
 \tag{G27}
$$
Construct each word by Section 2.3, charging a width only to the two allocations of that contact on its own level. In particular, at the central label the two main masses are $c-d_m$ and $1-c-d_{m+1}$. If $t_i>0$ the two letters of every cell have mass $d_i/t_i=2/(n(t_i+1))$. These main letters are the principals.

Conversely (G20)–(G21) force a principal on each side of row $s_0$. Every earlier row is entirely high and every later row entirely low. In the intervals of Section 6.1, equality in (G17) and (G11) forces the indicated cells, in their indicated order. Each full component has optimal weight at most $T$ and their sum is $2T$, so their optima coincide. Equating $m+c-\sum_{i\le m}d_i$ and $m+1-c-\sum_{i>m}d_i$ gives exactly the share in (G27).

There are at least $n+1+2K$ letters. When $b$ is odd this exhausts the budget. When $b$ is even there is at most one more letter. It can only subdivide a principal or one letter in an equal cell into two positive consecutive pieces **within that level's word**. The two pieces need not be neighbors in the full physical shuffle. Indeed the interval decomposition leaves only the blocks of (G12) and the intervening principal blocks, and extra mass in a participating block is excluded by (G11). Conversely such a subdivision preserves each pure component optimum and its internal energy. The physical shuffle still has to pass the next test.

### 9.2. Exact prefix criterion, including a spare subdivision

A shuffle preserves the order within each of the two words. For a physical prefix $P$ use $T(W)$ for the best ordered weight within a subword $W$, retaining the original weights. Put
$$
 \boxed{\begin{aligned}
 U(P)&=T(H\cap P),\qquad V(P)=T_*-T(L_{\rm w}\setminus P),\\
 &\hspace{12mm} U(P)\le V(P)\quad\text{for every prefix }P .
 \end{aligned}}
 \tag{G28}
$$
Here the intersections and complements refer to occurrences, including repeated labels. An optimal high prefix and an optimal remaining low suffix concatenate in label order. Their total is $U(P)+T_*-V(P)$, which proves necessity.

For sufficiency, every subsequence with just a high part followed by a low part is accounted for by this comparison. A transition from low to high must use label $s_0$ at both ends. Before any such selected low letter, $U$ is bounded by $V$ and hence by the total weight of the low prefix. Up to the last low $s_0$, that prefix uses at most the central low share and the first low contact's opposite arm, of total weight at most $1+2/n$. Here $V$ is at most the prefix mass since discarding that prefix from an optimal low subsequence costs at most this mass. Dually, after any selected high $s_0$, the best remaining low weight is at most $T_*-U$, bounded by the remaining high weight, at most $1+2/n$. These estimates also hold inside a subdivision. All selected $s_0$ letters together have weight at most one. Thus any ordered subsequence containing a low-to-high transition has weight at most $3+4/n<T_*$. Since either component realizes $T_*$, (G28) yields $T=T_*$.

All within-level products are fixed. Across levels only the two comparisons incident to $s_0$ can contribute, with total at most $(1-c)+c=1$. Thus $E\le E_*=1+S/n^2$. Since $T_*<n$, the energy is positive. Theorem 1 now forces $E=E_*$ and equality of the ratio. This proves the characterization even for a subdivision within one level.

### 9.3. Strict comparison of principal counts when $b$ is odd

There is now no subdivision. Let $h_P,l_P$ count the high and low principal letters of a physical prefix. Write $a_i=d_i$ and $b_i=d_{m+i}$ for $1\le i\le m$ in this subsection only. We claim that (G28) is equivalent to
$$
 \boxed{\displaystyle
 l_P>h_P\quad\text{for every nonempty proper physical prefix }P.}
 \tag{G29}
$$
The empty and full prefixes have equal counts and satisfy (G28) with equality.

For $1\le h_P=h'\le m$ and $1\le l_P=l'\le m$ the ranges are
$$
 \begin{aligned}
 h'-\sum_{i\le h'}a_i&\le U\le h'-\sum_{i<h'}a_i,\\
 l'-c-\sum_{i\le l'}b_i&\le V\le l'-c-\sum_{i<l'}b_i .
 \end{aligned}
$$
Indeed, at a principal the preceding contacts are complete and the outgoing width has already been subtracted from that principal. Reading some of the outgoing block restores between zero and its width. For $V$ the same bounds follow from the remaining suffix. Its partial initial block can lose at most its full optimal weight, which is one contact width. Equivalently, for a block of $2t$ alternating equal letters an initial or final segment of length $j'$ retains exactly $\lceil j'/2\rceil$ letters when it starts with the larger label in a prefix or ends with the smaller label in a suffix. Pairwise deletion gives the upper bound and choosing one label attains it.

With $r=\lfloor K/\ell\rfloor$ the numbers $na_i,nb_i$ all belong to $\{g_r,g_{r+1}\}$. At $h'=l'$ subtract the upper bound on $V$ from the lower bound on $U$ and substitute (G27). The central pair of terms costs at most $2g_{r+1}$ and the remaining $m-1$ paired differences cost at most $\delta_r$ each. Hence
$$
 2n(U-V)\ge n-(m-1)\delta_r-2g_{r+1}>0.
$$
At $l'=h'+1$ with $1\le h'\le m-1$, the reverse comparison gives
$$
 2n(V-U)\ge n-(m-2)\delta_r-4g_{r+1}>0.
$$
In the latter expansion the two indices $h',h'+1$ contribute the four negative terms $-n(a_i+b_i)$ and all other paired differences have absolute value at most $\delta_r$. Both displayed strict inequalities follow from $\delta_r\le1$, $g_{r+1}<2$ and $m\ge10$. Monotonicity of $V$ in the low prefix gives the remaining interior comparisons.

If $h_P=0$ then $U=0$, and $V>0$ as soon as the first low principal appears. If $l_P=0<h_P$ then $V=0<U$. If $l_P=m+1$ all low letters have appeared and $V=T_*$, while $U<T_*$ until the final high principal appears. If $h_P=m+1$ in a proper prefix then $U=T_*>V$. The strict comparisons use the positive first and last principal masses, each of which a pure optimal subsequence can keep and loses on removal. Both words start and end with a principal. This deals also with $h_P=m,l_P=m+1$ and proves (G29).

### 9.4. Uniqueness, counts and small tests

At the first high letter, (G29) forces two low principals to have appeared. Hence all low $s_0$ letters precede every high letter. By the $m$-th high principal, all low letters have appeared, before any high $s_0$. All labels below $s_0$ determine their own component, as do all labels above $s_0$. The two groups of $s_0$ letters are distinguished by the preceding order constraints. In the separated words each principal is identifiable by mass, since each noncentral principal exceeds $1-4/n$ and each central principal exceeds $1/4-2/n>1/n$, whereas a cell letter weighs at most $1/n$. The ordered sequences of cells then recover the allocation. Thus counting shuffles and summing over allocations counts each positive weighted rank word once. A reflected word is counted on its own merits, with no factor for artificial names of letters, physical distances or choices of tied blocks.

For fixed words take a grid whose coordinates are the low and high prefix lengths. Give the origin weight one. Give a forbidden vertex weight zero and any other vertex the sum of its two predecessors' weights, counting out-of-range predecessors as zero. The two corners and precisely the vertices with $l_P>h_P$ are allowed. The last step distinguishes the two choices, proving the recurrence.

A more efficient count removes the forced initial low principal and final high principal. The remaining high sequence consists of $m$ blocks of lengths $1+2t_i$ for $i\le m$, with the principal first. The remaining low sequence has $m$ blocks of lengths $1+2t_i$ for $i>m$, with the principal last. At every point the number of high blocks begun must be at most the number of low blocks completed. Fix $K=2mr+h$. Use a state $(H_0,L_0,X_0,Y_0,w_0)$ for the numbers of high and low blocks begun, the remaining letters in their current blocks, and the number of larger blocks still to be chosen. Start at $(0,0,0,0,h)$. An unfinished block can supply its next letter. Start a new high block only if $H_0<L_0-\mathbf1_{\{Y_0>0\}}$ and a new low block only if $L_0<m$. At a start choose $\epsilon=0,1$, increment the corresponding block count, leave $2(r+\epsilon)$ letters of that block and subtract $\epsilon$ from $w_0$. Sum over possible steps. Reject $w_0<0$ or $w_0>2m-H_0-L_0$. At $(m,m,0,0,w_0)$ return $\mathbf1_{\{w_0=0\}}$. This is the preceding grid count with the block choices included, since each block is assigned its size precisely once.

At $K=0$ this gives the Catalan number $\operatorname{Cat}_m=\binom{2m}{m}/(m+1)$ by reflecting paths at their first violation. At $K=1$ the count is $2\binom{2m+2}{m-1}$, in agreement with [P]. We include the count argument. Reflecting the two components interchanges the choices of a single larger high or low block, so fix the high side. Remove the two extra letters of its larger block to obtain a Dyck path with $m$ low steps up and $m$ high steps down. If $r_i$ counts the up steps after down step $i$ until the next down step, with $r_0$ the initial run and $r_m=0$, a larger block at high index $i$ permits $\binom{r_i+2}{2}$ interleavings of the two extra letters with that run. Both extra letters have the same principal count as the step just taken. We need the sum for $1\le i\le m$ over all the paths.

The vector $(r_0,\ldots,r_m)$ consists of nonnegative integers of sum $m$. Its increments $r_i-1$ have sum $-1$ and all proper partial sums are nonnegative. In each cyclic orbit of arbitrary vectors with that sum there is exactly one such vector. Start after the first minimum among the partial sums of lengths $0,\ldots,m$. The nonwrapped sums are then nonnegative and the wrapped sums use the strict inequality at every earlier index to absorb the total $-1$. Conversely these inequalities force that first minimum. No vector has a shorter period, since its increment sum is $-1$. Thus the sum including $i=0$ is $[x^m](1-x)^{-m-3}=\binom{2m+2}{m}$. Indeed the marked coordinate has generating function $(1-x)^{-3}$ and every other coordinate has $(1-x)^{-1}$.

For the root term $i=0$ interpret the vector as the numbers of children of the vertices of an ordered rooted tree in preorder. Starting with one open place, each successive vertex replaces a place by $r_i$ new places, so the partial-sum criterion gives the bijection. Marking by $\binom{r_0+2}{2}$ divides the children of the root into three consecutive lists, allowing empty lists. With $x$ counting edges, a list of children with their subtrees has series $C=1/(1-xC)=1+xC^2$, the Catalan series. The excluded sum is therefore $[x^m]C^3=\operatorname{Cat}_{m+2}-\operatorname{Cat}_{m+1}=\binom{2m+2}{m}-\binom{2m+2}{m-1}$. Subtracting and doubling gives the asserted count.

The following are counts of weighted words at distinct ranks. Appendix G implements the general recurrence and also compares it to allocation-by-allocation grids for selected parameters.

| $n$ | $b=1$ | $b=3$ | $b=5$ | $b=7$ | $b=9$ | $b=11$ |
|---:|---:|---:|---:|---:|---:|---:|
| 21 | 16796 | 994840 | 29536412 | 571158924 | 7987007950 | 85331177764 |
| 23 | 58786 | 3922512 | 130832119 | 2848637814 | 45042846904 | 547257672964 |
| 25 | 208012 | 15452320 | 572596730 | 13874180980 | 244939809620 | 3337479303760 |

For even $b\ge2$ the allowance for a subdivision gives continuously many weighted words, for instance by splitting one principal in the concatenated witness and varying its two positive pieces. Formula (G28) still decides the admissibility of any proposed shuffle.

### 9.5. Two cautions about order

Coalescing physical positions requires a new tie expansion. At $b=3$ take the odd witness of Section 2.4 with the single contact at $i=1$. Tie its two inverted small letters. Their new order is ascending, the energy decreases to one and the high optimum increases by $1/n$. The new ratio is strictly below the sharp value. Any tie operation is valid for equality exactly when its re-expanded word passes the classification.

Nor can (G29) be inferred for small $n$ just by ignoring the numerical margins. For $n=5,b=17$ take $t_i=2$ throughout. In units of $1/30$ the two components are
$$
 \begin{aligned}
 H&=(1_{22},2_4,1_4,2_4,1_4,2_{14},3_4,2_4,3_4,2_4,3_7),\\
 L_{\rm w}&=(3_7,4_4,3_4,4_4,3_4,4_{14},5_4,4_4,5_4,4_4,5_{22}).
 \end{aligned}
$$
Take the first six low letters, the first four high letters, the rest of the low word and then the rest of the high word. The strict count condition holds. At the end of the first ten letters $U=1$ and $V=29/30$, so (G28) fails. The two pure optima are $59/30$ and the mixed optimum is $2$, with energy $91/75$. For the latter optimum, the high prefix can supply at most $1$ before the remaining low suffix, whose optimum is $1$. Earlier or later boundaries give no larger sum, and all low $3$ letters precede every high letter while all high $3$ letters follow the low word. This is a counterexample to extending the count test by itself. The same issue occurs at $n=7$, $b=97$, with $t_i=8$ for $1\le i\le6$. Use (G27) with equal central shares and all widths $16/63$. Take the first 18 low letters through the second principal, the first 17 high letters through the first block of cells, the remaining low letters and finally the remaining high letters. Again the strict count test holds, but at that second boundary $U=1$ and $V=3/2-32/63=125/126$. Retention increases from $115/42$ to $173/63$ at energy $179/147$. The maximum is obtained at that boundary by the same prefix and suffix comparison. Appendix H computes both examples directly. These examples concern the count criterion alone and make no assertion about the sharp values in those dimensions.

## 10. Ordered support bounds in six variables

### 10.1. Discrete choices and regions

Fix $n\ge28$ and $c_i\in\mathbb Z_{\ge1}$. The letter $c_i$ now always denotes a support bound. The deterministic witness gives the last hypothesis of Section 5.1. We will use (G16) and Sections 8.1–8.4. We make no assumption of balance or of an even middle at this point.

Use either the original sequence of bounds or its reversal. Choose $1\le j<n$, nonnegative integer ordinary counts $t_i$ for $i\ne j$, nonnegative integers $p,q$, and $\sigma=0,1$. Set $t_j=p+q$, $t_0=t_n=0$ and keep exactly the discrete choices satisfying the following budget tests,
$$
 \boxed{\displaystyle
 1+t_{i-1}+t_i+\sigma\mathbf1_{\{i=j\}}\le c_i
 \quad (1\le i\le n).}
 \tag{G30}
$$
These constraints bound all the discrete counts. Additional feasibility requirements enter the continuous regions. Let $A,B,\Delta$ be as in Section 8.1. Use the six variables $z,a,b',u,v,\xi$ with the following complete list of linear conditions.

1. Impose $-1/2\le z\le n/2-2$ and $a,b',u,v,\xi\ge0$. If $A=0$ impose $a=0$ and if $B=0$ impose $b'=0$. If $p=0$ impose $u=0$ and if $q=0$ impose $v=0$.
2. For $\sigma=0,q=0$ require $\xi=0$. For $\sigma=0,q>0$ require $v\ge(q-1)\xi$. For $\sigma=1$ the nonnegative shift is unrestricted except by the other conditions.
3. Put $x'=v+\xi$ and $y'=u$. At $j=1$ require $x'=0$ and at $j=n-1$ require $u=0$. Impose $a+v+\xi\ge z+\Delta$ and $b'+u-\xi\ge z-\Delta$.
4. For $i<j$ put $d_i=g_{t_i}a/A$ if $A>0$ and $d_i=0$ otherwise. For $i>j$ put $d_i=g_{t_i}b'/B$ if $B>0$ and $d_i=0$ otherwise. Set $d_0=d_n=0$. Require
   $$
   \begin{array}{ll}
    1-d_{i-1}-d_i\ge0 & (i\notin\{j,j+1\}),\\
    1-d_{j-1}-x'-u\ge0,&\\
    1-d_{j+1}-u-v\ge0.&
   \end{array}
   $$
   There is no ordinary $d_j$ in any of these conditions.

The region is a closed bounded rational polytope, possibly empty. Indeed each incident ordinary width and each central allocation is at most one, and $a,b'$ are the respective sums of widths. Define the homogeneous quadratic
$$
 \begin{aligned}
 Q_0(a,b',u,v,\xi)
 &=a^2/A+(b')^2/B+u^2/g_p+\Psi+u(v+\xi),\\
 \Psi&=\begin{cases}
 v^2/g_q,&\sigma=1,\\
 0,&\sigma=0,\ q=0,\\
 (v+\xi)^2/g_q-\xi(v+\xi),&\sigma=0,\ q>0 .
 \end{cases}
 \end{aligned}
$$
Zero-denominator terms have their coordinates fixed to zero and are omitted. The other branch of (G24) is represented by the previous reduction of $q$ and the use of $\sigma=1$. The first low letter of zero mass at the common boundary may also be omitted directly.

### 10.2. Exactness, including faces

In one direction start with a genuine maximizing word. The lower bound $M_0\ge n-1$ and $E\ge1$ imply $n+2z\ge n-1$. The upper bound on $z$ follows from $T>2$ in Section 8.4. The principal blocks supply a permissible $j$ and the nonnegative shift after reflection. A split of a principal across levels does not require a new assumption. Any low principal mass of $X$ is among the low $X$ letters and any high principal mass of $Y$ is counted in $y$. The normalizations (G23)–(G24) and the two-step replacement of Section 8.4 give (G30), the displayed linear conditions and the proportional widths. They preserve the optimum. In particular the normalized cost equals the old residual cost, since a strict decrease at unchanged or smaller $T$ would strictly improve the ratio. This establishes the upper comparison with the largest program value $(n+2z)^2/(4(1+Q_0))$.

Conversely take any point of any listed region. Build the blocks as in Section 8.4 with main masses from condition 4. Use a separate leading low $X_\xi$ precisely when $\sigma=1$ and $\xi>0$. Use the first line of (G24) for a nonempty low block with $\sigma=0$. Its first $Y$ has nonnegative mass by condition 2. All remaining cell masses and main masses are nonnegative, and the allocations sum to one per label. Discard every zero letter. A zero main mass causes no problem. Successive blocks are still ordered relative to each other, including two contacts on either side of the same missing main letter. Their individual optima concatenate. An empty block has zero deletion. The prescribed counts are upper bounds, so unused cells and empty spare letters are harmless.

The cross products give $1+u(v+\xi)$ by the endpoint constraints. Hence $E=1+Q_0$. The two pure optima are at most $n/2-z$ by the two capacity inequalities. A mixed subsequence weighs at most two, also at most $n/2-z$. Thus the constructed ratio is at least the program value. Undo the reflection if used and pad to exact desired sizes if necessary. This proves the reverse comparison without requiring both capacity inequalities to be tight on every face. The family has a nonempty member, also seen directly by taking the middle deterministic runs and $z=0$ for even $n$ or $z=-1/2$ for odd $n$.

### 10.3. Rational quadratic programs and finite solution

Set $\tau=1/(n+2z)$ and multiply all the affine inequalities by $\tau$. Use
$$
 \widehat z=(1-n\tau)/2,\qquad
 (\widehat a,\widehat b,\widehat u,\widehat v,\widehat\xi)
 =\tau(a,b',u,v,\xi),\qquad
 \frac1{2n-4}\le\tau\le\frac1{n-1}.
$$
Here $\widehat z$ is eliminated. Write $\theta=(\tau,\widehat a,\widehat b,\widehat u,\widehat v,\widehat\xi)$ and let $\mathcal P$ range over the nonempty transformed polytopes with their respective costs $Q_{0,\mathcal P}$. Homogeneity gives
$$
 \boxed{\displaystyle
 C(\mathbf c)=
 \frac{1}{4\displaystyle\min_{\mathcal P}\min_{\theta\in\mathcal P}
 \left\{\tau^2+Q_{0,\mathcal P}(\widehat a,\widehat b,\widehat u,\widehat v,\widehat\xi)\right\}} .}
 \tag{G31}
$$
The denominator is positive because $\tau$ is bounded below by a positive number and $Q_0$ is nonnegative on its region by construction. There is no need for global convexity of the quadratic.

For each nonempty face, including the whole polytope and every vertex, compute a rational basis of the direction space of its affine hull. Impose vanishing of the derivative in each basis direction. These are rational linear equations. Retain a rational point whenever the system intersects the closed face. Rational linear elimination suffices, including lower-dimensional intersections. A minimum in the relative interior of its smallest face satisfies these equations. If two points of a face solve its system, the derivative of the quadratic along their joining segment is affine and zero at both ends. The values therefore agree. This also covers a constant face and a zero-dimensional face. Evaluating one point per consistent system gives the exact minimum. Inverting the positive scaling and constructing the word gives rational masses. This proves Theorem 3.

### 10.4. A false relaxation

Nonnegative deletion coordinates are essential independently of the main-mass tests. Take $n=28$, $j=14$, no left ordinary contacts and one cell at each of the thirteen right ordinary positions. Use $p=1,q=0,\sigma=1$ and the support bounds in (G30) at equality, for 29 extra atoms. If one drops $u\ge0$ the data
$$
 z=\xi=9/28,\quad u=-3/56,\quad a=v=0,\quad b'=39/56
$$
satisfy the other displayed linear tests. Both capacities are tight, each right width is $3/56$, and the main masses are between zero and one. But $Q_0=9/392$ and the relaxed ratio is $401/2$. The unrestricted total budget has value $399/2$ by (G4). Thus the negative coordinate produces an impossible purported witness. Appendix F checks the arithmetic.

## 11. Which restrictions on individual labels matter?

### 11.1. Odd chains with a freely placed small pattern

Let $n=2m+1\ge23$ and let the multiset of support sizes have sum $n+b$ with $1\le b\le n$. The assignment of these sizes to the labels is free. It is equivalent to prescribe the multiplicities above one, as in [S], and fill the other labels with singletons. By padding, upper bounds with these sizes and exact sizes have the same maximum when we optimize over their permutations. Let $S_U$ be the largest $\sum_i g_{t_i}$ over permutations and nonnegative integer counts with $t_0=t_n=0$ and $1+t_{i-1}+t_i\le c_i$ after permutation. Let $S$ impose one more slot in the middle. Then
$$
 \boxed{\begin{aligned}
 4\max_{\pi}C(c_{\pi(1)},\ldots,c_{\pi(n)})-n^2
 &= S,\\
 S&=\max_{\pi,t}\left\{\sum_{i=1}^{n-1} g_{t_i}:
 1+t_{i-1}+t_i+\mathbf1_{\{i=m+1\}}\le c_{\pi(i)}
 \text{ for all }i\right\}.
 \end{aligned}}
 \tag{G32}
$$
In the maximum on the second line the counts are nonnegative integers and $t_0=t_n=0$.

To compare the capacities, append the zero closing edge $t_n$ and view the labels cyclically only for the purpose of choosing an order. If some edge count is positive then there is a zero edge whose translate by $m$ is positive. Otherwise the translate of every zero is zero, and $\gcd(m,2m+1)=1$ would force all entries to vanish. Rotate that zero edge to the closing position, moving the bounds with the labels. Now $t_m>0$. Reducing $t_m$ by one frees the middle slot, losing at most one in the sum. If there were no positive edge we could place any available extra slot in the middle directly. Thus $S\ge S_U-1$. This argument uses the freedom of permutation.

Counting gives $S\le S_U\le\lfloor b/2\rfloor\le m$. Section 2.4 therefore realizes $S$ with positive main masses, and the balanced two-run witness with a split middle row realizes at least zero excess. Use the second row of Section 5.1 with $L=S_U$ and (G18). In (G19) the coarse bound $2A-L\le m$ suffices for $\Delta\ge1$ by the calculation of Section 6.3. For $\Delta=1/2$ and a positive boundary contact, $2A-L\le L-2$ because that contact consumes at least one unit of capacity. With $\lambda=1/5$ the deficit is at least
$$
 0.4(n-8.8-m+2)-0.04(m+1)\ge1.6 .
$$
If there is no boundary contact use $\varepsilon=0$ and $2A-L\le m$, which gives an even larger deficit. Both contradict the independently realized $S$. Thus the maximizer splits its middle principal row. Counting now imposes exactly the additional slot of (G32), and (G17) finishes the upper bound. No fixed ordering of a given multiset is asserted to realize this value.

### 11.2. A prescribed run of binary labels in an even chain

Take $n=2m\ge20$ and $1\le K\le\lfloor(m+1)/2\rfloor$. Give exactly the $2K$ consecutive labels $m,m+1,\ldots,m+2K-1$ support size two. All other labels have size one. In this subsection put $B=K-1$. For this specified placement the answer is
$$
 \boxed{\displaystyle
 4C(\mathbf c)-n^2=
 \begin{cases}
 4B/(B+1),&0\le B\le2,\\
 16/5,&B=3,\\
 B,&B\ge4 .
 \end{cases}}
 \tag{G33}
$$

We give the lower bound first. If $B=0$ take the deterministic two runs and pad. Otherwise denote the claimed excess by $f$, put $z=f/(2n)$ and choose
$$
 x=z,\qquad y=z\min(1,\max(0,2-B/2)),\qquad d=(2z-y)/B .
$$
Use a high word consisting of the first $m-1$ full labels in order followed by $X_{1-x}$, where $X=m$ and $Y=m+1$. Start the low word with $Y_y,X_x,Y_{1-y}$. After it insert the $B$ disjoint one-cell interactions of width $d$ at $m+2,m+4,\ldots,m+2B$, using full allocations as in Section 2.3, then any remaining unit letters. The last right endpoint is $m+2B+1=m+2K-1\le n$. Here $x\le B/(2n)+1/n<1$ and $d\le f/(nB)\le2/n$. If $y=0$ omit the zero letter and pad $Y$ by consecutive subdivision.

Concatenate low before high. The two pure optima are $m-x$ and $m+x-y-Bd$, both $m-z$. A mixed subsequence uses only $X$. The two cross products sum to $x+(1-x)=1$. The additional energy is $xy+Bd^2=4z^2/f$ by the choices above. Thus the ratio has excess $f$, in particular at least $B$.

For the proof of the upper bound use $L=K$ in the first row of Section 5.1, justified by this very witness since $K-1=B$. The comparison yielding (G20) applies with the same independent bound here. It uses only the deficit at most one and the count budget $k=K\le\ell$. This explains how this fixed placement can be treated even when $20\le n<28$.

Suppose the optimal excess exceeds $B$. Each row has a principal, each binary label has at most one other atom, and only the binary run can carry contacts. The positive lifted contacts form a matching with one unit of capacity each. By (G17) there must be $K$ of them. They constitute the unique perfect matching of that path, starting at $m$. Every spare letter is used, so no principal is divided between the levels. The principal boundary is at $X,Y$, all comparisons of the matching after the first are low, and $z>0$.

Keeping just the high mass of the first $m$ labels gives $x\ge z$, where $x$ is the low mass of $X$. Thus the second letter of $X$ is low. If the second letter of $Y$ is high, of mass $y$, there is no central inversion within either level, since both principals lie in their required order against their neighbors. The high capacity gives $x-y\ge z$. The other $B$ contacts on the low level must then lose at least $z+x-y\ge2z$. This gives $e\ge4z^2/B$ for $B>0$, so the excess is at most $B$. For $B=0$ the required loss is impossible.

Otherwise the second letter of $Y$ is low, of mass $y$, and precedes the low $X$ in its level. The central cost is $xy$ and the low central deletion is $\min(x,y)$. The remaining low deletion must total at least $z+x-\min(x,y)>0$. This excludes $B=0$ and proves
$$
 \boxed{\displaystyle
 e\ge xy+\frac{(z+x-\min(x,y))^2}{B}
 \ge z^2\min_{0\le t\le1}\left(t+\frac{(2-t)^2}{B}\right).}
 \tag{G34}
$$
For the last inequality, $y\ge z$ gives at least $z^2+z^2/B$, the value at $t=1$. For $y\le z$ the right side of the first inequality is minimized over $x\ge z$ at $x=z$. Take $t=y/z$. The quadratic minimum occurs at the projection of $2-B/2$ onto $[0,1]$. A bound $e\ge C_0 z^2$ implies $\mathcal F\le4/C_0$ by Cauchy–Schwarz. Substitution gives (G33), including the separate zero case. At $B=3$ the unique local minimizer is $y=z/2$. The resulting excess $16/5$ exceeds $B$ and the equal-arm value $4B/(B+1)=3$. This is a concrete obstruction to a rule requiring equal interacting masses in every fixed placement.

### 11.3. Saturating capacity without a split principal

Let $n=2m+1\ge23$. Consider words satisfying (G16) and saturating the first inequality of (G17), that is, $\mathcal F=S_0$. Suppose no label has principal letters on both levels. The following is a necessary threshold **for this saturation condition**,
$$
 \boxed{\displaystyle \sum_i t_i\ge n(m+1),\qquad b\ge2n(m+1).}
 \tag{G35}
$$
The budget needed to optimize over an arbitrary ordered list of support restrictions is a separate question.

Reflect so that the high principal segment has $a_0\ge m+1$ rows. Include its outgoing edge when computing $S_H=\sum_{i\le a_0} g_{t_i}$, with a missing terminal term zero. At equality every gap has exactly the participating mass $d_i=g_{t_i}/n$ on either side, by (G11). All the off-level mass of the last high principal row belongs to its outgoing arm, since this row has no low principal. Thus $T\ge a_0-S_H/n$. Substitution of $T=n/2-S_0/(2n)$ gives $2S_H\ge2n(a_0-n/2)+S_0$. Since $S_0\ge S_H$, this requires $S_H\ge2n(a_0-n/2)$. A majority by at least $3/2$ would require $S_H\ge3n$, impossible since $S_H<2n$. Hence $a_0=m+1$ and $S_H\ge n$. The function $g(x)=2x/(x+1)$ is increasing and concave on $[0,\infty)$. Jensen's inequality yields
$$
 n\le (m+1)g\left(\frac{\sum_{i\le m+1}t_i}{m+1}\right),
$$
which is (G35), with the atom count from disjoint participation.

The threshold is attainable. Use $t_i=n$ for $1\le i\le m+1$ and zero elsewhere. Write $d=g_n/n=1/(m+1)$. Put the first $m$ contacts in $H$ on labels $1,\ldots,m+1$, with high allocation $1-d$ at $m+1$ and all others one. Put the last contact first in $L_{\rm w}$, using all the low mass $d$ of label $m+1$ and an arm $d$ of label $m+2$. Follow it by the remaining mass of $m+2$ and the later unit letters. Use Section 2.3 in both words, omitting the zero main low letter of $m+1$. The main high mass at $m+1$ is $1-2d>0$. Concatenate the low word before the high one.

Both pure optima equal $m$, since the high loss is $md$ from $m+1-d$ and the low loss is $d$ from $m+d$. A mixed subsequence can use only label $m+1$. The cross energy is one. There is a descent on every full path since the first label is high and the last low. Each high letter has a prefix without descents by using earlier high principals. Each low letter has a prefix with one descent, using a high predecessor at the transition and low principals for later rows. Thus these really are the lifted levels. Every low occurrence of $m+1$ participates in the low contact and none is principal. Consequently
$$
 \boxed{\displaystyle
 T=m,\qquad E=1+\frac1n,\qquad
 \mathcal F=S_0=(m+1)g_n=n,\qquad b=2n(m+1).}
 \tag{G36}
$$
There are only $m+2$ nonpoint rows. For the multiset of sizes of this example, any permutation has at most $m+1$ adjacent contacts between nonpoint rows. The example supplies the second structural hypothesis in Section 5.1 for its own fixed order and for the optimization over all permutations. Applying (G17) at those maxima and Jensen with at most $n(m+1)$ slots gives the same bound $n$ on the excess. This explains the sharpness for that pattern. It makes no assertion that (G36) attains the unrestricted total-budget value of (G2).

## 12. Scope, companion drafts and reproducibility

### 12.1. Scope

Theorem 1 treats all finite total budgets for chain lengths $n\ge20$. The lower bounds on chain length in Section 5 are sufficient for the respective arguments. This manuscript does not settle shorter chains at general budgets, assert the optimality of those thresholds, classify every even extremal word, or extend the six-variable result to arbitrary ordered bounds below $n=28$. Section 11 explains the stronger independent lower bounds that permit some specified patterns below that threshold. The count in Section 9 concerns positive-energy weighted words at distinct ranks. Neither choices of real coordinates nor ties prior to expansion are counted.

The companion manuscripts use the same strict adjacent energy and closed retention convention.

* [F] *Sharp constants for ordered trimming with a finite budget of labelled atoms*. Audited English research draft, 24 December 2026. The original large-budget formula, rational attainment and the cases of zero to two extra atoms.
* [P] *The sharp ordered trimming inequality with three extra atoms and the classification of extremal words*. Audited English research draft, 24 December 2026. The first budget giving a strict excess over the baseline.
* [Q] *Sharp ordered trimming with four extra atoms and the constants for all five split patterns*. Audited English research draft, 24 December 2026. The minimum-descent representation and four-atom patterns.
* [S] *Sharp ordered trimming with five extra atoms and the classification of odd extremal words*. Audited English research draft, 24 December 2026. Lifted order, sharp five-atom bounds and the odd prefix condition.

### 12.2. Status of the computations

The sign certificate in Section 5.3 is part of the proof. Either Appendix A or Appendix B suffices for its finite arithmetic. The 781-byte forward-difference certificate in Appendix B was executed during the independent mathematical audit. Appendix A checks the signs by a different integer calculation. Appendices C–H provide supplementary tests. In particular the finite parameter checks in Appendix H prove no upper bound for arbitrary inputs. The five programs in A and C–F were run in the author's adversarial checks. G and H give additional checks for this English version. An independent audit of the complete English manuscript verified all 336 coefficients by direct polynomial multiplication and reproduced the recorded outputs of all eight programs byte for byte. The corrected mathematical argument has passed independent written review.

Each Python block below is a complete standalone program. Use Python 3.13 with assertions enabled and only the standard library. For example, feed a single block to `python3 -I -B -S` on standard input. The digest covers exactly the UTF-8 source between the fences, including the LF after its final line. No output or fence belongs to that digest. Integers and rational numbers suffice in every check. The printed values follow each block.

## Appendix A. Coefficient certificate by integer packing

The variables in the code named $B,Y,U$ are the packing base, its seventh power and $1+Y$. Each output line gives the threshold, descent count, minimum coefficient, sum of coefficients, minimum in the highest $Y$ degree and a weighted checksum in increasing order of $i+7j'$. The digit proof and the coefficient norm bound are in Section 5.3.

Source length 453 bytes, 17 LF. SHA-256 `5d5d73c05ca5ecc76ce824a92e3e815c2c4d8bc2a0fb593aa14f75f9a57ebd93`.

```python
B=1<<64
Y=B**7
U=1+Y
for a in (20,23,28):
    n=a+B
    L=2*(n-1)*Y
    W={20:(n*n-1)*U+L,23:n*n*U,28:(n-1)**2*U}[a]
    for j in range(4):
        A=(j+1)*W-8*n*U
        F=(A*A-4*W*L)*((j+1)*W+16*U)-U*(2*W*(j*(n-2)+1)+4*A)**2
        t=[]
        for i in range(28):
            F,r=divmod(F,B)
            assert 0<r<10**13
            t.append(r)
        assert F==0
        print(a,j,min(t),sum(t),min(t[21:]),sum((i+1)*q for i,q in enumerate(t)))
```

Expected output

```text
20 0 1 149672960 1 1445074048
20 1 4 292515840 4 3566973952
20 2 11 2724024320 11 34805446016
20 3 28 12116326400 28 152333117440
23 0 1 389578752 1 3740688384
23 1 4 754089984 4 7320330240
23 2 11 5280399360 11 59878957056
23 3 28 23141449728 28 269198647296
28 0 1 1274068992 1 13042634752
28 1 4 2102575104 4 21173526528
28 2 11 11703451648 11 132305309696
28 3 28 53207433216 28 617398018048
```

## Appendix B. Coefficient certificate by forward differences

For a polynomial $f$ of degree at most $d$, the coefficient of $x(x-1)\cdots(x-i+1)$ in the Newton expansion is $\Delta^i f(0)/i!$. Indeed these falling factorials give a triangular interpolation basis on $0,\ldots,d$, and a forward difference lowers the degree of each by one with multiplier its old degree. For integral monomial coefficients the divisions are exact, as also tested in the program. Expand first in $Y$, then in $X=n-n_0$. The output gives $n_0,j$, the coefficient count, minimum, sum and the four coefficients at $X=0$ in increasing degree of $Y$. The routine covers the three hypotheses of Section 5.1.

Source length 781 bytes, 23 LF. SHA-256 `6673221181d2a6806a3e4c9dc51d95bc4fbd8c4ae2c6cfa41276d16fed126f9b`.

```python
from math import comb
def coeff(f,d):
    v=[f(i) for i in range(d+1)]
    out=[0]*(d+1)
    basis=[1]; fac=1
    for i in range(d+1):
        assert v[0]%fac==0
        for j,a in enumerate(basis):out[j]+=a*(v[0]//fac)
        v=[b-a for a,b in zip(v,v[1:])]
        basis=[a-i*b for a,b in zip([0]+basis,basis+[0])]
        fac*=i+1
    return out
def test(n,y,j,mode):
    u=1+y
    L=2*(n-1)*y
    M=(n-1)**2*u if mode<0 else n*n*u+mode*(L-u)
    A=(j+1)*M-8*n*u
    return (A*A-4*M*L)*((j+1)*M+16*u)-u*(2*M*(j*(n-2)+1)+4*A)**2
for n0,r in [(20,1),(23,0),(28,-1)]:
    for j in range(4):
        c=[a for i in range(4) for a in coeff(lambda x:coeff(lambda y:test(n0+x,y,j,r),3)[i],6)]
        assert min(c)>0
        print(n0,j,len(c),min(c),sum(c),[c[i*7] for i in range(4)])
```

Expected output

```text
20 0 28 1 149672960 [20628699, 45626011, 25901769, 739841]
20 1 28 4 292515840 [17548020, 51222252, 49505868, 15831636]
20 2 28 11 2724024320 [170484321, 627182609, 761030123, 305154915]
20 3 28 28 12116326400 [860564796, 3025782148, 3532013892, 1369430396]
23 0 28 1 389578752 [58924781, 126032663, 75290983, 8183101]
23 1 28 4 754089984 [103662840, 210994824, 111001128, 3669144]
23 2 28 11 5280399360 [543536391, 1481363461, 1332117749, 394290679]
23 3 28 28 23141449728 [2266760768, 6601784576, 6403286848, 2068263040]
28 0 28 1 1274068992 [177897141, 416380743, 299070063, 60586461]
28 1 28 4 2102575104 [281875140, 613523484, 381421548, 49773204]
28 2 28 11 11703451648 [1242536031, 3380714901, 3033821709, 895642839]
28 3 28 28 53207433216 [5384402748, 15691523796, 15229839348, 4922718300]
```

## Appendix C. Truncation and reconstruction of the low comparison

Use $q=1,\ldots,5$, low $X$ masses in $\{1,2,3\}$ and intervening $Y$ piles in $\{0,1,2\}$, the first pile positive. Test every integer shift from zero through the available surplus. The actual deletion is found by all cuts after an $X$ and the cut at the beginning. In the reconstruction, $k$ is the scaling denominator and $R$ is $2k$ times the predicted minimum cost. In the second branch the initial zero $Y$ encodes the spare $X$. The six outputs count all inputs, negative and zero values of $v-(q-1)\xi$ separately, positive shifts, shifts equal to the full surplus, and equality of the input cost with the lower bound.

Source length 1206 bytes, 36 LF. SHA-256 `afe8ae20196499df527be7bc890210e119ad42899ea44dde7b5a53ae0dbe1a00`.

```python
from itertools import product
from itertools import accumulate
n=[0]*6
for q in range(1,6):
    for a in product((1,2,3),repeat=q):
        x=sum(a)
        A=list(accumulate(a))
        for b in product((0,1,2),repeat=q):
            if not b[0]:continue
            B=list(accumulate(b))
            v=min([x]+[x-s+t for s,t in zip(A,B)])
            P=sum(s*t for s,t in zip(a,B))
            for xi in range(x-v+1):
                r=v-(q-1)*xi
                if r<=0:
                    k=q-1
                    assert k>0
                    R=(k+1)*v*v
                    X=[k*xi]+[v]*k
                    Y=[0]+[v]*k
                else:
                    k=q
                    R=(k+1)*(v+xi)**2-2*k*xi*(v+xi)
                    X=[v+xi]*k
                    Y=[r]+[v+xi]*(k-1)
                assert 2*k*P>=R
                assert sum(X)==k*(v+xi) and sum(Y)==k*v
                assert 2*sum(d*t for d,t in zip(X,accumulate(Y)))==k*R
                assert min(sum(X[i:])+sum(Y[:i]) for i in range(q+1))==k*v
                n[0]+=1
                n[1]+=r<0
                n[2]+=r==0
                n[3]+=xi>0
                n[4]+=xi==x-v
                n[5]+=2*k*P==R
print(n)
```

Expected output

```text
[245955, 161579, 10201, 201669, 44286, 17]
```

## Appendix D. A stationary point detecting the incorrect elimination

The arguments $l,h,x$ represent $\lambda_L,\lambda_H,\xi$. The first four outputs are $a,b',e,\mathcal F$. The last two are the unequal sides of the false version of (C2) with $2/g_p$ in place of $4/g_p$. The correct identities (C2)–(C3) are checked by assertions.

Source length 500 bytes, 12 LF. SHA-256 `dae8c80491cfb39acf98ed23a505dab29aff546bc56fe70000bdec37d5b42e94`.

```python
from fractions import Fraction as Q
def g(k):return Q(2*k,k+1)
def stat(n,A,B,p,q,l,h,u,v,x,z):
    a=A*h; b=B*l
    e=a*h+b*l+u*u/g(p)+v*v/g(q)+(v+x)*u
    assert a+v+x==b+u-x==z and x>0
    assert 2*(h-l)==u and 2*l==2*u/g(p)+v+x and v==g(q)*l
    assert (h+l)*(n+2*z)==2*(1+e)
    assert (B-A-2)*l==(Q(A,2)-1-2/g(p))*u+x
    assert (B-A+g(q)-4)*l==(Q(A,2)-1-4/g(p))*u
    print(a,b,e,(n+2*z)**2/(1+e)-n*n,(B-A+g(q)-4)*l,(Q(A,2)-1-2/g(p))*u)
stat(22,10,13,1,1,*(Q(i,187) for i in [8,9,2,8,4,102]))
```

Expected output

```text
90/187 104/187 6/121 24 0 4/187
```

## Appendix E. Two actual words with 85 letters

In each call $H$ is the common mass denominator, $L$ the numerator of the spare mass. Each dictionary maps a contact to its cell count and the numerator of one cell letter. For retention the array after row $i$ gives the best ordered weight at each physical prefix using labels at most $i$. Either use no label $i$ or extend the previous prefix at the same row by its current label-$i$ weight, zero if the letter differs. This gives the maximum over all ordered subsequences by induction. A separate double sum computes the strict neighboring cost. Each line gives the number of letters, $T,E,\mathcal F$.

Source length 1263 bytes, 36 LF. SHA-256 `89434b99eace9687a61048e9875fc60bc699aeb4bfa2f3fc3aca3168f0224814`.

```python
from fractions import Fraction as Q
def calc(A,B,H,L):
    def part(s,t,pr,pairs,extra):
        w=list(extra)
        for i in range(s,t+1):
            if pr[i]:w.append((i,pr[i]))
            if i in pairs:
                k,z=pairs[i];w.extend([(i+1,z),(i,z)]*k)
        return w
    ph={i:H for i in range(1,12)}
    pl={i:H for i in range(12,23)}
    for i,(k,z) in A.items():
        ph[i]-=k*z
        if i<11:ph[i+1]-=k*z
        else:pl[12]-=k*z
    for i,(k,z) in B.items():
        pl[i+1]-=k*z
        if i>11:pl[i]-=k*z
        else:ph[11]-=k*z
    ph[11]-=L
    pl[11]=0
    w=part(11,22,pl,B,[(11,L)])+part(1,11,ph,A,[])
    assert len(w)==85 and min(z for i,z in w)>0
    assert all(sum(z for i,z in w if i==j)==H for j in range(1,23))
    E=sum(x*y for j,(r,x) in enumerate(w) for s,y in w[:j] if s==r+1)
    f=[0]*(len(w)+1)
    for i in range(1,23):
        g=[0]
        for j,(r,x) in enumerate(w,1):g.append(max(f[j],g[-1]+x*(r==i)))
        f=g
    T=f[-1]
    print(len(w),Q(T,H),Q(E,H*H),Q(4*(22*H-T)**2,E)-22**2)
calc({**dict.fromkeys(range(1,11),(1,27)),11:(1,6)},
     {11:(1,24),**dict.fromkeys(range(12,21),(2,16)),21:(1,24)},561,12)
calc(dict.fromkeys(range(1,11),(1,6)),
     {**dict.fromkeys(range(11,21),(2,4)),21:(1,6)},132,5)
```

Expected output

```text
85 115/11 127/121 24
85 1379/132 1525/1452 73/3
```

## Appendix F. A signed relaxation that exceeds a universal upper bound

Here $x=\xi$ and $u$ is deliberately negative. The output gives $z,u,b'$, the common ordinary width, the erroneous excess energy, the relaxed ratio and the valid unrestricted bound. It tests the constraints in Section 10. A negative deletion cannot come from a probability law.

Source length 252 bytes, 12 LF. SHA-256 `0c16fb414acfcabefb46999f86bf6d192d4c91858ac9e1ed550f0f904809f1b7`.

```python
from fractions import Fraction as Q
n=28
z=x=Q(9,n)
u=-x/6
a=v=0
b=2*x-u
d=b/13
assert a+v+x==b+u-x==z
assert 0<=1-x-u<=1 and 0<=1-d-u<=1 and 0<1-2*d<1
e=b*b/13+u*u+x*u
assert (n+2*z)**2/(1+e)==n*n+18
print(z,u,b,d,e,(n+2*z)**2/(4*(1+e)), Q(n*n+14,4))
```

Expected output

```text
9/28 -3/56 39/56 3/56 9/392 401/2 399/2
```

## Appendix G. Counting the odd equality words

The grid routine removes the forced first low and final high letters, records how many high blocks have begun and how many low blocks have finished, and sums over placements of the larger counts. The second routine implements the state recurrence of Section 9.4. Its first three lines give $n$, the list for $K=0,\ldots,5$ and the count for $K=2m$ with one cell per contact. The last line gives the numbers of parameter triples and individual allocations in the comparisons with the grid routine. The count table in Section 9.4 is obtained by the recurrence, with the listed grid comparisons as additional checks.

Source length 1404 bytes, 48 LF. SHA-256 `1080fda3257091717f05d1a3afcaff1d2d3b4de65e3ef5013c01f58b895435ca`.

```python
from itertools import combinations
def eqwords(m,r,h):
    n=2*m+1
    ans=cases=0
    for S in combinations(range(2*m),h):
        a=[r+(i in S) for i in range(m)]
        b=[r+(i in S) for i in range(m,2*m)]
        x=[];y=[]
        for i in range(m):
            x+=[i+1]*(1+2*a[i])
            y+=[i]* (2*b[i])+[i+1]
        v=[1]*(len(y)+1)
        for d in x:
            v[0]=0
            for j,u in enumerate(y,1):
                v[j]=(v[j-1]+v[j]) if d<=u else 0
        ans+=v[-1]
        cases+=1
    return ans,cases
def rec(m,r,h):
    from functools import lru_cache
    @lru_cache(None)
    def f(H,L,X,Y,w):
        if w<0 or w>2*m-H-L:return 0
        if H==L==m and X==Y==0:return int(w==0)
        ans=0
        if X:ans+=f(H,L,X-1,Y,w)
        elif H<L-(Y!=0):
            for v in (0,1):ans+=f(H+1,L,2*(r+v),Y,w-v)
        if Y:ans+=f(H,L,X,Y-1,w)
        elif L<m:
            for v in (0,1):ans+=f(H,L+1,X,2*(r+v),w-v)
        return ans
    return f(0,0,0,0,h)
from math import comb
for m in (10,11,12):
    w=[rec(m,0,h) for h in range(6)]
    assert w[0]==comb(2*m,m)//(m+1)
    assert w[1]==2*comb(2*m+2,m-1)
    print(2*m+1,w,rec(m,1,0))
cases=allocations=0
for m in (10,11,12):
    for r,h in ((0,0),(0,1),(0,2),(1,0),(1,1),(2,0)):
        x,y=eqwords(m,r,h)
        assert y==comb(2*m,h) and x==rec(m,r,h)
        cases+=1
        allocations+=y
print(cases,allocations)
```

Expected output

```text
21 [16796, 994840, 29536412, 571158924, 7987007950, 85331177764] 442293253888592
23 [58786, 3922512, 130832119, 2848637814, 45042846904, 547257672964] 24457749066666142
25 [208012, 15452320, 572596730, 13874180980, 244939809620, 3337479303760] 1370114821790970340
18 838
```

## Appendix H. Testing the closed even formula and the smaller prefix examples

For each $n$ in $\{20,22,24,26,28,60\}$, $0\le r\le4$ and every remainder, the program enumerates possible ordinary side counts, central counts and central splits. It compares (G5) with (G7) and checks the strict spare criterion (G6). It then builds the ordinary witness and the spare witness when available, reusing the ordinary witness at the odd budget otherwise. It sums inversion products and computes the maximum ordered subsequence weight directly, replacing fractions by integer weights on a common denominator. The first line gives the number of parameter triples, the number admitting a strict spare construction, and the number of budget checks. The final four lines give the word length, retention and energy for both orders at five labels and then at seven labels in Section 9.5.

Source length 3070 bytes, 103 LF. SHA-256 `f6d14946430fc6c1bf2dca5f2b048f2bbe7b2676107be4c47d5a4434fa7411cc`.

```python
from fractions import Fraction as Q
from math import lcm

def g(t):
    return Q(2*t,t+1)

def scan(n,word):
    assert all(1<=i<=n and x>=0 for i,x in word)
    word=[(i,x) for i,x in word if x]
    den=lcm(*(Q(x).denominator for i,x in word))
    w=[0]*(n+2)
    t=[0]*(n+1)
    cost=0
    for i,a in word:
        y=int(den*a)
        assert y>0 and y==den*a
        cost+=y*w[i+1]
        t[i]=max(t[:i+1])+y
        w[i]+=y
    assert w[1:-1]==[den]*n
    return len(word),Q(max(t),den),Q(cost,den**2)

def cells(i,k,a):
    assert k or a==0
    return [(i+1,a/k),(i,a/k)]*k if k else []

def even(n,r,h):
    m=n//2
    l=n-1
    k=l*r+h
    L=l*g(r)+h*(g(r+1)-g(r))
    best=spare=None
    for t in (r,r+1):
        for X in range(m):
            Y=h-(t-r)-X
            if not 0<=Y<m:
                continue
            A=(m-1-X)*g(r)+X*g(r+1)
            B=(m-1-Y)*g(r)+Y*g(r+1)
            rows=[0]+[r+1]*X+[r]*(m-1-X)+[t]+[r+1]*Y+[r]*(m-1-Y)+[0]
            if B>A+g(t):
                spare=(L,rows,0,Q(0),(B-A-g(t))/(2*n))
            for p in range(t+1):
                q=t-p
                D=A-B+Q(2*(q-p),t+1)
                M=L+Q(8*p*q,t+1)
                w=D/M if M else Q(0)
                F=L-D*w
                if best is None or F>best[0]:
                    best=(F,rows,p,w,Q(0))
    assert (spare is not None)==(min(h,l-1-h)>r*(r+2))
    d=g(r+1)-g(r)
    if k%2==0:
        f=L
    elif h==0:
        f=L-Q(2,r+1)**2/(L+2*(r-1))
    elif r%2:
        f=L-d*d/(L+Q(2*(r+1)**2,r+2))
    else:
        c=2*r if min(h-1,l-h)>=r else Q(2*r*r,r+1)
        f=L-d*d/(L+c)
    assert best[0]==f
    for extra,(F,rows,p,w,xi) in enumerate((best,spare or best)):
        t=rows[m]
        q=t-p
        widths=[g(a)*(1-w if i<m else 1+w)/n for i,a in enumerate(rows)]
        widths[m]=Q(0)
        u=Q(2*p,n*(t+1))*(1+(2*q+1)*w)
        v=Q(2*q,n*(t+1))*(1-(2*p+1)*w)
        low=[(m,xi)]+cells(m,q,v)
        high=[]
        for i in range(1,n+1):
            a=1-widths[i-1]-widths[i]
            if i in (m,m+1):
                a-=u+v+xi*(i==m)
            part=high if i<=m else low
            part.append((i,a))
            if i!=m:
                part.extend(cells(i,rows[i],widths[i]))
        high.extend(cells(m,p,u))
        size,T,E=scan(n,low+high)
        assert size<=n+2*k+extra
        assert 2*T==n-F/n and E==1+F/n**2
    return int(spare is not None)

cases=spares=0
for n in (20,22,24,26,28,60):
    for r in range(5):
        for h in range(n-1):
            spares+=even(n,r,h)
            cases+=1
print(cases,spares,2*cases)
H=[(1,22)]+cells(1,2,Q(8))+[(2,14)]+cells(2,2,Q(8))+[(3,7)]
L=[(3,7)]+cells(3,2,Q(8))+[(4,14)]+cells(4,2,Q(8))+[(5,22)]
for word in (L+H,L[:6]+H[:4]+L[6:]+H[4:]):
    print(scan(5,[(i,Q(x,30)) for i,x in word]))
n=7
unit=Q(1,7*9)*2
d=unit*8
H=[(1,1-d)]+cells(1,8,d)+[(2,1-2*d)]+cells(2,8,d)+[(3,1-2*d)]+cells(3,8,d)+[(4,Q(1,2)-d)]
L=[(4,Q(1,2)-d)]+cells(4,8,d)+[(5,1-2*d)]+cells(5,8,d)+[(6,1-2*d)]+cells(6,8,d)+[(7,1-d)]
for word in (L+H,L[:18]+H[:17]+L[18:]+H[17:]):
    print(scan(7,word))
```

Expected output

```text
870 390 1740
(22, Fraction(59, 30), Fraction(91, 75))
(22, Fraction(2, 1), Fraction(91, 75))
(104, Fraction(115, 42), Fraction(179, 147))
(104, Fraction(173, 63), Fraction(179, 147))
```

**End of the English WIP.** The corrected mathematics passed independent written audit. The complete English manuscript and the supplementary computations also passed independent audit. This work has not been peer reviewed or verified in Lean. External primary sources and priority remain unchecked.
