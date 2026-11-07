
Gibbs's decisive move in 1902 was to stop tracking a single mechanical system and instead to consider an *ensemble*: a vast collection of copies of the system, distributed over phase space with coordinates $(q_1,\dots,q_n,p_1,\dots,p_n)$. The ensemble is described by a density $D(q,p)$ with

$$
\int D(q,p)\,dq\,dp = 1 ,
$$

and by Liouville's theorem the flow of probability is incompressible, so $D$ evolves like an incompressible fluid. Thermodynamics, Gibbs argued, is the statistics of this distribution — not an independent physical theory.

The simplest ensemble fixes the energy: every state on the shell $E \le H(q,p) \le E + \Delta E$ is equally likely. Counting the available phase volume $\Omega(E)$ gives Boltzmann's relation for the entropy,

$$
S = k_{\mathrm{B}} \ln \Omega(E) ,
$$

where $k_{\mathrm{B}}$ is Boltzmann's constant. This is the microcanonical ensemble; it is exact but awkward, because the constraint on energy is hard to relax.

The canonical ensemble exchanges energy with a reservoir at temperature $T$. Its distribution is found by maximising the Gibbs entropy

$$
S = -k_{\mathrm{B}} \sum_i P_i \ln P_i
$$

subject to normalisation $\sum_i P_i = 1$ and a fixed mean energy $\sum_i P_i E_i = U$. Introducing multipliers $\alpha$ and $\beta$ and setting $\partial/\partial P_i$ of $S - \alpha\sum_i P_i - \beta\sum_i P_i E_i$ to zero gives

$$
\ln P_i + 1 + \alpha + \beta E_i = 0
\quad\Longrightarrow\quad
P_i = \frac{e^{-\beta E_i}}{Z},
$$

with the partition function $Z = \sum_i e^{-\beta E_i}$ enforcing normalisation. The multiplier is fixed by the thermodynamic identity $\partial S/\partial U = 1/T$, which yields $\beta = 1/(k_{\mathrm{B}}T)$.

Everything else follows from $Z$. The mean energy and the free energy are

$$
U = \langle E \rangle = -\frac{\partial \ln Z}{\partial \beta},
\qquad
F = -k_{\mathrm{B}} T \ln Z ,
$$

and the entropy is recovered from $S = -\partial F/\partial T = (U - F)/T$, which is precisely the Legendre relation $F = U - TS$ of thermodynamics. Derivative identities of this kind are why Gibbs called the method "developed with especial reference to the rational foundation of thermodynamics".

A minimal worked case is the two-level system with energies $0$ and $\epsilon$. Then

$$
Z = 1 + e^{-\beta\epsilon},
\qquad
\langle E \rangle = \frac{\epsilon}{e^{\beta\epsilon} + 1},
$$

and the heat capacity

$$
C = \frac{\partial \langle E \rangle}{\partial T}
= k_{\mathrm{B}} \beta^2 \epsilon^2 \frac{e^{\beta\epsilon}}{\left(1 + e^{\beta\epsilon}\right)^2}
$$

vanishes at both $T \to 0$ and $T \to \infty$ and peaks near $k_{\mathrm{B}}T \approx 0.42\,\epsilon$ — the Schottky anomaly. The same formalism, applied to a continuous Hamiltonian with the measure $dq\,dp/h^{3N}N!$, gives equipartition, $\langle \tfrac{1}{2} m v_x^2 \rangle = \tfrac{1}{2} k_{\mathrm{B}} T$, and the ideal-gas energy $U = \tfrac{3}{2} N k_{\mathrm{B}} T$.
