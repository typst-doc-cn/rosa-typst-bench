The definite integral answers a geometric question: how should a number be assigned to the area under a curve? Let $f$ be continuous on $[a,b]$ and divide the interval by points $a = x_0 < x_1 < dots.c < x_n = b$, writing $Delta x_nu = x_(nu+1) - x_nu$. On each subinterval let $m_nu$ and $M_nu$ be the greatest lower and least upper bounds of $f$. The lower and upper sums are

$
s = sum_(nu=0)^(n-1) m_nu thin Delta x_nu , wide S = sum_(nu=0)^(n-1) M_nu thin Delta x_nu .
$

Refining a partition can only raise $s$ and lower $S$, because a subinterval with bound $m_nu$ is replaced by pieces whose lower bounds are at least $m_nu$. It follows that every lower sum is at most every upper sum. Hence the set of lower sums has a supremum $j$ and the set of upper sums an infimum $J$, with $j <= J$. When $j = J$, the common value is the Riemann integral $∫_a^b f(x) dif x$.

*Theorem.* If $f$ is continuous on $[a,b]$, then $f$ is Riemann integrable there.

_Proof._ Continuity on a closed bounded interval is uniform: given $epsilon > 0$, choose $delta > 0$ so that $abs(f(x)-f(y)) < epsilon\/(b-a)$ whenever $abs(x-y) < delta$. For any partition whose largest subinterval is shorter than $delta$, every pair of points in one subinterval differs by less than $delta$, so $M_nu - m_nu < epsilon\/(b-a)$. Therefore

$
S - s = sum_(nu=0)^(n-1) (M_nu - m_nu) Delta x_nu < frac(epsilon, b-a) sum_(nu=0)^(n-1) Delta x_nu = epsilon .
$

Since $s <= j <= J <= S$, this forces $J - j < epsilon$. As $epsilon$ is arbitrary, $j = J$, as required. Any Riemann sum $sigma = sum f(t_nu) Delta x_nu$ with $t_nu in [x_nu, x_(nu+1)]$ lies between $s$ and $S$ for the same partition, so it tends to the same limit as the mesh tends to zero.

The fundamental theorem connects this construction with differentiation. Define $F(x) = ∫_a^x f(t) dif t$. For small $h > 0$, $F(x+h) - F(x) = ∫_x^(x+h) f(t) dif t = h f(x) + o(h)$, because continuity gives $f(t) = f(x) + o(1)$ for $t in [x, x+h]$. The case $h < 0$ is similar, so $F'(x) = f(x)$: differentiation undoes integration. Conversely, if $G' = f$ on $[a,b]$, then $(F-G)' = 0$, so $F-G$ is constant and

$
∫_a^b f(x) dif x = F(b) - F(a) = G(b) - G(a) .
$

This reduces the evaluation of an integral to finding an antiderivative. For instance, taking $G(x) = x^3\/3$ gives $∫_0^1 x^2 dif x = 1\/3$. The same number emerges from the definition: the right-endpoint sum is $frac(1, n^3) sum_(k=1)^n k^2 = frac((n+1)(2n+1), 6n^2) arrow.r.long frac(1, 3)$.
