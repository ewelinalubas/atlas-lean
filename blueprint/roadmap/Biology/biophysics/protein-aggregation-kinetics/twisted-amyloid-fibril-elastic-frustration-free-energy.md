# Elastic-frustration free energy of a twisted polymorphic amyloid fibril

A helically twisted bundle of chiral protofilaments (such as an amyloid fibril) of radius $R > 0$ and twist rate $\Omega \in \mathbb{R}$ experiences geometric frustration because outer protofilaments incur radial shear or axial stretching mismatch relative to the core.

**Definition.** Consider a cylindrical bundle of helically wound chiral protofilaments of cross-sectional radius $R > 0$ and uniform helical twist rate $\Omega \in \mathbb{R}$ (pitch $2\pi / |\Omega|$ when $\Omega \neq 0$). Fix lateral surface tension $\gamma > 0$, intrinsic chiral protofilament twist preference $\Omega_0 \neq 0$, torsional stiffness density $K_t > 0$, bulk cohesive chemical potential $\mu \in \mathbb{R}$, and small-tilt regime $\Omega^2 R^2 \ll 1$.

**1. (Shear-frustrated quadratic regime, $\alpha = 2$.)** When inter-protofilament cross-links penalize local helical shear strain $\gamma_{\mathrm{sh}}(r) = \Omega r$ with effective shear modulus $G_{\mathrm{eff}} > 0$, cross-sectional averaging over $\pi R^2$ gives $\frac{1}{4} G_{\mathrm{eff}} \Omega^2 R^2$ and the **shear-frustrated twisted-fibril free-energy density**

$$
f_{\mathrm{sh}}(R, \Omega) = \frac{2\gamma}{R} + \frac{1}{2} K_t (\Omega - \Omega_0)^2 + \frac{1}{4} G_{\mathrm{eff}} \Omega^2 R^2 - \mu.
$$

At fixed chiral twist $\Omega = \Omega_0 \neq 0$, this reduces to $f_{\mathrm{tw}}(R) = \frac{2\gamma}{R} + c_{\mathrm{tw}} R^2 - \mu$ with $c_{\mathrm{tw}} = \frac{1}{4} G_{\mathrm{eff}} \Omega_0^2 > 0$.

**2. (Stretch-frustrated quartic regime, $\alpha = 4$.)** When protofilaments slide freely without inter-filament shear but sustain zero-net-tension axial stretching strain $\varepsilon_{zz}(r) = \frac{1}{2}\Omega^2(r^2 - \frac{1}{2}R^2)$ with effective extensional modulus $Y_{\mathrm{eff}} > 0$, cross-sectional averaging gives the **stretch-frustrated twisted-fibril free-energy density**

$$
f_{\mathrm{st}}(R, \Omega) = \frac{2\gamma}{R} + \frac{1}{2} K_t (\Omega - \Omega_0)^2 + \frac{1}{96} Y_{\mathrm{eff}} \Omega^4 R^4 - \mu.
$$

## Depends on

- [Canonical geometrically frustrated self-assembly free-energy density](../geometrically-frustrated-self-assembly/geometrically-frustrated-assembly-free-energy-density.md)

## Proof depends on

None.

## Sources

- M. S. Turner, R. W. Briehl, F. A. Ferrone, and R. Josephs, "Twisted protein aggregates and disease: the stability of sickle hemoglobin fibers", *Physical Review Letters* 90 (2003), 128103, Eqs. (1)–(3), [doi:10.1103/PhysRevLett.90.128103](https://doi.org/10.1103/PhysRevLett.90.128103).
- G. M. Grason, "Perspective: Geometrically frustrated assemblies", *The Journal of Chemical Physics* 145 (2016), 110901, Section II, [doi:10.1063/1.4962629](https://doi.org/10.1063/1.4962629).
- A. Aggeli, I. A. Nyrkova, M. Bell, R. Harding, L. Carrick, T. C. B. McLeish, A. N. Semenov, and N. Boden, "Hierarchical self-assembly of chiral rod-like molecules as a model for peptide $\beta$-sheet tapes, ribbons, fibrils, and fibers", *Proceedings of the National Academy of Sciences* 98 (2001), 11857–11862, [doi:10.1073/pnas.191250198](https://doi.org/10.1073/pnas.191250198).
