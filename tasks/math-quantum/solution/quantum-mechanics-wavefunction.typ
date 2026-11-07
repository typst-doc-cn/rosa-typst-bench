= The Wavefunction as a Representation

A quantum state is first an abstract vector $lr(|psi_t chevron.r)$ in a Hilbert space. The familiar wavefunction is not the state itself but a representation of it. For a particle on a line one writes

$
psi_t (x) = lr(chevron.l x mid(|) psi_t chevron.r) = (W_X thin U(t) lr(|psi_0 chevron.r))(x),
$

where $U(t) = e^(-i hat(H) t \/ planck)$ moves the state along its dynamical trajectory and $W_X$ maps that state into the position representation. The two symbols in $psi(x, t)$ therefore enter through different constructions: $t$ is the parameter of time evolution, while $x$ labels the outcomes of the position observable. The wavefunction itself evolves by the Schrödinger equation

$
i planck thin frac(partial, partial t) psi(x, t) = hat(H) thin psi(x, t), quad quad hat(H) = - frac(planck^2, 2m) frac(partial^2, partial x^2) + V(x),
$

whose right-hand side is the energy operator in the position representation.

== Probability Density and Normalization

The physical content of the wavefunction is the probability density

$
rho(x, t) = abs(psi(x, t))^2, quad quad op("Pr")(a lt.eq X lt.eq b) = integral_a^b abs(psi(x, t))^2 thin d x ,
$

so that a normalized state satisfies $integral_(-infinity)^(infinity) abs(psi)^2 thin d x = 1$. The delta-function normalization of position eigenstates is best understood as the continuum limit of a finite grid. With cells of width $Delta x$ and orthonormal grid states $lr(|j chevron.r)$,

$
lr(|x_j chevron.r)_c = frac(lr(|j chevron.r), sqrt(Delta x)), quad quad attach(lr(chevron.l x_j mid(|) x_k chevron.r), bl: c, br: c) = frac(delta_(j k), Delta x), quad quad sum_j Delta x thin lr(|x_j chevron.r)_c thin attach(lr(chevron.l x_j|), bl: c) = 𝕀.
$

As $Delta x arrow.r 0$ this becomes $lr(chevron.l x mid(|) x' chevron.r) = delta(x - x')$ and $integral d x thin lr(|x#h(0pt)mid(chevron.r#h(0pt)chevron.l)#h(0pt)x|) = 𝕀$, hence $lr(|psi chevron.r) = integral d x thin psi(x) thin lr(|x chevron.r)$. The factor $Delta x^(-1\/2)$ is exactly what keeps probabilities finite under refinement.

== Expectation Values and Conservation of Probability

For any observable $hat(A)$, the expectation value in the state $psi$ is

$
⟨hat(A)⟩_psi = lr(chevron.l psi #h(0pt) mid(|) #h(0pt) hat(A) #h(0pt) mid(|) #h(0pt) psi chevron.r) = integral_(-infinity)^(infinity) psi^*(x) thin hat(A) thin psi(x) thin d x .
$

In particular the momentum operator is $hat(p) = -i planck thin partial_x$, and $⟨hat(p)⟩$ is real because integration by parts moves the derivative from $psi$ to $psi^*$ and the boundary terms vanish for normalizable states.

Probability conservation follows directly from the Schrödinger equation. Differentiating $rho = psi^* psi$ and inserting $i planck thin partial_t psi = - frac(planck^2, 2m) psi'' + V psi$ together with its complex conjugate gives

$
partial_t rho = frac(i planck, 2m) (psi^* psi'' - psi thin psi^(* prime prime)) = - thin partial_x j, quad quad j(x, t) = frac(planck, m) thin op("Im")(psi^* partial_x psi).
$

Thus $frac(dif, dif t) integral_a^b rho dif x = j(a, t) - j(b, t)$: probability flows across the endpoints only through the current $j$, and for a state vanishing at infinity the total probability is constant in time.
