Maxwell's _Theory of Heat_ rests on one accounting principle: energy is never created or destroyed, only transferred. For a simple compressible fluid the state is fixed by two independent variables, say temperature $T$ and volume $V$, and the internal energy $U(T, V)$ becomes a state function — its change depends only on the endpoints, never on the route.

Work done by the fluid when its volume grows reversibly is $delta W = p dif V$, while heat absorbed is written $delta Q$. The first law states

$
  dif U = delta Q - p dif V .
$

The symbols $delta Q$ and $delta W$ are deliberately inexact: a body taken around a closed cycle returns with its energy intact, so

$
  integral.cont dif U = 0, wide Q_("cycle") = integral.cont p dif V ,
$

and the heat absorbed equals the area enclosed by the cycle in the $p V$-plane. Writing $C_V = (partial U \/ partial T)_V$ and using $H = U + p V$ gives the two heat capacities and, for an ideal gas obeying $p V = n R T$, the familiar difference

$
  C_p - C_V = [((partial U) / (partial V))_T + p] ((partial V) / (partial T))_p = n R .
$

Heat is not a substance: Clausius and Kelvin showed that reversible heat divided by temperature is an exact differential. Defining entropy by $delta Q_("rev") = T dif S$ turns the first law into the fundamental relation

$
  dif U = T dif S - p dif V ,
$

whose natural variables are $(S, V)$. Legendre transforms exchange variables and produce the remaining potentials:

$
  H = U + p V, wide F = U - T S, wide G = U - T S + p V ,
$

$
  dif H = T dif S + V dif p, wide dif F = -S dif T - p dif V, wide dif G = -S dif T + V dif p .
$

Because each differential is exact, mixed partial derivatives commute. Applying this to $dif F$ yields the Maxwell relation

$
  ((partial S) / (partial V))_T = ((partial p) / (partial T))_V ,
$

and the same argument on $dif G$ gives $(partial S \/ partial p)_T = -(partial V \/ partial T)_p$. Such identities convert an unmeasurable entropy derivative into a $p V$ measurement.

Substituting $U = U(T, V)$ into $dif U = T dif S - p dif V$ and solving for $dif S$,

$
  dif S = 1 / T [((partial U) / (partial T))_V dif T + ((partial U) / (partial V))_T dif V + p dif V],
$

so that $T (partial S \/ partial T)_V = C_V$ and, with the Maxwell relation above,

$
  T dif S = C_V dif T + T ((partial p) / (partial T))_V dif V .
$

This is the first $T dif S$ equation; comparing it with the constant-pressure path reproduces $C_p - C_V = T (partial p \/ partial T)_V (partial V \/ partial T)_p$, which for an ideal gas collapses to $n R$.

The same structure yields Carnot's bound. Along the two isotherms of a reversible cycle the entropy changes are $Q_h \/ T_h$ and $-Q_c \/ T_c$; along the adiabats entropy is constant, so reversibility forces $Q_h \/ T_h = Q_c \/ T_c$ and the efficiency is

$
  eta = 1 - (T_c) / (T_h) .
$

For an ideal gas the adiabat follows from $T dif S = 0$, giving $T V^(gamma - 1) = "const"$ with $gamma = C_p \/ C_V$.
