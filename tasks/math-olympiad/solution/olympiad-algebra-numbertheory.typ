= Completing the square

An equation of the second degree contains the square of the unknown and no higher power. Its normal form is

$
a x^2 + b x + c = 0, wide a ≠ 0 .
$

Euler removes the linear term from $x^2 = p x + q$ by putting $x = y + frac(1, 2) p$. Then

$
x^2 = y^2 + p y + frac(1, 4) p^2, wide p x = p y + frac(1, 2) p^2,
$

and the equation becomes

$
y^2 + p y + frac(1, 4) p^2 = p y + frac(1, 2) p^2 + q, wide "so that" wide y^2 = q + frac(1, 4) p^2.
$

This pure quadratic is solved at once, and back-substitution yields

$
x = frac(1, 2) p ± sqrt(q + frac(1, 4) p^2) .
$

Completing the square in general, after dividing by $a$, produces the familiar rule

$
x = frac(-b ± sqrt(b^2 - 4 a c), 2a).
$

= Vieta's relations

Suppose the roots are $alpha$ and $beta$. Factoring the quadratic and comparing coefficients,

$
a x^2 + b x + c = a thin (x - alpha) (x - beta) = a x^2 - a (alpha + beta) x + a alpha beta ,
$

gives the two relations

$
alpha + beta = -frac(b, a), wide alpha beta = frac(c, a) .
$

For a monic quadratic $x^2 - s x + p = 0$, the roots have sum $s$ and product $p$; equivalently,

$
x^2 - s x + p = (x - alpha) (x - beta) wide "with" wide s = alpha + beta, quad p = alpha beta .
$

Symmetric expressions in the roots can therefore be rewritten in $s$ and $p$, for instance

$
alpha^2 + beta^2 = s^2 - 2 p, wide frac(1, alpha) + frac(1, beta) = frac(s, p), wide (alpha - beta)^2 = s^2 - 4 p .
$

= Integer roots and divisibility

Euler observes that the constant term is the product of the roots, so every root must divide it. For a monic quadratic with integer coefficients this is immediate: if $r in ℤ$ satisfies $r^2 + b r + c = 0$, then

$
c = -r (r + b),
$

and $r + b$ is again an integer, so $r ∣ c$. Integer roots are therefore found by testing the divisors of the constant term — a finite search.

For example, the equation $x^3 - x - 6 = 0$ can have no rational root other than $±1, ±2, ±3, ±6$. Substituting,

$
2^3 - 2 - 6 = 0,
$

so $x = 2$ is a root and

$
x^3 - x - 6 = (x - 2) (x^2 + 2 x + 3).
$

The remaining factor has discriminant $4 - 12 = -8 < 0$, so no further real root exists.

= The discriminant and an inequality

The quantity $Delta = b^2 - 4 a c$ decides the nature of the roots: two distinct real roots when $Delta > 0$, a double root when $Delta = 0$, and a conjugate pair when $Delta < 0$. When $Delta$ is a perfect square and $a, b, c$ are integers, the roots are rational.

For real roots, $(alpha - beta)^2 ≥ 0$ translates through Vieta into

$
s^2 - 4 p ≥ 0, wide "that is," wide s^2 ≥ 4 p ,
$

with equality exactly when the roots coincide. For positive $p$ this is the arithmetic–geometric mean inequality $s ≥ 2 sqrt(p)$ for two positive numbers with sum $s$ and product $p$.

= Two worked problems

*A quadratic with a square discriminant.* Find a number whose square, diminished by $9$, exceeds $100$ by as much as the number falls short of $23$. The condition is

$
x^2 - 9 - 100 = 23 - x, wide "whence" wide x^2 + x - 132 = 0 .
$

Here $Delta = 1 + 528 = 529 = 23^2$, so

$
x = frac(-1 ± 23, 2) = 11 " or " -12 .
$

Both values satisfy the algebra; only $x = 11$ answers the question as posed. The divisor test confirms it: roots multiplying to $-132$ and summing to $-1$ are $11$ and $-12$.

*A Diophantine problem.* Two numbers differ by $6$ and their product is $91$. Writing the lesser as $x$,

$
x (x + 6) = 91, wide "so" wide x^2 + 6 x - 91 = 0 .
$

The discriminant is $36 + 364 = 400 = 20^2$, giving

$
x = frac(-6 ± 20, 2) = 7 " or " -13 .
$

Thus the pair is $(7, 13)$ or $(-13, -7)$: the problem has two integral solutions, one in positive and one in negative numbers. Euler notes the doubling, and discards the negative solution when the unknown counts persons or coins.
