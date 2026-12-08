# Clohessy–Wiltshire secular drift invariant and bounded 2:1 periodic relative orbit

Along every unforced Clohessy–Wiltshire trajectory with $n > 0$, the quantity $c = 2n x(t) + \dot y(t)$ is invariant, and $c = 0$ is necessary and sufficient for boundedness (equivalently $2\pi/n$-periodicity), yielding a 2:1 retrograde in-plane relative ellipse and decoupled harmonic cross-track oscillation.

Consider the unforced Clohessy–Wiltshire relative orbital equations with mean motion $n > 0$:

$$
\ddot x - 2n\dot y - 3n^2 x = 0, \qquad \ddot y + 2n\dot x = 0, \qquad \ddot z + n^2 z = 0,
$$

with initial conditions $(x(0), y(0), z(0), \dot x(0), \dot y(0), \dot z(0)) = (x_0, y_0, z_0, \dot x_0, \dot y_0, \dot z_0) \in \mathbb{R}^6$. Define the **secular drift invariant**

$$
c = 2n x_0 + \dot y_0.
$$

**Theorem (Worked capstone: exact boundedness and 2:1 periodic relative ellipse).**
1. **First integral.** For all $t \in \mathbb{R}$, $2n x(t) + \dot y(t) = c$.
2. **Necessary and sufficient boundedness / periodicity criterion.** The trajectory $(x(t), y(t), z(t))$ is bounded on $\mathbb{R}$ (equivalently, bounded on $[0, \infty)$, or periodic with orbital period $T = 2\pi / n$) if and only if $c = 0$, i.e., $\dot y_0 = -2n x_0$.
3. **2:1 retrograde relative ellipse and decoupled out-of-plane motion.** Whenever $c = 0$, setting $y_c = y_0 - \frac{2\dot x_0}{n}$, the exact solution for all $t \in \mathbb{R}$ is

$$
x(t) = x_0 \cos(nt) + \frac{\dot x_0}{n}\sin(nt), \qquad y(t) = y_c - 2 x_0 \sin(nt) + \frac{2\dot x_0}{n}\cos(nt),
$$

$$
z(t) = z_0 \cos(nt) + \frac{\dot z_0}{n}\sin(nt).
$$

In the $(x, y)$ orbital plane, $(x(t), y(t))$ traverses a centered 2:1 retrograde ellipse about $(0, y_c)$ with radial semi-axis $A = \sqrt{x_0^2 + (\dot x_0/n)^2}$ and along-track semi-axis $2A$:

$$
\frac{x(t)^2}{A^2} + \frac{(y(t) - y_c)^2}{(2A)^2} = 1 \qquad (\text{when } A > 0),
$$

traversed clockwise in the $(x, y)$ plane (opposite to the target's orbital angular momentum). In the canonical zero-initial-radial-and-cross-track-rate specialization $\dot x_0 = 0$ and $\dot z_0 = 0$ (so $y_c = y_0$), this simplifies directly to

$$
x(t) = x_0 \cos(nt), \qquad y(t) = y_c - 2 x_0 \sin(nt), \qquad z(t) = z_0 \cos(nt).
$$

**Proof.** Differentiating $2n x(t) + \dot y(t)$ gives $2n\dot x + \ddot y = 0$, proving $2n x(t) + \dot y(t) \equiv c$ for all $t \in \mathbb{R}$. From the closed-form CW state-transition matrix, collecting the linear-in-$t$ terms in $y(t)$ gives the exact decomposition

$$
y(t) = y_0 - \frac{2\dot x_0}{n} - 3c\,t + \left(6 x_0 + \frac{4\dot y_0}{n}\right)\sin(nt) + \frac{2\dot x_0}{n}\cos(nt),
$$

while $x(t) = \frac{2c}{n} + \bigl(x_0 - \frac{2c}{n}\bigr)\cos(nt) + \frac{\dot x_0}{n}\sin(nt)$ and $z(t) = z_0\cos(nt) + \frac{\dot z_0}{n}\sin(nt)$ are bounded and $2\pi/n$-periodic for every initial state. Therefore $y(t)$ is the sum of a bounded $2\pi/n$-periodic trigonometric function and the linear secular term $-3c\,t$. Hence $(x(t), y(t), z(t))$ is bounded on $\mathbb{R}$ (or $[0, \infty)$) if and only if $-3c = 0$, i.e., $c = 0$, in which case every coordinate is $2\pi/n$-periodic. Substituting $\dot y_0 = -2n x_0$ into the explicit formulas cancels $-3c\,t$ and reduces $6 x_0 + 4\dot y_0 / n = -2 x_0$, yielding $x(t) = x_0\cos(nt) + \frac{\dot x_0}{n}\sin(nt)$ and $y(t) - y_c = -2 x_0\sin(nt) + \frac{2\dot x_0}{n}\cos(nt)$. Squaring and adding $x(t)^2 + \frac{1}{4}(y(t) - y_c)^2 = x_0^2 + (\dot x_0/n)^2 = A^2$ establishes the exact 2:1 ellipse, and evaluating $x\dot y - (y - y_c)\dot x = -2n A^2 \le 0$ proves retrograde sense in the $(x, y)$ plane.

## Depends on

- [Clohessy–Wiltshire (Hill) linearized relative orbital equations](clohessy-wiltshire-linearized-relative-equations.md)
- [Closed-form Clohessy–Wiltshire state-transition matrix](clohessy-wiltshire-state-transition-matrix.md)

## Proof depends on

- [Closed-form Clohessy–Wiltshire state-transition matrix](clohessy-wiltshire-state-transition-matrix.md)

## Sources

- W. H. Clohessy and R. S. Wiltshire, *Terminal guidance system for satellite rendezvous*, Journal of the Aerospace Sciences 27(9) (1960), 653–658, [doi:10.2514/8.8704](https://doi.org/10.2514/8.8704), Section 'Relative Motion Equations'.
- W. Fehse, *Automated Rendezvous and Docking of Spacecraft*, Cambridge University Press, 2003, [doi:10.1017/CBO9780511543388](https://doi.org/10.1017/CBO9780511543388), Section 3.3.3 (Natural periodic relative orbits and the no-drift condition).
- K. T. Alfriend, S. R. Vadali, P. Gurfil, J. P. How, and L. S. Breger, *Spacecraft Formation Flying: Dynamics, Control and Navigation*, Butterworth-Heinemann / Elsevier, 2010, [doi:10.1016/C2009-0-17485-8](https://doi.org/10.1016/C2009-0-17485-8), Section 5.2 (Bounded relative motion condition).
