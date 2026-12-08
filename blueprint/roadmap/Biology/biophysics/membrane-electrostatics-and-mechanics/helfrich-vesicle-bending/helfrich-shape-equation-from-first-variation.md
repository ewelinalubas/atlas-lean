# First variation of the Canham–Helfrich energy and the vesicle shape equation

Setting the first normal variation of the constrained Canham–Helfrich free energy to zero on a closed smooth vesicle yields the fourth-order Ou-Yang–Helfrich equilibrium shape equation relating pressure difference, surface tension, curvatures, and the surface Laplacian of mean curvature.

**Theorem (Ou-Yang–Helfrich).** Let $\Sigma \subset \mathbb{R}^3$ be a closed, oriented $C^4$ immersed surface equipped with a chosen continuous unit normal $\mathbf{n}$ (the outward unit normal when $\Sigma$ is embedded, so a sphere of radius $R > 0$ has $H = -1/R$), mean curvature $H$, Gaussian curvature $K$, and surface Laplace–Beltrami operator $\Delta_\Sigma = \operatorname{div}_\Sigma \circ \operatorname{grad}_\Sigma$. Fix $\kappa > 0$, $\bar\kappa, c_0, \lambda, p \in \mathbb{R}$, and consider normal variations $\Sigma_\varepsilon = \{x + \varepsilon \psi(x)\mathbf{n}(x) : x \in \Sigma\}$ for arbitrary $\psi \in C^\infty(\Sigma)$.

Then the first variation of $F[\Sigma] = F_{\mathrm{CH}}[\Sigma] + \lambda A[\Sigma] + p V[\Sigma]$ is

$$
\left.\frac{d}{d\varepsilon}\right|_{\varepsilon=0} F[\Sigma_\varepsilon] = \int_\Sigma \psi \Bigl[ p - 2\lambda H + \kappa(2H + c_0)(2H^2 - c_0 H - 2K) + 2\kappa \Delta_\Sigma H \Bigr]\, dA.
$$

Consequently, $\Sigma$ is stationary under all smooth normal variations if and only if it satisfies the fourth-order **Ou-Yang–Helfrich shape equation** everywhere on $\Sigma$:

$$
p - 2\lambda H + \kappa(2H + c_0)(2H^2 - c_0 H - 2K) + 2\kappa \Delta_\Sigma H = 0.
$$

## Depends on

- [Canham–Helfrich bending energy functional for lipid bilayers](canham-helfrich-bending-energy-functional.md)
- [Gauss–Bonnet topological invariance of vesicle Gaussian bending energy](gauss-bonnet-topological-invariance-of-vesicle-bending-energy.md)
- [Laplace–Beltrami operator](../../../../Geometry/riemannian-geometry/laplace-beltrami-operator/laplacian.md)
- [Shape LHS](../helfrich-sphere-stability/shape-lhs.md)

## Proof depends on

- [Canham–Helfrich bending energy functional for lipid bilayers](canham-helfrich-bending-energy-functional.md)
- [Gauss–Bonnet topological invariance of vesicle Gaussian bending energy](gauss-bonnet-topological-invariance-of-vesicle-bending-energy.md)
- [Laplace–Beltrami operator](../../../../Geometry/riemannian-geometry/laplace-beltrami-operator/laplacian.md)
- [Shape LHS](../helfrich-sphere-stability/shape-lhs.md)
- [Euler–Lagrange equation](../../../../Analysis/convex-analysis-and-variations/euler-lagrange-equation/euler-lagrange-equation.md)

## Sources

- Z.-C. Ou-Yang and W. Helfrich, "Bending energy of vesicle membranes: general expressions for the first, second, and third variation of the shape energy and applications to spheres and cylinders", *Physical Review A* 39 (1989), 5280–5288, Section II, Eq. (21), [doi:10.1103/PhysRevA.39.5280](https://doi.org/10.1103/PhysRevA.39.5280).
- Z.-C. Tu and Z.-C. Ou-Yang, "Elastic theory of low-dimensional continua and its applications in bio- and nano-structures", *Journal of Computational and Theoretical Nanoscience* 5 (2008), 422–448, Eq. (77), [doi:10.1166/jctn.2008.2484](https://doi.org/10.1166/jctn.2008.2484).
