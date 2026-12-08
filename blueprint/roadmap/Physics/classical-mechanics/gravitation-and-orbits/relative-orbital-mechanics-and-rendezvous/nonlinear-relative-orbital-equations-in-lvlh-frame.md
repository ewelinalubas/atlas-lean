# Exact nonlinear relative orbital equations in the rotating LVLH frame

Resolved in the target's rotating LVLH frame $(\hat e_r, \hat e_\theta, \hat e_h)$, the relative position $\rho = (x, y, z)^\top$ of a thrusting chaser spacecraft satisfies exact coupled second-order differential equations combining Coriolis, Euler, centrifugal, and differential inverse-square gravity terms.

Let a target spacecraft follow a non-rectilinear Keplerian orbit of scalar radius $r_t(t) = \|r_t(t)\| > 0$ and true-anomaly rate $\dot\nu(t) = h / r_t(t)^2 > 0$ under central gravitational parameter $\mu > 0$. Let a chaser spacecraft at inertial position $r_c(t) = r_t(t) + \rho(t) \neq 0$ experience inverse-square gravity plus specific control/perturbing acceleration $a(t) = (a_x, a_y, a_z)^\top$ resolved in the target LVLH frame $\mathcal{L}(t)$, so that $\ddot r_c = -\mu r_c / \|r_c\|^3 + a_{\mathcal{I}}$. Write $\rho(t) = x(t)\hat e_r(t) + y(t)\hat e_\theta(t) + z(t)\hat e_h$, and let $r_c = \sqrt{(r_t + x)^2 + y^2 + z^2} > 0$.

**Theorem (Exact nonlinear LVLH relative equations).** Along every $C^2$ trajectory avoiding the attracting primary ($r_c(t) > 0$), the LVLH relative coordinates $(x, y, z)$ satisfy

$$
\ddot x - 2\dot\nu \dot y - \ddot\nu y - \dot\nu^2 x = -\frac{\mu (r_t + x)}{\bigl((r_t + x)^2 + y^2 + z^2\bigr)^{3/2}} + \frac{\mu}{r_t^2} + a_x,
$$

$$
\ddot y + 2\dot\nu \dot x + \ddot\nu x - \dot\nu^2 y = -\frac{\mu y}{\bigl((r_t + x)^2 + y^2 + z^2\bigr)^{3/2}} + a_y,
$$

$$
\ddot z = -\frac{\mu z}{\bigl((r_t + x)^2 + y^2 + z^2\bigr)^{3/2}} + a_z.
$$

**Proof.** By the rotating-frame acceleration transport theorem applied to $r_c = (r_t + x)\hat e_r + y\hat e_\theta + z\hat e_h$ with angular velocity $\omega_{\mathcal{L}} = \dot\nu \hat e_h$ and angular acceleration $\dot\omega_{\mathcal{L}} = \ddot\nu \hat e_h$, the inertial acceleration of the chaser in LVLH components is

$$
\ddot r_c = \bigl(\ddot r_t + \ddot x - 2\dot\nu(\dot y) - \ddot\nu y - \dot\nu^2(r_t + x)\bigr)\hat e_r + \bigl(\ddot y + 2\dot\nu(\dot r_t + \dot x) + \ddot\nu(r_t + x) - \dot\nu^2 y\bigr)\hat e_\theta + \ddot z\,\hat e_h.
$$

For the Keplerian target, the radial and transverse equations of motion satisfy $\ddot r_t - r_t \dot\nu^2 = -\mu / r_t^2$ and $r_t \ddot\nu + 2\dot r_t \dot\nu = \frac{1}{r_t}\frac{d}{dt}(r_t^2 \dot\nu) = 0$. Subtracting these two identities cancels $\ddot r_t - r_t\dot\nu^2 + \mu/r_t^2 = 0$ and $2\dot\nu\dot r_t + \ddot\nu r_t = 0$, leaving the exact three scalar equations above.

## Depends on

- [Inverse-square field (μ/‖r‖³) r, outward for μ > 0](../lipschitz-bounds-for-the-inverse-square-field/inverse-square-field.md)
- [Algebraic decomposition of the acceleration in a rotating frame](../../rigid-bodies-and-mechanisms/rotating-frames-and-the-coriolis-force/rotating-acceleration-decomposition.md)
- [Coriolis and centripetal terms from the frame transport law](../../rigid-bodies-and-mechanisms/rotating-frames-and-the-coriolis-force/rotating-acceleration-has-deriv-at.md)
- [Rotating Local-Vertical Local-Horizontal (Hill) orbital reference frame](lvlh-hill-rotating-reference-frame.md)

## Proof depends on

- [Inverse-square field (μ/‖r‖³) r, outward for μ > 0](../lipschitz-bounds-for-the-inverse-square-field/inverse-square-field.md)
- [Algebraic decomposition of the acceleration in a rotating frame](../../rigid-bodies-and-mechanisms/rotating-frames-and-the-coriolis-force/rotating-acceleration-decomposition.md)
- [Coriolis and centripetal terms from the frame transport law](../../rigid-bodies-and-mechanisms/rotating-frames-and-the-coriolis-force/rotating-acceleration-has-deriv-at.md)
- [Rotating Local-Vertical Local-Horizontal (Hill) orbital reference frame](lvlh-hill-rotating-reference-frame.md)

## Sources

- H. Schaub and J. L. Junkins, *Analytical Mechanics of Space Systems*, 4th edition, AIAA, 2018, [doi:10.2514/4.105210](https://doi.org/10.2514/4.105210), Section 14.2, Eq. (14.13) (Exact nonlinear relative equations of motion).
- K. T. Alfriend, S. R. Vadali, P. Gurfil, J. P. How, and L. S. Breger, *Spacecraft Formation Flying: Dynamics, Control and Navigation*, Butterworth-Heinemann / Elsevier, 2010, [doi:10.1016/C2009-0-17485-8](https://doi.org/10.1016/C2009-0-17485-8), Section 5.1.
