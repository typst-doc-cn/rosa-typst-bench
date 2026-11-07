
# Generalized Coordinates and Lagrange's Equations

A holonomic system of $N$ particles is one whose configuration at each instant can be fixed by $n$ independent quantities $q_1, \dots, q_n$, the *generalized coordinates*, so that

$$
\mathbf{r}_i = \mathbf{r}_i(q_1, \dots, q_n, t), \qquad i = 1, \dots, N.
$$

For a free particle $n = 3N$; a rigid body contributes six; a bead on a wire contributes one. The advantage is that the unknown reactions of the constraints never appear, because a constraint force does no work in any displacement that respects the constraint.

## Virtual work and the central identity

Let $\delta q_r$ be an infinitesimal, instantaneous change of the coordinates, the time being held fixed. The corresponding displacement of particle $i$ is

$$
\delta \mathbf{r}_i = \sum_{r=1}^{n} \frac{\partial \mathbf{r}_i}{\partial q_r}\,\delta q_r .
$$

Because the constraints do no work under such a displacement, Newton's second law for the system is equivalent to

$$
\sum_{i=1}^{N} \left( m_i \ddot{\mathbf{r}}_i - \mathbf{F}_i \right) \cdot \delta \mathbf{r}_i = 0
$$

for every admissible $\delta q_1, \dots, \delta q_n$. Now

$$
\dot{\mathbf{r}}_i = \sum_{r} \frac{\partial \mathbf{r}_i}{\partial q_r}\,\dot{q}_r + \frac{\partial \mathbf{r}_i}{\partial t},
$$

so the partial derivatives satisfy the two identities

$$
\frac{\partial \dot{\mathbf{r}}_i}{\partial \dot{q}_r} = \frac{\partial \mathbf{r}_i}{\partial q_r},
\qquad
\frac{d}{dt}\!\left( \frac{\partial \mathbf{r}_i}{\partial q_r} \right) = \frac{\partial \dot{\mathbf{r}}_i}{\partial q_r}.
$$

Substituting these, the inertial term becomes

$$
\sum_i m_i \ddot{\mathbf{r}}_i \cdot \frac{\partial \mathbf{r}_i}{\partial q_r}
= \frac{d}{dt}\!\left( \frac{\partial T}{\partial \dot{q}_r} \right) - \frac{\partial T}{\partial q_r},
$$

where $T = \tfrac{1}{2}\sum_i m_i \dot{\mathbf{r}}_i^{\,2}$ is the kinetic energy. Writing $Q_r = \sum_i \mathbf{F}_i \cdot \partial \mathbf{r}_i / \partial q_r$ for the generalized force, the vanishing of the virtual work gives the **Lagrange equations**

$$
\frac{d}{dt}\!\left( \frac{\partial T}{\partial \dot{q}_r} \right) - \frac{\partial T}{\partial q_r} = Q_r, \qquad r = 1, \dots, n.
$$

For a conservative field $Q_r = -\partial V / \partial q_r$, and with the Lagrangian $L = T - V$,

$$
\boxed{\;\frac{d}{dt}\!\left( \frac{\partial L}{\partial \dot{q}_r} \right) - \frac{\partial L}{\partial q_r} = 0\;}
$$

These $n$ second-order equations determine the motion given $2n$ initial data. Equivalently, they are the Euler–Lagrange equations of **Hamilton's principle**:

$$
\delta \int_{t_1}^{t_2} L(q, \dot{q}, t)\, dt = 0
$$

among all curves with the same endpoints and the same terminal times.

## Worked example: the planar pendulum

A bob of mass $m$ on a light rod of length $l$, with $\theta$ measured from the downward vertical, has $T = \tfrac{1}{2} m l^2 \dot{\theta}^2$ and $V = -m g l \cos\theta$, hence

$$
L = \tfrac{1}{2} m l^2 \dot{\theta}^2 + m g l \cos\theta .
$$

The single equation is $\frac{d}{dt}(m l^2 \dot{\theta}) + m g l \sin\theta = 0$, that is

$$
\ddot{\theta} + \frac{g}{l}\sin\theta = 0 .
$$

Linearizing about $\theta = 0$ gives $\ddot{\theta} + (g/l)\theta = 0$ and the period $2\pi\sqrt{l/g}$.

## Time-dependent constraints

Suppose a bead slides on a straight wire that rotates about a fixed vertical axis with constant angular velocity $\omega$, the bead being at distance $r$ along the wire. Then $T = \tfrac{1}{2} m (\dot{r}^2 + r^2 \omega^2)$ and $V = 0$, so

$$
L = \tfrac{1}{2} m \dot{r}^2 + \tfrac{1}{2} m \omega^2 r^2 .
$$

Lagrange's equation gives $\ddot{r} = \omega^2 r$, with solution $r = A\cosh \omega t + B\sinh \omega t$: the bead flies outward. Note that here $L$ has no explicit time dependence, so the quantity

$$
h = \dot{r}\frac{\partial L}{\partial \dot{r}} - L = \tfrac{1}{2} m \dot{r}^2 - \tfrac{1}{2} m \omega^2 r^2
$$

is constant, yet it is *not* the kinetic energy. The true energy $\tfrac{1}{2}m(\dot r^2 + r^2\omega^2)$ grows, because the rotating wire does work on the bead. When the constraints do not involve $t$, $T$ is a homogeneous quadratic form in the velocities and $h$ coincides with $T + V$.
