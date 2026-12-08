# Grain-boundary scar formation threshold on large spherical crystals

On a rigid spherical crystal of radius $R > 0$ and lattice spacing $a \ll R$, twelve isolated five-fold disclinations become energetically unstable above a critical size ratio $(R/a)_c$, relieving elastic energy by nucleating linear chains of $5$–$7$ dislocations (grain-boundary scars) radiating from each disclination.

**Theorem (Bowick–Nelson–Travesset continuum scar instability).** Consider the Bowick–Nelson–Travesset continuum elastic energy $E_{\mathrm{el}} + N_{\mathrm{disl}} E_c$ of a triangular crystalline monolayer of lattice spacing $a > 0$, 2D Young's modulus $Y > 0$, and dislocation core energy $E_c > 0$ on a rigid sphere $S^2(R)$ of radius $R > a$.

**1. (Finite-size scar instability threshold.)** Because the stretching elastic energy of $12$ isolated icosahedrally placed five-fold disclinations scales as $Y R^2$, whereas adding a neutralizing $5$–$7$ dislocation dipole incurs a core and self-energy cost $O(Y a^2 \ln(R/a) + E_c)$ while reducing the long-range disclination energy by $O(Y a R)$, there exists a critical ratio $(R/a)_c > 0$ above which configurations with excess $5$–$7$ dislocation pairs strictly lower the total energy relative to $12$ isolated disclinations.

**2. (Asymptotic linear scaling of excess dislocations per scar.)** In the large-sphere asymptotic regime $R/a \gg (R/a)_c$, balancing the integrated Gaussian curvature over each disclination's screening cap against the grain-boundary tilt angle gives an optimal number of excess dislocations per scar growing linearly with $R/a$.

## Depends on

- [Disclination screening of Gaussian curvature in curved elastic crystals](disclination-screening-of-gaussian-curvature-in-curved-crystals.md)
- [Euler topological constraint on disclination charges in curved two-dimensional crystals](euler-poincare-disclination-charge-constraint-on-curved-surfaces.md)

## Proof depends on

- [Disclination screening of Gaussian curvature in curved elastic crystals](disclination-screening-of-gaussian-curvature-in-curved-crystals.md)
- [Euler topological constraint on disclination charges in curved two-dimensional crystals](euler-poincare-disclination-charge-constraint-on-curved-surfaces.md)

## Expansion

Expand this spherical-crystal scar result into explicit continuum calculations:

1. **Exact spherical biharmonic Green's function:** Compute the biharmonic kernel $\chi(\beta)$ on $S^2(R)$ as a function of geodesic separation angle $\beta$ and evaluate the elastic energy of $12$ icosahedral five-fold disclinations: $E_{12} = 0.604\,(\pi Y R^2 / 36) \approx 0.0527\, Y R^2$ in the normalization of Bowick–Nelson–Travesset Eq. (33) and Eq. (41) (corresponding to $\approx 0.0264\, Y R^2$ in the standard $\frac{1}{2Y}\int(\Delta\Phi)^2$ normalization used above).
2. **Dislocation-pair insertion criterion:** Compute the first-order energy change $\Delta E(\theta)$ upon inserting a $5$–$7$ dislocation dipole at geodesic distance $R\theta$ from a five-fold disclination and solve for the exact critical ratio $(R/a)_c$ as a function of $E_c / (Y a^2)$ (yielding $(R/a)_c \approx 5$ in the continuum regime).
3. **Grain-boundary scar length and linear dislocation count:** Minimize the continuum scar-energy functional over geodesic scar length $\theta_{\mathrm{scar}}$ and dislocation spacing $\ell_d$ to derive the asymptotic slope $N_{\mathrm{excess}} / (R/a) \to \frac{\pi}{3} c_{\mathrm{scar}}$.

## Sources

- M. J. Bowick, D. R. Nelson, and A. Travesset, "Interacting topological defects on frozen topographies", *Physical Review B* 62 (2000), 8738–8751, Section IV, [doi:10.1103/PhysRevB.62.8738](https://doi.org/10.1103/PhysRevB.62.8738).
- A. R. Bausch, M. J. Bowick, A. Cacciuto, A. D. Dinsmore, M. F. Hsu, D. R. Nelson, M. G. Nikolaides, A. Travesset, and D. A. Weitz, "Grain boundary scars and spherical crystallography", *Science* 299 (2003), 1716–1718, [doi:10.1126/science.1081160](https://doi.org/10.1126/science.1081160).
