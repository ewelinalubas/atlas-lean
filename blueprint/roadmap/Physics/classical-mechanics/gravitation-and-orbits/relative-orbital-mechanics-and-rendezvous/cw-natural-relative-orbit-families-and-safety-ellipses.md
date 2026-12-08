# Natural Clohessy–Wiltshire relative orbit families and passively safe ellipses

Unforced Clohessy–Wiltshire solutions include four canonical relative trajectory families — centered 2:1 football orbits, v-bar station-keeping points, drifting teardrop/hopping arcs, and passively safe E/I-vector-separated walking safety ellipses avoiding target collision.

Parameterize any unforced Clohessy–Wiltshire trajectory with mean motion $n > 0$ using its secular invariant $c = 2n x_0 + \dot y_0$, in-plane radial amplitude $A = \sqrt{(x_0 - 2c/n)^2 + (\dot x_0/n)^2} \ge 0$, in-plane phase $\alpha$, out-of-plane amplitude $B = \sqrt{z_0^2 + (\dot z_0/n)^2} \ge 0$, and out-of-plane phase $\beta$:

$$
x(t) = \frac{2c}{n} + A\cos(nt + \alpha), \qquad y(t) = y_c - 3c\,t - 2A\sin(nt + \alpha), \qquad z(t) = B\cos(nt + \beta).
$$

Four fundamental **natural relative orbit families** arise in rendezvous and formation flying (alongside general off-centered ellipses $c = 0, A > 0, y_c \neq 0$ and pure co-circular drift $A = 0, c \neq 0$):

1. **V-bar station-keeping point:** $c = 0$, $A = 0$, $B = 0$, yielding the stationary equilibrium $(0, y_c, 0)^\top$ along the target's velocity vector.
2. **Centered 2:1 football (relative ellipse) orbit:** $c = 0$, $A > 0$, $y_c = 0$, enclosing the target with radial clearance $A$ and along-track semi-axis $2A$.
3. **Teardrop / hopping drift orbit:** $c \neq 0$, $A > 0$, tracing a trochoid in the $(x, y)$ plane with net along-track displacement $-6\pi c / n$ per orbital period: the curve has cusps (cycloid hops) when $|3c| = 2nA$, self-intersecting prolate loops (teardrops) when $0 < |3c| < 2nA$, and non-looping curtate waves when $|3c| > 2nA$.
4. **Passively safe walking safety ellipse (relative E/I-vector separation):** choosing nonzero amplitudes $A > 0$, $B > 0$ with phase separation $\Delta\psi = \beta - \alpha$ gives the radial–cross-track projection

$$
\frac{(x - 2c/n)^2}{A^2} + \frac{z^2}{B^2} - \frac{2(x - 2c/n)z}{AB}\cos\Delta\psi = \sin^2\Delta\psi.
$$

When $c = 0$ and $\cos\Delta\psi = 0$ ($\Delta\psi = \pm \pi/2$, parallel/antiparallel relative eccentricity and inclination vectors), the $(x, z)$-distance from the along-track axis satisfies $\min_{t \in \mathbb{R}} \sqrt{x(t)^2 + z(t)^2} = \min(A, B) > 0$. More generally, with $\cos\Delta\psi = 0$ (so the $(x, z)$-ellipse is centered at $(2c/n, 0)$ with principal semi-axes $A$ and $B$), whenever $|2c/n| < A$ the origin $(x, z) = (0, 0)$ lies strictly inside the $(x, z)$-ellipse and the radial–cross-track miss distance $\min_{t \in \mathbb{R}} \sqrt{x(t)^2 + z(t)^2}$ remains strictly positive, guaranteeing clearance from the target even under along-track timing or drag-induced drift.

## Depends on

- [Clohessy–Wiltshire secular drift invariant and bounded 2:1 periodic relative orbit](cw-secular-drift-invariant-and-bounded-periodic-orbit-criterion.md)
- [Unbounded along-track secular drift under radial-offset mismatch in Clohessy–Wiltshire motion](cw-radial-offset-secular-drift-hypothesis-removal.md)

## Proof depends on

- [Clohessy–Wiltshire secular drift invariant and bounded 2:1 periodic relative orbit](cw-secular-drift-invariant-and-bounded-periodic-orbit-criterion.md)

## Sources

- W. Fehse, *Automated Rendezvous and Docking of Spacecraft*, Cambridge University Press, 2003, [doi:10.1017/CBO9780511543388](https://doi.org/10.1017/CBO9780511543388), Section 3.3.3–3.3.5 (Football, teardrop, and walking safety-ellipse orbits).
- S. D'Amico and O. Montenbruck, *Proximity operations of formation-flying spacecraft using an eccentricity/inclination vector separation*, Journal of Guidance, Control, and Dynamics 29(3) (2006), 554–563, [doi:10.2514/1.15114](https://doi.org/10.2514/1.15114), Sections II–III (Minimum radial–cross-track separation).
