# Odd denominators and a five-arm test at radius ratio one third

Consider the free-group boundary overlap problem at test-to-support radius ratio $1/3$. A finitely supported probability on arm positions $b\in[0,1]$ is a fixed dual if its weights $\mu_b$ satisfy (1) for every nonnegative $F\in L^1([0,3])$.

$$
J_F(b)=\int_b^{1+2b}\min\{F(x),F(x+2-2b)\}\,dx,\qquad
L_\mu(F)=\sum_b\mu_bJ_F(b)\le\theta\int_0^3 F(x)\,dx,\qquad
\theta=\frac{20}{53}. \tag{1}
$$

Homogeneity permits tests of any positive mass. Write $\|z\|_{\mathbb Z}=\operatorname{dist}(z,\mathbb Z)$ and $E_D=\sum_b\mu_b\|Db\|_{\mathbb Z}$. Every fixed finite dual satisfies the following bounds.

$$
(6D+7)E_D\ge\frac{13}{53}\quad(D\ge1\ \text{odd}),\qquad
\liminf_{\substack{D\to\infty\\D\ \mathrm{odd}}} D E_D\ge\frac{13}{318}. \tag{2}
$$

A five-arm example below shows how the alternating-sign test responsible for (2) can fail even when its prescribed phases can be approximated arbitrarily well.

## Proof of the odd-denominator bound

Let $F_{\ast}$ put masses $(7,6,7,5,2,6,7,6,7)/53$ uniformly on the nine successive intervals of width $1/3$. Summing the smaller heights on cells of width $1/6$ gives

$$
\bigl(106J_{F_{\ast}}(j/6)\bigr)_{j=0}^{6}=(40,40,40,40,44,49,66).
$$

The integration endpoints and translated breakpoints keep their order between these knots, so the overlap is affine there. Its minimum $\theta$ is attained exactly on $[0,1/2]$. Hence (1) forces support in $[0,1/2]$ and equality at $F_{\ast}$. A point $z\in(1,3/2)$ can appear only as the first coordinate of a contact pair, and its height is strictly below its partner's. Varying $F_{\ast}$ on any measurable subset of this interval in both signs therefore gives $\mu([(z-1)/2,1/2])=\theta$ almost everywhere. Taking $z\downarrow1$ through points of equality yields $\mu_0=33/53$.

Fix an odd $D$. For each $b$ choose a nearest integer $n_b$ to $Db$ and put $e_b=Db-n_b$. Perturb by $t h_D(x)$ with $h_D(x)=(-1)^{\lfloor Dx\rfloor}$ and $0<|t|<3/106$. Writing $y=x+2-2b$, the change of the minimum differs from $t h_D(x)$ by at most $|t|\,|h_D(y)-h_D(x)|$. The function $x\mapsto |h_D(y)-h_D(x)|$ has period $1/D$ and integral $4|e_b|/D$ per period, since the shift in cell units is an even integer minus $2e_b$. The comparison interval has length $1+b\le3/2$, so its integral of the absolute difference is at most $(6+4/D)|e_b|$.

The primitive $P(z)=\int_0^z(-1)^{\lfloor t\rfloor}\,dt$ is 1-Lipschitz and $P(n)=[n]_2=n\bmod 2$ at integers. Thus $D\int_b^{1+2b}h_D=P(D+2Db)-P(Db)$ differs from $1-[n_b]_2$ by at most $3|e_b|$, while $D\int_0^3 h_D=1$. Applying (1) to both perturbation signs at equality now gives

$$
\left|1-\theta-\sum_b\mu_b[n_b]_2\right|\le (6D+7)E_D .
$$

The odd numerators carry at most $20/53$ because $n_0=0$. This proves (2). At an exact odd common denominator, the excess per unit positive perturbation is at least $13/(53D)$. Along odd denominators, a weighted position error $\sum_b\mu_b|b-n_b/D|=o(D^{-2})$ would preserve this violation. Qualitative approximation $E_D\to0$ gives no such rate.

## High frequencies on five arms

