
Maxwell's *Theory of Heat* rests on one accounting principle: energy is never created or destroyed, only transferred. For a simple compressible fluid the state is fixed by two independent variables, say temperature $T$ and volume $V$, and the internal energy $U(T,V)$ becomes a state function — its change depends only on the endpoints, never on the route.

Work done by the fluid when its volume grows reversibly is $\delta W = p\,dV$, while heat absorbed is written $\delta Q$. The first law states

$$
dU = \delta Q - p\,dV .
$$

The symbols $\delta Q$ and $\delta W$ are deliberately inexact: a body taken around a closed cycle returns with its energy intact, so

$$
\oint dU = 0, \qquad Q_{\text{cycle}} = \oint p\,dV ,
$$

and the heat absorbed equals the area enclosed by the cycle in the $pV$-plane. Writing $C_V = (\partial U/\partial T)_V$ and using $H = U + pV$ gives the two heat capacities and, for an ideal gas obeying $pV = nRT$, the familiar difference

$$
C_p - C_V = \left[\left(\frac{\partial U}{\partial V}\right)_T + p\right]\left(\frac{\partial V}{\partial T}\right)_p = nR .
$$

Heat is not a substance: Clausius and Kelvin showed that reversible heat divided by temperature is an exact differential. Defining entropy by $\delta Q_{\text{rev}} = T\,dS$ turns the first law into the fundamental relation

$$
dU = T\,dS - p\,dV ,
$$

whose natural variables are $(S,V)$. Legendre transforms exchange variables and produce the remaining potentials:

$$
H = U + pV, \qquad F = U - TS, \qquad G = U - TS + pV ,
$$

$$
dH = T\,dS + V\,dp, \qquad dF = -S\,dT - p\,dV, \qquad dG = -S\,dT + V\,dp .
$$

Because each differential is exact, mixed partial derivatives commute. Applying this to $dF$ yields the Maxwell relation

$$
\left(\frac{\partial S}{\partial V}\right)_T = \left(\frac{\partial p}{\partial T}\right)_V ,
$$

and the same argument on $dG$ gives $(\partial S/\partial p)_T = -(\partial V/\partial T)_p$. Such identities convert an unmeasurable entropy derivative into a $pV$ measurement.

Substituting $U = U(T,V)$ into $dU = T\,dS - p\,dV$ and solving for $dS$,

$$
dS = \frac{1}{T}\left[\left(\frac{\partial U}{\partial T}\right)_V dT + \left(\frac{\partial U}{\partial V}\right)_T dV + p\,dV\right],
$$

so that $T(\partial S/\partial T)_V = C_V$ and, with the Maxwell relation above,

$$
T\,dS = C_V\,dT + T\left(\frac{\partial p}{\partial T}\right)_V dV .
$$

This is the first $T\,dS$ equation; comparing it with the constant-pressure path reproduces $C_p - C_V = T(\partial p/\partial T)_V(\partial V/\partial T)_p$, which for an ideal gas collapses to $nR$.

The same structure yields Carnot's bound. Along the two isotherms of a reversible cycle the entropy changes are $Q_h/T_h$ and $-Q_c/T_c$; along the adiabats entropy is constant, so reversibility forces $Q_h/T_h = Q_c/T_c$ and the efficiency is

$$
\eta = 1 - \frac{T_c}{T_h} .
$$

For an ideal gas the adiabat follows from $T\,dS = 0$, giving $T V^{\gamma-1} = \text{const}$ with $\gamma = C_p/C_V$.
