# Unbounded along-track secular drift under radial-offset mismatch in Clohessy–Wiltshire motion

Dropping the zero-drift invariant $c = 2n x_0 + \dot y_0 = 0$ produces unbounded linear along-track drift $y_{\mathrm{sec}}(t) = -3c\,t$: imparting a radial offset $\delta x \neq 0$ with $\dot x_0 = \dot y_0 = 0$ gives $c = 2n\,\delta x$ and $y(t) = y_0 - 6n\,\delta x\,t + 6\delta x\sin(nt)$, so a higher chaser lags behind the target.

Consider the unforced Clohessy–Wiltshire system with mean motion $n > 0$ and general secular invariant $c = 2n x_0 + \dot y_0 \in \mathbb{R}$.

**Theorem (Hypothesis-removal check: secular along-track drift).**
1. **General unbounded drift for $c \neq 0$.** Whenever $c = 2n x_0 + \dot y_0 \neq 0$, the along-track coordinate satisfies

$$
y(t) = y_0 - \frac{2\dot x_0}{n} - 3c\,t + \left(6 x_0 + \frac{4\dot y_0}{n}\right)\sin(nt) + \frac{2\dot x_0}{n}\cos(nt),
$$

so $|y(t)| \to \infty$ linearly as $|t| \to \infty$ at exact orbit-averaged drift rate $\langle \dot y \rangle = -3c$ (negative when $c > 0$, positive when $c < 0$).
2. **Pure radial offset with zero initial relative velocity.** Imparting a radial mismatch $x(0) = \delta x \neq 0$ with $\dot x(0) = 0$ and $\dot y(0) = 0$ gives $c = 2n\,\delta x \neq 0$ and exact in-plane solution

$$
x(t) = \delta x\bigl(4 - 3\cos(nt)\bigr), \qquad y(t) = y_0 - 6n\,\delta x\,t + 6\,\delta x\sin(nt),
$$

drifting backwards along-track at rate $-3c = -6n\,\delta x$ for $\delta x > 0$ while oscillating radially between $\delta x$ and $7\,\delta x$ (because zero LVLH velocity at radius $r_0 + \delta x$ corresponds to a super-circular inertial speed $(r_0 + \delta x)n$, placing the chaser at periapsis of a larger eccentric orbit whose semi-major axis exceeds $r_0$ by $4\,\delta x$).
3. **Co-circular higher-orbit comparison.** Placing the chaser instead on a circular orbit of radius $r_0 + \delta x$ ($\dot x(0) = 0$, $\dot y(0) = -\frac{3}{2}n\,\delta x$) gives $c = \frac{1}{2}n\,\delta x \neq 0$, constant radial offset $x(t) \equiv \delta x$, and pure linear lag $y(t) = y_0 - \frac{3}{2}n\,\delta x\,t$ (matching the linearized Keplerian mean-motion difference $r_0 \Delta n = -\frac{3}{2}n\,\delta x$); similarly, matching the target's inertial tangential speed ($\dot y(0) = -n\,\delta x$, $c = n\,\delta x$) yields $y(t) = y_0 - 3n\,\delta x\,t + 2\,\delta x\sin(nt)$. In all three positive radial-offset regimes ($\delta x > 0$), $c > 0$ and the higher chaser lags behind the target because a larger semi-major axis has a longer orbital period.

**Proof.** All three formulas follow directly by substituting the stated initial conditions into the closed-form CW state-transition matrix. For part 1, the trigonometric terms are bounded in magnitude by $B = \bigl|6x_0 + 4\dot y_0/n\bigr| + |2\dot x_0/n|$, whence $|y(t)| \ge 3|c|\,|t| - |y_0 - 2\dot x_0/n| - B \to \infty$ as $|t| \to \infty$. Substituting $(x_0, \dot x_0, \dot y_0) = (\delta x, 0, 0)$ gives $x(t) = (4 - 3\cos(nt))\delta x$ and $y(t) = y_0 + 6(\sin(nt) - nt)\delta x$; substituting $(\delta x, 0, -\frac{3}{2}n\,\delta x)$ cancels the $\cos(nt)$ and $\sin(nt)$ terms identically, leaving $x(t) \equiv \delta x$ and $y(t) = y_0 - \frac{3}{2}n\,\delta x\,t$; substituting $(\delta x, 0, -n\,\delta x)$ gives $c = n\,\delta x$ and $y(t) = y_0 - 3n\,\delta x\,t + 2\,\delta x\sin(nt)$.

## Depends on

- [Closed-form Clohessy–Wiltshire state-transition matrix](clohessy-wiltshire-state-transition-matrix.md)
- [Clohessy–Wiltshire secular drift invariant and bounded 2:1 periodic relative orbit](cw-secular-drift-invariant-and-bounded-periodic-orbit-criterion.md)

## Proof depends on

- [Closed-form Clohessy–Wiltshire state-transition matrix](clohessy-wiltshire-state-transition-matrix.md)
- [Clohessy–Wiltshire secular drift invariant and bounded 2:1 periodic relative orbit](cw-secular-drift-invariant-and-bounded-periodic-orbit-criterion.md)

## Sources

- W. Fehse, *Automated Rendezvous and Docking of Spacecraft*, Cambridge University Press, 2003, [doi:10.1017/CBO9780511543388](https://doi.org/10.1017/CBO9780511543388), Section 3.3.2–3.3.3 (Along-track drift under radial offset and semi-major axis mismatch).
- H. D. Curtis, *Orbital Mechanics for Engineering Students*, 4th edition, Butterworth-Heinemann / Elsevier, 2020, [doi:10.1016/C2016-0-02107-1](https://doi.org/10.1016/C2016-0-02107-1), Section 7.4–7.5.
