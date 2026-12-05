# Exact recovery of signed transport optimizers on a six-edge graph

**Unrefereed work in progress · 5 December 2026.** The example and proof have been independently checked in writing. Lean verification is outstanding. Priority is unconfirmed.

Three of the four pairs above one limiting edge are missing. Even so, every prescribed limit optimizer is a weak limit of exact stage optimizers, and the minimum cost tends to $11/3$. Both merging marginal masses must tend to $1/3$ for the limit problem stated here. The proportions in which those masses split may oscillate independently.

## The graph and its limit

A plan is a real signed array with prescribed probability row and column sums. Its cost is $C(\sigma)=\sum_{x,y}xy\,|\sigma(x,y)|$. Take $0<h<1/2$ and $r=1+h$. The rows are $1,r,2$ and the columns are $1,r,3$. We list the six allowed pairs in the order used below.

$$
(1,1),\quad (1,3),\quad (r,3),\quad (2,1),\quad (2,r),\quad (2,3).
$$

These are the intersections of the stage grids with the fixed closed relation $\{(1,1)\}\cup([1,2]\times\{3\})\cup(\{2\}\times[1,3])$. As $h\to0$, both copies of $r$ merge with $1$. At each stage the merging block allows only $(1,1)$ among its four possible pairs.

Write $m=1/3$. At the limit the marginals on rows $(1,2)$ and columns $(1,3)$ are both $(m,1-m)$. Every feasible plan and its cost have the form

$$
\tau(t)=\begin{pmatrix}t&m-t\\m-t&m+t\end{pmatrix},
\qquad C(\tau(t))=|t|+5|m-t|+6|m+t|.
$$

Bounding the first term below by $-t$ and the other absolute values by their arguments gives $C(\tau(t))\ge 11/3$, with equality exactly for $-m\le t\le0$. For $-m<t<0$ all four limiting edges carry mass, and the incompletely lifted edge carries negative mass.

## Matching the stage marginals

Let $a=\mu_h(\{1,r\})\to m$ and $b=\nu_h(\{1,r\})\to m$. Write $p=\mu_h(\{r\})/a$ and $q=\nu_h(\{r\})/b$, taking a ratio to be zero when its denominator vanishes. In the edge order above, put

$$
T_h(u,v,s)=\bigl(s,\ u(1-p)-s,\ up,\ v(1-q)-s,\ vq,\ 1-u-v+s\bigr).
$$

The leaf row and leaf column force the third and fifth entries. Solving the remaining marginal equations shows that $T_h(a,b,s)$, for $s\in\mathbb R$, lists all feasible stage plans.

Fix a limit optimizer $\tau(t)$. First use $T_h(m,m,t)$. It leaves $t$ at $(1,1)$, moves mass $mp$ from $(1,3)$ to $(r,3)$ and moves $mq$ from $(2,1)$ to $(2,r)$. Each block keeps its sign and its total absolute mass. Next replace $m,m$ by $a,b$, keeping $t$ fixed. The row correction uses paths of length two through column $3$, and the column correction uses paths of length two through row $2$. Writing $\Delta a=a-m$ and $\Delta b=b-m$, the change has total variation norm

$$
|\Delta a|+|\Delta b|+|\Delta a+\Delta b|
\le \varepsilon_h,\qquad \varepsilon_h=2(|\Delta a|+|\Delta b|).
$$

This correction gives the prescribed marginals. Exact optimality requires a separate calculation.

## Choosing the stage optimizer

Put $A=a(1-p)$, $B=b(1-q)$ and $c=a+b-1$. The stage cost as a function of $s$ is

$$
C_h(s)=(1+h)(3ap+2bq)+|s|+3|s-A|+2|s-B|+6|s-c|.
$$

Since $6=1+3+2$, pair each of $|s|,|s-A|,|s-B|$ with $|s-c|$, using weights $1,3,2$. The triangle inequality gives $C_h(s)\ge C_h(c)$, with equality precisely when $s$ lies between $c$ and each of $0,A,B$. Eventually $c\le0$ because $c\to-m$. Then the full optimizer interval is $[c,0]$, and its common cost is

$$
V_h=3a+2b-6c+h(3ap+2bq)\ \longrightarrow\ 11/3 .
$$

For example, take $a=m+\delta_h$, $b=m$, $t=-m$ with $0<\delta_h<m$ and $\delta_h\to0$. The length-two correction leaves $s=t$ and has excess $C_h(t)-V_h=12\delta_h$. For **any** prescribed $t\in[-m,0]$, choose instead

$$
s_h=\max\{t,c\}.
$$

This choice lies in $[c,0]$ when $c\le0$ and equals the minimizer $c$ when $c>0$. Changing $t$ to $s_h$ adjusts the four corners around a cycle. It preserves both marginals and changes the array by $4|s_h-t|\to0$ in total variation norm.

For a continuous test $f$ on the common rectangle, let $\omega_f$ be its modulus of continuity in the maximum metric. The two moves of distance $h$, the marginal correction and the cycle adjustment give

$$
\left|\int f\,dT_h(a,b,s_h)-\int f\,d\tau(t)\right|
\le 2m\,\omega_f(h)+\|f\|_\infty\bigl(\varepsilon_h+4|s_h-t|\bigr)\ \longrightarrow\ 0 .
$$

Thus the exact optimizers selected for $\tau(t)$ recover it along the original family, even when neither split proportion converges. The two companion notes give a general sufficient condition and an example of a gap in the limiting cost. [Complete refinement blocks](03-signed-transport-recovery-on-complete-blocks.md) · [A fixed closed relation with a value gap](03-signed-transport-on-a-fixed-closed-relation.md)
