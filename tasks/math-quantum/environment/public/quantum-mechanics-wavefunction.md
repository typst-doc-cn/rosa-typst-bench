
# The Wavefunction as a Representation

A quantum state is first an abstract vector $|\psi_t\rangle$ in a Hilbert space. The familiar wavefunction is not the state itself but a representation of it. For a particle on a line one writes

$$
\psi_t(x) \;=\; \langle x \mid \psi_t \rangle \;=\; \bigl(W_X\, U(t)\,|\psi_0\rangle\bigr)(x),
$$

where $U(t)=e^{-i\hat H t/\hbar}$ moves the state along its dynamical trajectory and $W_X$ maps that state into the position representation. The two symbols in $\psi(x,t)$ therefore enter through different constructions: $t$ is the parameter of time evolution, while $x$ labels the outcomes of the position observable. The wavefunction itself evolves by the Schrödinger equation

$$
i\hbar\,\frac{\partial}{\partial t}\psi(x,t)
= \hat H\,\psi(x,t),
\qquad
\hat H = -\frac{\hbar^2}{2m}\frac{\partial^2}{\partial x^2} + V(x),
$$

whose right-hand side is the energy operator in the position representation.

## Probability Density and Normalization

The physical content of the wavefunction is the probability density

$$
\rho(x,t) \;=\; |\psi(x,t)|^2,
\qquad
\Pr\!\left(a \le X \le b\right) = \int_a^b |\psi(x,t)|^2\,dx ,
$$

so that a normalized state satisfies $\int_{-\infty}^{\infty}|\psi|^2\,dx = 1$. The delta-function normalization of position eigenstates is best understood as the continuum limit of a finite grid. With cells of width $\Delta x$ and orthonormal grid states $|j\rangle$,

$$
|x_j\rangle_c = \frac{|j\rangle}{\sqrt{\Delta x}},
\qquad
{}_c\langle x_j \mid x_k\rangle_c = \frac{\delta_{jk}}{\Delta x},
\qquad
\sum_j \Delta x\, |x_j\rangle_c\,{}_c\langle x_j| = \mathbb{I}.
$$

As $\Delta x \to 0$ this becomes $\langle x|x'\rangle = \delta(x-x')$ and $\int dx\,|x\rangle\langle x| = \mathbb{I}$, hence $|\psi\rangle = \int dx\,\psi(x)\,|x\rangle$. The factor $\Delta x^{-1/2}$ is exactly what keeps probabilities finite under refinement.

## Expectation Values and Conservation of Probability

For any observable $\hat A$, the expectation value in the state $\psi$ is

$$
\langle \hat A \rangle_\psi
= \langle \psi | \hat A | \psi \rangle
= \int_{-\infty}^{\infty} \psi^*(x)\,\hat A\,\psi(x)\,dx .
$$

In particular the momentum operator is $\hat p = -i\hbar\,\partial_x$, and $\langle \hat p\rangle$ is real because integration by parts moves the derivative from $\psi$ to $\psi^*$ and the boundary terms vanish for normalizable states.

Probability conservation follows directly from the Schrödinger equation. Differentiating $\rho=\psi^*\psi$ and inserting $i\hbar\,\partial_t\psi = -\frac{\hbar^2}{2m}\psi'' + V\psi$ together with its complex conjugate gives

$$
\partial_t \rho
= \frac{i\hbar}{2m}\left(\psi^*\psi'' - \psi\,\psi^{*\prime\prime}\right)
= -\,\partial_x j,
\qquad
j(x,t) = \frac{\hbar}{m}\,\operatorname{Im}\!\left(\psi^*\,\partial_x\psi\right).
$$

Thus $\frac{d}{dt}\int_a^b \rho\,dx = j(a,t)-j(b,t)$: probability flows across the endpoints only through the current $j$, and for a state vanishing at infinity the total probability is constant in time.
