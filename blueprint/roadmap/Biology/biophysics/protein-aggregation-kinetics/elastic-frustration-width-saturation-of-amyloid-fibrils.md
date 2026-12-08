# Elastic-frustration lateral width saturation of twisted amyloid fibrils

Balancing lateral surface tension $2\gamma/R$ against fixed-twist shear frustration $c_{\mathrm{tw}} R^2$ produces a unique finite equilibrium fibril radius $R^* = (\gamma/c_{\mathrm{tw}})^{1/3}$, whereas relaxing the twist rate $\Omega \to 0$ drives a morphological escape to untwisted macroscopic crystals.

**Theorem.** Let $\gamma > 0$, $G_{\mathrm{eff}} > 0$, $K_t > 0$, $\Omega_0 \neq 0$, and $c_{\mathrm{tw}} = \frac{1}{4} G_{\mathrm{eff}} \Omega_0^2 > 0$, and consider the fixed-twist shear-frustrated amyloid fibril excess free-energy density $f_{\mathrm{ex}}(R) = \frac{2\gamma}{R} + c_{\mathrm{tw}} R^2$ for $R \in (0, \infty)$.

**1. (Self-limiting fibril radius.)** Applying the quadratic frustrated-assembly minimization theorem with effective surface-tension coefficient $\tilde\gamma = 2\gamma > 0$ and frustration modulus $c_{\mathrm{tw}} > 0$, $f_{\mathrm{ex}}$ is strictly convex on $(0, \infty)$ and attains its unique global minimum at the finite saturated fibril radius

$$
R^* = \left(\frac{\gamma}{c_{\mathrm{tw}}}\right)^{1/3} > 0, \qquad f_{\mathrm{ex}}(R^*) = 3\bigl(c_{\mathrm{tw}} \gamma^2\bigr)^{1/3} > 0, \qquad f_{\mathrm{ex}}''(R^*) = 6 c_{\mathrm{tw}} > 0.
$$

(In the fixed-twist stretch-frustrated quartic regime $\alpha = 4$ with $c_{\mathrm{st}} = \frac{1}{96} Y_{\mathrm{eff}} \Omega_0^4 > 0$, the general power-law scaling theorem yields $R_{\mathrm{st}}^* = (\gamma / (2 c_{\mathrm{st}}))^{1/5}$.)

**2. (Untwisting escape threshold.)** If the protofilaments can instead untwist completely ($\Omega = 0$) into an unfrustrated crystalline polymorph at elastic untwisting penalty $\Delta\varepsilon_{\mathrm{untw}} = \frac{1}{2} K_t \Omega_0^2 > 0$, then in the shear-frustrated regime the finite-radius twisted fibril has strictly lower free energy than the untwisted bulk crystal if and only if

$$
3\bigl(c_{\mathrm{tw}} \gamma^2\bigr)^{1/3} < \frac{1}{2} K_t \Omega_0^2,
$$

with a discontinuous transition to runaway lateral coarsening ($R \to \infty$) when this inequality reverses.

## Depends on

- [Elastic-frustration free energy of a twisted polymorphic amyloid fibril](twisted-amyloid-fibril-elastic-frustration-free-energy.md)
- [Unique self-limiting equilibrium width for quadratic geometric frustration](../geometrically-frustrated-self-assembly/quadratic-frustrated-assembly-worked-capstone.md)
- [Self-limiting equilibrium size scaling for general frustration exponent](../geometrically-frustrated-self-assembly/general-power-law-self-limiting-size-scaling.md)
- [First-order morphological escape transition from self-limiting assembly to bulk](../geometrically-frustrated-self-assembly/morphological-escape-transition-to-unfrustrated-bulk.md)

## Proof depends on

- [Elastic-frustration free energy of a twisted polymorphic amyloid fibril](twisted-amyloid-fibril-elastic-frustration-free-energy.md)
- [Unique self-limiting equilibrium width for quadratic geometric frustration](../geometrically-frustrated-self-assembly/quadratic-frustrated-assembly-worked-capstone.md)
- [Self-limiting equilibrium size scaling for general frustration exponent](../geometrically-frustrated-self-assembly/general-power-law-self-limiting-size-scaling.md)
- [First-order morphological escape transition from self-limiting assembly to bulk](../geometrically-frustrated-self-assembly/morphological-escape-transition-to-unfrustrated-bulk.md)
- [Runaway coarsening without frustration (hypothesis-removal check)](../geometrically-frustrated-self-assembly/unfrustrated-coarsening-hypothesis-removal-check.md)

## Sources

- M. S. Turner, R. W. Briehl, F. A. Ferrone, and R. Josephs, "Twisted protein aggregates and disease: the stability of sickle hemoglobin fibers", *Physical Review Letters* 90 (2003), 128103, Eqs. (3)–(5), [doi:10.1103/PhysRevLett.90.128103](https://doi.org/10.1103/PhysRevLett.90.128103).
- G. M. Grason, "Perspective: Geometrically frustrated assemblies", *The Journal of Chemical Physics* 145 (2016), 110901, Sections II–III, [doi:10.1063/1.4962629](https://doi.org/10.1063/1.4962629).
- M. F. Hagan and G. M. Grason, "Equilibrium mechanisms of self-limiting assembly", *Reviews of Modern Physics* 93 (2021), 025008, Section IV.A, [doi:10.1103/RevModPhys.93.025008](https://doi.org/10.1103/RevModPhys.93.025008).
