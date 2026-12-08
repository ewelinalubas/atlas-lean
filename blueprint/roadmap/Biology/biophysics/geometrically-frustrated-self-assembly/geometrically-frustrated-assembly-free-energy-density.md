# Canonical geometrically frustrated self-assembly free-energy density

In geometrically frustrated self-assembly, misfit subunits incur a super-extensive elastic penalty growing with aggregate width $W > 0$ that competes against boundary line or surface tension $\gamma/W$ and bulk cohesive binding $-\mu$.

**Definition.** Fix boundary-tension cost $\gamma > 0$, elastic frustration modulus $c \ge 0$, frustration growth exponent $\alpha > 0$, and bulk cohesive chemical-potential gain $\mu \in \mathbb{R}$. The **canonical geometrically frustrated self-assembly free-energy density per subunit** is the smooth function $f \colon (0, \infty) \to \mathbb{R}$ defined by

$$
f(W) = \frac{\gamma}{W} + c W^\alpha - \mu, \qquad W > 0.
$$

Its **excess free-energy density** relative to the unfrustrated infinite bulk cohesive baseline $-\mu$ is

$$
f_{\mathrm{ex}}(W) = \frac{\gamma}{W} + c W^\alpha, \qquad W > 0.
$$

Because $W > 0$, the boundary-cost denominator never vanishes. The first term $\gamma/W$ captures the surface-to-volume penalty of finite lateral dimension $W$ (favoring coarsening to larger $W$), whereas the second term $c W^\alpha$ with $c > 0$ and $\alpha > 0$ models accumulated elastic distortion energy per subunit caused by geometric incompatibility between local subunit packing and Euclidean space (for example $\alpha = 2$ when local shear or bending strain grows linearly with lateral size $W$, and $\alpha = 4$ when metric or Gaussian-curvature mismatch induces quadratic strain $\propto W^2$ and quartic stretching energy $\propto Y W^4$). Setting $c = 0$ recovers unfrustrated bulk condensation.

## Depends on

- [Spherical capillarity free energy of a nucleus](../../../Chemistry/chemical-thermodynamics/homogeneous-nucleation/spherical-capillarity-free-energy.md)

## Proof depends on

None.

## Sources

- G. M. Grason, "Perspective: Geometrically frustrated assemblies", *The Journal of Chemical Physics* 145 (2016), 110901, Section II, Eq. (2), [doi:10.1063/1.4962629](https://doi.org/10.1063/1.4962629).
- M. F. Hagan and G. M. Grason, "Equilibrium mechanisms of self-limiting assembly", *Reviews of Modern Physics* 93 (2021), 025008, Section III.A, Eq. (17), [doi:10.1103/RevModPhys.93.025008](https://doi.org/10.1103/RevModPhys.93.025008).