Set $\alpha=\sqrt[3]{2}$, $u_1=\alpha/4$, $u_2=\alpha^2/6$ and $v_i=1-2u_i$. Since $1/4<u_2<3/10<u_1<1/3$, the equations $p_1+p_2=10/53$ and $p_1u_1+p_2u_2=3/53$ determine positive weights. The probability

$$
\mu=\frac{33}{53}\delta_0+\sum_{i=1}^2p_i(\delta_{u_i}+\delta_{v_i})
$$

has equality at $F_{\ast}$ and first moment $7/53$.

The phase error $\delta_D=\max_i\|Du_i\|_{\mathbb Z}$ satisfies $\delta_D\ge cD^{-1/2}$ for some $c>0$. To see this, take nearest integers $n_i$ and set $X=(D,4n_1,6n_2)$ and $A(x,y,z)=(y,z,2x)$. The integer $\det(X,AX,A^2X)$ is nonzero. Indeed, $A^3=2I$ and the irreducibility of $t^3-2$ makes every nonzero rational polynomial in $A$ of degree at most two invertible. Now $X=D(1,\alpha,\alpha^2)+O(\delta_D)$, with $A(1,\alpha,\alpha^2)=\alpha(1,\alpha,\alpha^2)$. Subtracting $\alpha X$ and $\alpha^2X$ from the last two columns gives $1\le|\det(X,AX,A^2X)|\le C D\delta_D^2$.

Take $h(x)=(-1)^{\lfloor Dx+\phi\rfloor}$ with any phase $\phi$. The eight interior breaks of each of $F_{\ast}(x)$ and $F_{\ast}(y)$ cut each arm's comparison interval into at most 17 pieces. On unequal heights the smaller entry stays smaller for $0<|t|<3/106$. At a tie the change is $t(h(x)+h(y))/2-|t|\mathbf1_{\{h(x)\ne h(y)\}}$. The primitive of $h$ has oscillation $1/D$, so the integral of the linear part on each piece has absolute value at most $|t|/D$. For arm $u_i$, the interval $1/3<x<2u_i$ has equal heights $18/53$ and length at least $1/6$. It contains at least $\lfloor D(2u_i-1/3)\rfloor\ge D/12$ complete periods of the disagreement indicator for $D\ge12$, each contributing length $2\|Du_i\|_{\mathbb Z}/D$. Consequently

$$
L_\mu(F_{\ast}+th)-\theta\int_0^3(F_{\ast}+th)
\le |t|\left(\frac{18}{D}-\frac16\sum_{i=1}^2p_i\|Du_i\|_{\mathbb Z}\right).
$$

Here $18$ includes the perturbation of the total mass. The right-hand side is strictly negative for all sufficiently large $D$, uniformly in $\phi$ and for both signs of $t$.

The loss persists along sequences approaching the prescribed phases. For a direct proof, put $u=(u_1,u_2)$ and consider $(2j+1)u/2$ on the unit two-torus with area one. Since $1,u_1,u_2$ are rationally independent, the geometric-sum formula makes the mean of each nonconstant torus character along this sequence tend to zero. For any point $a$, the trigonometric polynomial $K(x)=\prod_{i=1}^2\cos^2(\pi(x_i-a_i))$ peaks only at $a$. Outside a neighborhood of $a$ it is at most $s<1$, while on a set of positive area it exceeds some $s'>s$. Thus $\int K^n>s^n$ for large $n$. The character averages give this integral as the limiting sequence average of $K^n$, so every tail enters the neighborhood. Taking $a_i=0$ or $1/2$ prescribes either near-integer parity for each $Du_i$ at odd $D$. The partners $Dv_i=D-2Du_i$ then approach odd integers.

The earlier *A six-arm overlap test at radius ratio one third* exhibits one density violating (1) throughout a specified six-arm family. An explicit density violates (1) for this five-arm measure. The existence of a fixed finite dual and the unrestricted variational value also remain open. [Measurable endpoint loads and the counterexample](05-free-group-boundary-one-third-five-arm-capacity.md)

Unrefereed work in progress. The odd-denominator estimate and the five-arm test were independently checked on paper. Lean verification is outstanding. Priority is undetermined.
