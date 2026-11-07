Analysis begins with the idea that a function can be controlled near a point. We say that $f(x)$ tends to the limit $L$ as $x arrow.r a$ if, for every $epsilon > 0$, there is a $delta > 0$ such that $abs(f(x)-L) < epsilon$ whenever $0 < abs(x-a) < delta$. The function is continuous at $a$ when $L = f(a)$. It is differentiable at $a$ when the difference quotient settles down:

$
f'(a) = lim_(h arrow.r 0) frac(f(a+h) - f(a), h) .
$

Differentiability is the stronger condition. Indeed, writing the quotient as $f'(a) + epsilon(h)$ with $epsilon(h) arrow.r 0$, we get $f(a+h) - f(a) = h (f'(a) + epsilon(h))$, so $f(a+h) arrow.r f(a)$ as $h arrow.r 0$. Thus every differentiable function is continuous, although the converse fails: $abs(x)$ is continuous at $0$ but has no derivative there.

The mean value theorem converts information about $f'$ into information about $f$. Its auxiliary result is Rolle's theorem: if $f$ is continuous on $[a,b]$, differentiable on $(a,b)$, and $f(a) = f(b)$, then $f'(xi) = 0$ for some $xi in (a,b)$. The proof is the extreme value argument. A continuous function on a closed bounded interval attains a maximum and a minimum. If both occur at endpoints, then $f$ is constant and every interior point works; otherwise an extreme value occurs at an interior point $xi$, where the derivative must vanish.

Now suppose only that $f$ is continuous on $[a,b]$ and differentiable inside. Subtract the chord from $f$ by setting $g(x) = f(x) - f(a) - frac(f(b)-f(a), b-a) (x-a)$. Then $g(a) = g(b) = 0$, so Rolle's theorem supplies $xi in (a,b)$ with $g'(xi) = 0$. Since $g'(x) = f'(x) - frac(f(b)-f(a), b-a)$, this gives

$
f(b) - f(a) = (b-a) f'(xi) .
$

Two corollaries are immediate. If $f' = 0$ throughout an interval, then $f$ is constant there; and if $f' > 0$ throughout, then $f$ is strictly increasing, because $b > a$ makes $f(b) - f(a)$ positive. The theorem also yields Taylor's formula. If $f$ has $n$ derivatives on the interval, then for some $xi$ between $a$ and $b$,

$
f(b) = sum_(k=0)^(n-1) frac(f^((k))(a), k!) (b-a)^k + frac(f^((n))(xi), n!) (b-a)^n .
$

One proof applies Rolle's theorem repeatedly to the difference between $f$ and its Taylor polynomial; the final remainder is forced to have the stated form. For example, with $f(x) = sqrt(1+x)$, $a = 0$, and $n = 2$, one obtains $sqrt(1+x) = 1 + frac(x, 2) - frac(x^2, 8) (1+xi)^(-3\/2)$ for some $xi$ between $0$ and $x$. At $x = 0.1$ this gives $sqrt(1.1) approx 1.04875$, and the remainder is negative with magnitude at most $frac(1, 8) (0.1)^2 = 0.00125$. The true value therefore lies between $1.04875$ and $1.05$, and indeed $sqrt(1.1) = 1.0488088 dots$.
