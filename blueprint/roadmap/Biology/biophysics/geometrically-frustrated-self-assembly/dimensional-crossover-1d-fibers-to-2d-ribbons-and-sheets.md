# Three-branch frustrated assembly model for 1D ribbons, 2D sheets, and 3D bulk

Assemblies with two finite cross-sectional dimensions $(W, t) \in (0, \infty)^2$ can be compared across three explicit morphological free-energy branches: one-dimensional self-limiting fibers or ribbons, two-dimensional finite-thickness flattened sheets, and three-dimensional unfrustrated bulk.

**Definition.** Fix lateral edge tension $\gamma_w > 0$, face surface tension $\gamma_t > 0$, lateral frustration modulus $c > 0$, frustration exponent $\alpha > 0$, bulk cohesive chemical potential $\mu \in \mathbb{R}$, a prescribed positive flattening elastic penalty $e_{\mathrm{flat}}(t) > 0$ for thickness $t > 0$, and an unfrustrated bulk elastic penalty $\Delta\varepsilon_{\mathrm{bulk}} \ge 0$. Define the three competing **morphological free-energy density branches** by:

**1. (1D frustrated fiber or ribbon branch, finite $W > 0, t > 0$):**

$$
f_{\mathrm{1D}}(W, t) = \frac{\gamma_w}{W} + \frac{\gamma_t}{t} + c W^\alpha - \mu.
$$

**2. (2D escaped flat-sheet branch, $W \to \infty$ at finite thickness $t > 0$):**

$$
f_{\mathrm{2D}}(t) = \frac{\gamma_t}{t} + e_{\mathrm{flat}}(t) - \mu.
$$

**3. (3D unfrustrated bulk branch, $W \to \infty$ and $t \to \infty$):**

$$
f_{\mathrm{3D}} = \Delta\varepsilon_{\mathrm{bulk}} - \mu.
$$

The equilibrium phase selects the branch achieving the lowest free-energy density over its admissible geometric domain.

## Depends on

- [Canonical geometrically frustrated self-assembly free-energy density](geometrically-frustrated-assembly-free-energy-density.md)
- [First-order morphological escape transition from self-limiting assembly to bulk](morphological-escape-transition-to-unfrustrated-bulk.md)

## Proof depends on

None.

## Sources

- M. F. Hagan and G. M. Grason, "Equilibrium mechanisms of self-limiting assembly", *Reviews of Modern Physics* 93 (2021), 025008, Section III.D and Section IV.B, [doi:10.1103/RevModPhys.93.025008](https://doi.org/10.1103/RevModPhys.93.025008).
- N. W. Hackney, C. Amey, and G. M. Grason, "Dispersed, condensed, and self-limiting states of geometrically frustrated assembly", *Physical Review X* 13 (2023), 041010, Section II, [doi:10.1103/PhysRevX.13.041010](https://doi.org/10.1103/PhysRevX.13.041010).
