= Generalized Coordinates and Lagrange's Equations

A holonomic system of $N$ particles is one whose configuration at each instant can be fixed by $n$ independent quantities $q_1, dots, q_n$, the _generalized coordinates_, so that

$
bold(upright(r))_(i) = bold(upright(r))_(i)(q_1, dots, q_n, t), wide i = 1, dots, N.
$

For a free particle $n = 3N$; a rigid body contributes six; a bead on a wire contributes one. The advantage is that the unknown reactions of the constraints never appear, because a constraint force does no work in any displacement that respects the constraint.

== Virtual work and the central identity

Let $delta q_r$ be an infinitesimal, instantaneous change of the coordinates, the time being held fixed. The corresponding displacement of particle $i$ is

$
delta bold(upright(r))_i = sum_(r=1)^n frac(partial bold(upright(r))_i, partial q_r) thin delta q_r .
$

Because the constraints do no work under such a displacement, Newton's second law for the system is equivalent to

$
sum_(i=1)^N ( m_i diaer(bold(upright(r)))_i - bold(upright(F))_i ) dot.op delta bold(upright(r))_i = 0
$

for every admissible $delta q_1, dots, delta q_n$. Now

$
dot(bold(upright(r)))_i = sum_r frac(partial bold(upright(r))_i, partial q_r) thin dot(q)_r + frac(partial bold(upright(r))_i, partial t),
$

so the partial derivatives satisfy the two identities

$
frac(partial dot(bold(upright(r)))_i, partial dot(q)_r) = frac(partial bold(upright(r))_i, partial q_r),
wide
frac(dif, dif t) ( frac(partial bold(upright(r))_i, partial q_r) ) = frac(partial dot(bold(upright(r)))_i, partial q_r).
$

Substituting these, the inertial term becomes

$
sum_i m_i diaer(bold(upright(r)))_i dot.op frac(partial bold(upright(r))_i, partial q_r)
= frac(dif, dif t) ( frac(partial T, partial dot(q)_r) ) - frac(partial T, partial q_r),
$

where $T = frac(1, 2) sum_i m_i dot(bold(upright(r)))_i^2$ is the kinetic energy. Writing $Q_r = sum_i bold(upright(F))_i dot.op partial bold(upright(r))_i slash partial q_r$ for the generalized force, the vanishing of the virtual work gives the *Lagrange equations*

$
frac(dif, dif t) ( frac(partial T, partial dot(q)_r) ) - frac(partial T, partial q_r) = Q_r, wide r = 1, dots, n.
$

For a conservative field $Q_r = -partial V slash partial q_r$, and with the Lagrangian $L = T - V$,

$
frac(dif, dif t) ( frac(partial L, partial dot(q)_r) ) - frac(partial L, partial q_r) = 0
$

These $n$ second-order equations determine the motion given $2n$ initial data. Equivalently, they are the Euler–Lagrange equations of *Hamilton's principle*:

$
delta integral_(t_1)^(t_2) L(q, dot(q), t) dif t = 0
$

among all curves with the same endpoints and the same terminal times.

== Worked example: the planar pendulum

A bob of mass $m$ on a light rod of length $l$, with $theta$ measured from the downward vertical, has $T = frac(1, 2) m l^2 dot(theta)^2$ and $V = -m g l cos theta$, hence

$
L = frac(1, 2) m l^2 dot(theta)^2 + m g l cos theta .
$

The single equation is $frac(dif, dif t)(m l^2 dot(theta)) + m g l sin theta = 0$, that is

$
diaer(theta) + frac(g, l) sin theta = 0 .
$

Linearizing about $theta = 0$ gives $diaer(theta) + (g slash l) theta = 0$ and the period $2 pi sqrt(l slash g)$.

== Time-dependent constraints

Suppose a bead slides on a straight wire that rotates about a fixed vertical axis with constant angular velocity $omega$, the bead being at distance $r$ along the wire. Then $T = frac(1, 2) m (dot(r)^2 + r^2 omega^2)$ and $V = 0$, so

$
L = frac(1, 2) m dot(r)^2 + frac(1, 2) m omega^2 r^2 .
$

Lagrange's equation gives $diaer(r) = omega^2 r$, with solution $r = A cosh omega t + B sinh omega t$: the bead flies outward. Note that here $L$ has no explicit time dependence, so the quantity

$
h = dot(r) frac(partial L, partial dot(r)) - L = frac(1, 2) m dot(r)^2 - frac(1, 2) m omega^2 r^2
$

is constant, yet it is _not_ the kinetic energy. The true energy $frac(1, 2) m (dot(r)^2 + r^2 omega^2)$ grows, because the rotating wire does work on the bead. When the constraints do not involve $t$, $T$ is a homogeneous quadratic form in the velocities and $h$ coincides with $T + V$.
