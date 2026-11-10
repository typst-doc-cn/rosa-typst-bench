= Angular Momentum as the Generator of Rotations

Orbital angular momentum is defined by $hat(bold(upright(L))) = hat(bold(upright(r))) times hat(bold(upright(p)))$, whose components are $hat(L)_i = epsilon_(i j k) hat(x)_j hat(p)_k$. The canonical commutator $[hat(x)_i, hat(p)_j] = i planck thin delta_(i j)$ turns these components into a closed algebra. For example, with $hat(L)_x = hat(y) hat(p)_z - hat(z) hat(p)_y$ and $hat(L)_y = hat(z) hat(p)_x - hat(x) hat(p)_z$, the mixed terms cancel and

$
  [hat(L)_x, hat(L)_y] & = hat(y) [hat(p)_z, hat(z)] hat(p)_x + hat(x) [hat(z), hat(p)_z] hat(p)_y \
                       & = i planck (hat(x) hat(p)_y - hat(y) hat(p)_x) \
                       & = i planck thin hat(L)_z .
$

The same computation in cyclic order yields the compact relation

$
  [hat(L)_i, hat(L)_j] = i planck thin epsilon_(i j k) hat(L)_k ,
$

which is in fact the defining property of any angular momentum operator, orbital or intrinsic. Because distinct components do not commute, they cannot be diagonalized simultaneously. However, $hat(L)^2 = hat(L)_x^2 + hat(L)_y^2 + hat(L)_z^2$ commutes with every $hat(L)_i$, so $(hat(L)^2, hat(L)_z)$ can be diagonalized simultaneously; together with a radial label they form a complete set of commuting observables for a spinless particle.

== Ladder Operators and the Spectrum

Define the raising and lowering operators

$
  hat(L)_(plus.minus) = hat(L)_x plus.minus i hat(L)_y, wide [hat(L)_z, hat(L)_(plus.minus)] = plus.minus planck thin hat(L)_(plus.minus), wide [hat(L)^2, hat(L)_(plus.minus)] = 0 .
$

A common eigenstate $lr(|l, m chevron.r)$ satisfies

$
  hat(L)^2 lr(|l, m chevron.r) = planck^2 l(l + 1) thin lr(|l, m chevron.r), wide hat(L)_z lr(|l, m chevron.r) = planck m thin lr(|l, m chevron.r) .
$

Since $hat(L)_(plus.minus)$ changes the eigenvalue of $hat(L)_z$ by $plus.minus planck$ while preserving $l$, repeated raising must terminate. Writing $hat(L)^2 = hat(L)_z^2 + planck hat(L)_z + hat(L)_- hat(L)_+$ and acting on the top state $lr(|l, l chevron.r)$, where $hat(L)_+ lr(|l, l chevron.r) = 0$, gives

$
  ⟨hat(L)^2⟩ = planck^2 l^2 + planck^2 l = planck^2 l(l + 1),
$

which fixes the eigenvalue and shows that $-l lt.eq m lt.eq l$ in integer steps, with

$
  hat(L)_(plus.minus) lr(|l, m chevron.r) = planck sqrt(l(l + 1) - m(m plus.minus 1)) lr(|l, m plus.minus 1 chevron.r) .
$

== Spin and Addition of Angular Momentum

Intrinsic spin obeys the same algebra. For a spin-$1 / 2$ particle, $hat(S)_i = planck / 2 sigma_i$ with the Pauli matrices

$
  sigma_x = mat(0, 1; 1, 0), wide sigma_y = mat(0, -i; i, 0), wide sigma_z = mat(1, 0; 0, -1),
$

so that $[hat(S)_i, hat(S)_j] = i planck thin epsilon_(i j k) hat(S)_k$ and the eigenstates $lr(|arrow.t chevron.r), lr(|arrow.b chevron.r)$ have $m_s = plus.minus 1 / 2$.

For two spins the state space is the tensor product, and the total operator is $hat(bold(upright(J))) = hat(bold(upright(S)))_1 ⊗ 𝕀 + 𝕀 ⊗ hat(bold(upright(S)))_2$. The uncoupled basis $lr(|m_1, m_2 chevron.r)$ is related to the coupled basis $lr(|J, M chevron.r)$ by Clebsch–Gordan coefficients. Starting from the stretched state and applying $hat(J)_- = hat(S)_(1 -) + hat(S)_(2 -)$,

$
  lr(|1, 1 chevron.r) = lr(|arrow.t arrow.t chevron.r), wide hat(J)_- lr(|1, 1 chevron.r) = planck sqrt(2) thin lr(|1, 0 chevron.r) = planck (lr(|arrow.b arrow.t chevron.r) + lr(|arrow.t arrow.b chevron.r)),
$

so that

$
  lr(|1, 0 chevron.r) = 1 / (sqrt(2)) (lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)), wide lr(|0, 0 chevron.r) = 1 / (sqrt(2)) (lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)),
$

where the singlet $lr(|0, 0 chevron.r)$ is the normalized state orthogonal to the triplet. The triplet $J = 1$ is symmetric under exchange of the spins, while the singlet $J = 0$ is antisymmetric—the simplest instance of the general rule $bold(upright(j))_1 ⊗ bold(upright(j))_2 = plus.o.big_(J = abs(j_1 - j_2))^(j_1 + j_2) bold(upright(J))$.
