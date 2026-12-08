# Schweighart–Sedwick constant-coefficient J2-perturbed linear relative motion model

The Schweighart–Sedwick model is defined as a constant-coefficient $J_2$-modified linear relative motion system parameterized by the dimensionless oblateness factor $s = \frac{3 J_2 R^2}{8 r_0^2}(1 + 3\cos 2i)$ and shifted orbital rate $c = \sqrt{1 + s}$.

Consider a circular reference orbit of radius $r_0 > 0$, inclination $i_{\mathrm{ref}}$, and Keplerian mean motion $n = \sqrt{\mu / r_0^3} > 0$ about an oblate body with equatorial radius $R > 0$ and oblateness coefficient $J_2 \ge 0$ satisfying $-1 < s < 1$, where the **Schweighart–Sedwick oblateness parameters** are

$$
s = \frac{3 J_2 R^2}{8 r_0^2}\bigl(1 + 3\cos(2 i_{\mathrm{ref}})\bigr), \qquad c = \sqrt{1 + s} > 0.
$$

Note that $s > 0$ for inclinations with $|\cos i_{\mathrm{ref}}| > \sqrt{1/3}$ ($i_{\mathrm{ref}} \lesssim 54.74^\circ$ or $i_{\mathrm{ref}} \gtrsim 125.26^\circ$) and $s < 0$ for high-inclination, polar, and sun-synchronous orbits ($54.74^\circ < i_{\mathrm{ref}} < 125.26^\circ$).

In the $J_2$-precessing reference LVLH frame rotating at mean argument-of-latitude rate $n c$ with nodal regression matched to the reference orbit, the **Schweighart–Sedwick constant-coefficient linear relative motion equations** for $(x, y, z)$ with specific control acceleration $(a_x, a_y, a_z)$ are

$$
\ddot x - 2(nc)\dot y - (5c^2 - 2)n^2 x = a_x, \qquad \ddot y + 2(nc)\dot x = a_y, \qquad \ddot z + q^2 z = 2 l q \cos(q t + \phi_0) + a_z,
$$

where $q > 0$ is the $J_2$-shifted cross-track oscillation frequency and $l, \phi_0$ encode the harmonic differential nodal-precession forcing determined by the initial cross-track state and differential inclination (Schweighart & Sedwick 2002, Eqs. (24)–(29)).

When $J_2 = 0$, we have $s = 0$, $c = 1$, $q = n$, $l = 0$, and $5c^2 - 2 = 3$, recovering the unperturbed Clohessy–Wiltshire equations identically. Whenever $-1 < s < 1$ (so $0 < c^2 < 2$) and $5c^2 \neq 2$, integrating the unforced along-track equation gives the first integral $c_{\mathrm{SS}} = 2nc x + \dot y = 2nc x_0 + \dot y_0$; substituting into the radial equation yields $\ddot x + (2 - c^2)n^2 x = 2nc\,c_{\mathrm{SS}}$ with shifted in-plane natural frequency $\omega_{\mathrm{in}} = n\sqrt{2 - c^2} = n\sqrt{1 - s} > 0$ and orbit-averaged along-track drift rate $\langle \dot y \rangle = c_{\mathrm{SS}}\frac{2 - 5c^2}{2 - c^2}$, so bounded periodic in-plane motion holds if and only if $c_{\mathrm{SS}} = 2nc x_0 + \dot y_0 = 0$.

## Depends on

- [J2 perturbing acceleration of an axially symmetric body](../lipschitz-bounds-for-the-inverse-square-field/j2-accel.md)
- [Clohessy–Wiltshire (Hill) linearized relative orbital equations](clohessy-wiltshire-linearized-relative-equations.md)
- [First-order J2 secular nodal regression and apsidal precession rates](j2-secular-nodal-and-apsidal-precession-rates.md)

## Proof depends on

- [J2 perturbing acceleration of an axially symmetric body](../lipschitz-bounds-for-the-inverse-square-field/j2-accel.md)
- [Clohessy–Wiltshire (Hill) linearized relative orbital equations](clohessy-wiltshire-linearized-relative-equations.md)

## Sources

- S. A. Schweighart and R. J. Sedwick, *High-fidelity linearized J2 model for satellite formation flight*, Journal of Guidance, Control, and Dynamics 25(6) (2002), 1073–1080, [doi:10.2514/2.4986](https://doi.org/10.2514/2.4986), Sections II–IV.
- K. T. Alfriend, S. R. Vadali, P. Gurfil, J. P. How, and L. S. Breger, *Spacecraft Formation Flying: Dynamics, Control and Navigation*, Butterworth-Heinemann / Elsevier, 2010, [doi:10.1016/C2009-0-17485-8](https://doi.org/10.1016/C2009-0-17485-8), Section 6.4 (Schweighart–Sedwick model).
