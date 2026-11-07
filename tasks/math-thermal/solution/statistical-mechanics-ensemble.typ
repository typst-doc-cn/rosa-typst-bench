Gibbs's decisive move in 1902 was to stop tracking a single mechanical system and instead to consider an _ensemble_: a vast collection of copies of the system, distributed over phase space with coordinates $(q_1, dots, q_n, p_1, dots, p_n)$. The ensemble is described by a density $D(q, p)$ with

$
integral D(q, p) dif q dif p = 1 ,
$

and by Liouville's theorem the flow of probability is incompressible, so $D$ evolves like an incompressible fluid. Thermodynamics, Gibbs argued, is the statistics of this distribution — not an independent physical theory.

The simplest ensemble fixes the energy: every state on the shell $E <= H(q, p) <= E + Delta E$ is equally likely. Counting the available phase volume $Omega(E)$ gives Boltzmann's relation for the entropy,

$
S = k_("B") ln Omega(E) ,
$

where $k_("B")$ is Boltzmann's constant. This is the microcanonical ensemble; it is exact but awkward, because the constraint on energy is hard to relax.

The canonical ensemble exchanges energy with a reservoir at temperature $T$. Its distribution is found by maximising the Gibbs entropy

$
S = -k_("B") sum_i P_i ln P_i
$

subject to normalisation $sum_i P_i = 1$ and a fixed mean energy $sum_i P_i E_i = U$. Introducing multipliers $alpha$ and $beta$ and setting $partial \/ partial P_i$ of $S - alpha sum_i P_i - beta sum_i P_i E_i$ to zero gives

$
ln P_i + 1 + alpha + beta E_i = 0 quad ⟹ quad P_i = frac(e^(-beta E_i), Z),
$

with the partition function $Z = sum_i e^(-beta E_i)$ enforcing normalisation. The multiplier is fixed by the thermodynamic identity $partial S \/ partial U = 1 \/ T$, which yields $beta = 1 \/ (k_("B") T)$.

Everything else follows from $Z$. The mean energy and the free energy are

$
U = ⟨E⟩ = - frac(partial ln Z, partial beta), wide F = -k_("B") T ln Z ,
$

and the entropy is recovered from $S = - partial F \/ partial T = (U - F) \/ T$, which is precisely the Legendre relation $F = U - T S$ of thermodynamics. Derivative identities of this kind are why Gibbs called the method "developed with especial reference to the rational foundation of thermodynamics".

A minimal worked case is the two-level system with energies $0$ and $epsilon.alt$. Then

$
Z = 1 + e^(-beta epsilon.alt), wide ⟨E⟩ = frac(epsilon.alt, e^(beta epsilon.alt) + 1),
$

and the heat capacity

$
C = frac(partial ⟨E⟩, partial T) = k_("B") beta^2 epsilon.alt^2 frac(e^(beta epsilon.alt), (1 + e^(beta epsilon.alt))^2)
$

vanishes at both $T arrow.r 0$ and $T arrow.r infinity$ and peaks near $k_("B") T approx 0.42 epsilon.alt$ — the Schottky anomaly. The same formalism, applied to a continuous Hamiltonian with the measure $dif q dif p \/ h^(3 N) N!$, gives equipartition, $⟨frac(1, 2) m v_x^2⟩ = frac(1, 2) k_("B") T$, and the ideal-gas energy $U = frac(3, 2) N k_("B") T$.
