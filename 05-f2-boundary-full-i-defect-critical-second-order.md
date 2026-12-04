# A second-order term for the critical full $I$-defect on $\partial F_2$

*Unrefereed work in progress, 4 December 2026.*

Let $F_2$ have its standard symmetric generating set, $B_j=B(e,j)$ its closed word ball, and $X=\partial F_2$ its boundary of infinite reduced words. The support radius is $R$ and the test radius is $m$. An admissible field is a continuous map $p:X\to\operatorname{Prob}(B_R)$. Extend every probability row $p_x$ by zero to $F_2$. Its **unnormalized source column** at $y$ is $\phi_y(v)=p_{vy}(v)$. For $(\lambda_gu)(v)=u(g^{-1}v)$, define
$$
I_m^{(2)}(R)=\inf_p\ \max_{g\in B_m}
\max\left\{
 \sup_{x\in X}\|p_x-\lambda_gp_{g^{-1}x}\|_1,\qquad
 \sup_{y\in X}\|\phi_y-\lambda_g\phi_y\|_1
\right\}.
$$
Both norms are counting $\ell^1$ norms on $F_2$. The two suprema use independent ends and the same field $p$.

## The second-order estimate

**Theorem.** For $m\in\mathbb N$, let $R=2m+1$, so $d=R-2m=1$. Write $I=I_m^{(2)}(R)$, $T=\log R$, and $\ell=\log(3/2)$, with natural logarithms. If $T\ge65536$, then
$$
\left|T^2\left(2-I-\frac{2\ell}{T}\right)-2\ell\log\log T\right|\le160. \tag{1}
$$
The first-order estimate gives $T(2-I)\to2\ell$. Equation (1) identifies the positive correction to the gap as $2\ell\log\log T/T^2$, with error at most $160/T^2$. In terms of the support radius, $\log\log T=\log\log\log R$.

## Proof outline

Put $W=\log\log T$. For a lower bound on the gap, choose
$$
s=\left\lfloor\frac{\log T}{4\log3}\right\rfloor,\qquad
K=m+s,\qquad J=m+1-s,\qquad r=\frac{s+1}{K+1}.
$$
On the ray from $e$ to $x$, place the mass of $[i/(K+1),(i+1)/(K+1)]$ at the length-$i$ prefix, for $0\le i\le K$. Use the probability density
$$
f_r(t)=\frac1Z\left(\frac{2}{r+t}+\frac1{\max(1-t,2r/3)}\right),
\qquad Z=3\log(1/r)+1+\ell+2\log(1+r).
$$
Split each mass equally among the three children pointing away from $x$, and repeat for a total of $J$ steps. The resulting field depends on finite prefixes and has common support in $B_{K+J}=B_R$. For each test $g$, the rays from $e$ and $g$ to $x$ meet after two arms of total length $|g|\le m$. Their common part gives prefix overlap at least $3\ell/Z$, and splitting preserves the resulting range bound. Exactly $3^i$ words of length $i$ can precede a fixed tail without cancellation. Counting their contribution to the column gives, for every $y$ and $g\in B_m$,
$$
\|\phi_y-\lambda_g\phi_y\|_1
 \le\frac{7\,3^{2s}}{2(s+1)Z}\le1\le2-\frac{6\ell}{Z}\qquad(T\ge65536).
$$
Here the floor gives $3^{4s}\le T$ and $\log T\le8(s+1)$. These imply $T\le Z\le3(T-W+10)$. The same field therefore gives $2-I\ge 2\ell/(T-W+10)$.

For the reverse bound, the finite-scale estimate for all admissible fields uses $h=\lceil2\log(T+2)/\log3\rceil$. Disjoint intervals of prefix depth give a count $N>(T-L)/\ell$, where $L=\log128+\log(1+\log(T+2))$. The gap is at most $2/N+4\,3^{-2h}+3^{-h}$, hence at most $2\ell/(T-L)+5/T^2$. For $T\ge65536$, one has $L\le W+130$, $T-W-130\ge T/2$, and $(W+130)^2\le9T$. Apply
$$
T^2\big((T-b)^{-1}-T^{-1}\big)=b+\frac{b^2}{T-b}
$$
with $b=W-10$ in the lower bound and $b=W+130$ in the upper bound. Since $0<2\ell\le1$, these inequalities give (1).

## Verification and scope

`CriticalDepthOneSecondOrder.full_profile_second_order` proves (1) for `CriticalRecoveryFullDefect.fullProfile 2 (2*m+1) m`. The proof was independently checked in writing. Lean 4.27.0 checked the final file in a single-thread run. The declaration uses only `propext`, `Classical.choice`, and `Quot.sound`. An independent audit matched the SHA-256 hashes of the final source, compiled output, and all seven recorded compiled dependencies.

The endpoint-mass estimate for this recovery field, concerning prefix depths beyond $\lceil R/2\rceil+h_0$ for fixed $h_0\ge0$, has been checked on paper only. Lean establishes boundedness of the signed expression inside the absolute value in (1). Its convergence remains open.

Priority for (1) is undetermined. Background on the boundary prefix construction and the counting-fibre $I$-norm is given in [Anantharaman–Delaroche (2000 preprint), Example 2.7(4)](https://arxiv.org/html/math/0005014) and [Bardadyn, Kwaśniewski and McKee (2025 version), equations (4.5)–(4.6)](https://arxiv.org/html/2303.09997v4#S4).
