# Clohessy–Wiltshire (Hill) linearized relative orbital equations

Linearizing the exact LVLH relative equations about a circular target orbit of radius $r_0 > 0$ and mean motion $n = \sqrt{\mu/r_0^3} > 0$ yields the constant-coefficient Clohessy–Wiltshire system $\ddot x - 2n\dot y - 3n^2 x = a_x$, $\ddot y + 2n\dot x = a_y$, $\ddot z + n^2 z = a_z$.

Consider a target spacecraft on a circular Keplerian orbit of radius $r_0 > 0$ about a primary of gravitational parameter $\mu > 0$, with constant orbital mean motion $n = \sqrt{\mu / r_0^3} > 0$ ($\dot\nu \equiv n$, $\ddot\nu \equiv 0$). Let $\rho = (x, y, z)^\top$ be the chaser position relative to the target in the rotating LVLH frame with specific control acceleration $a = (a_x, a_y, a_z)^\top$.

**Theorem (Clohessy–Wiltshire / Hill linearization).** For $\|\rho\| < r_0$, the first-order Fréchet expansion of the differential inverse-square gravity term about $\rho = 0$ satisfies

$$
-\frac{\mu (r_0\hat e_r + \rho)}{\|r_0\hat e_r + \rho\|^3} + \frac{\mu}{r_0^2}\hat e_r = n^2\bigl(2x\,\hat e_r - y\,\hat e_\theta - z\,\hat e_h\bigr) + O\!\left(n^2 \frac{\|\rho\|^2}{r_0}\right).
$$

Combining this gravity-gradient linearization with the centrifugal acceleration $n^2(x\hat e_r + y\hat e_\theta)$ and Coriolis acceleration $2n(\dot y\hat e_r - \dot x\hat e_\theta)$ yields the **Clohessy–Wiltshire (CW)** (or **Hill**) linear relative equations of motion:

$$
\ddot x - 2n\dot y - 3n^2 x = a_x, \qquad \ddot y + 2n\dot x = a_y, \qquad \ddot z + n^2 z = a_z.
$$

In particular, the out-of-plane cross-track coordinate $z(t)$ decouples completely from the in-plane coordinates $(x(t), y(t))$ as a forced simple harmonic oscillator of frequency $n$.

**Proof.** Let $f(\rho) = -\mu (r_0\hat e_r + \rho) \|r_0\hat e_r + \rho\|^{-3}$ on the open ball $\{\|\rho\| < r_0\}$. Computing the Jacobian at $\rho = 0$ gives

$$
Df(0) = -\frac{\mu}{r_0^3}\bigl(I_3 - 3\hat e_r\hat e_r^\top\bigr) = n^2 \operatorname{diag}(2, -1, -1).
$$

Substituting the first-order Taylor expansion $f(\rho) - f(0) = n^2(2x, -y, -z)^\top + O(n^2\|\rho\|^2/r_0)$ into the exact nonlinear LVLH equations with $\dot\nu = n$ and $\ddot\nu = 0$ moves $2n^2 x$ to the left-hand side of the $x$-equation (combining with $-n^2 x$ to give $-3n^2 x$), cancels $-n^2 y$ on both sides of the $y$-equation, and yields $+n^2 z$ on the left-hand side of the $z$-equation.

## Depends on

- [Circular-orbit speed v = √(GM/r)](../kepler-s-third-law-for-circular-orbits/kepler-circular-speed.md)
- [Kepler's third law T² = 4π²r³/(GM) for a circular orbit](../kepler-s-third-law-for-circular-orbits/kepler-third-law.md)
- [Exact nonlinear relative orbital equations in the rotating LVLH frame](nonlinear-relative-orbital-equations-in-lvlh-frame.md)

## Proof depends on

- [Circular-orbit speed v = √(GM/r)](../kepler-s-third-law-for-circular-orbits/kepler-circular-speed.md)
- [Exact nonlinear relative orbital equations in the rotating LVLH frame](nonlinear-relative-orbital-equations-in-lvlh-frame.md)

## Sources

- W. H. Clohessy and R. S. Wiltshire, *Terminal guidance system for satellite rendezvous*, Journal of the Aerospace Sciences 27(9) (1960), 653–658, [doi:10.2514/8.8704](https://doi.org/10.2514/8.8704), Eqs. (6)–(8).
- G. W. Hill, *Researches in the lunar theory*, American Journal of Mathematics 1(1) (1878), 5–26, [doi:10.2307/2369430](https://doi.org/10.2307/2369430), Section I.
- H. D. Curtis, *Orbital Mechanics for Engineering Students*, 4th edition, Butterworth-Heinemann / Elsevier, 2020, [doi:10.1016/C2016-0-02107-1](https://doi.org/10.1016/C2016-0-02107-1), Section 7.4 (Clohessy–Wiltshire equations).
