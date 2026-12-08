# Existence of constrained Willmore–Helfrich minimizers and axisymmetric vesicle phases

For every prescribed isoperimetric reduced volume $v \in (0, 1]$, the symmetric Canham–Helfrich bending energy admits a smooth embedded spherical-topology minimizer with $W < 8\pi$, while axisymmetric stationary branches exhibit prolate, oblate, and stomatocyte regimes as $(v, c_0)$ vary.

**Theorem (Schygulla).** Let $A > 0$ and $V > 0$ satisfy the three-dimensional isoperimetric inequality $36\pi V^2 \le A^3$, defining the **reduced volume**

$$
v = \frac{3\sqrt{4\pi}\, V}{A^{3/2}} \in (0, 1].
$$

**1. (Existence of smooth constrained spherical minimizers.)** For $c_0 = 0$ and every $v \in (0, 1]$, the Willmore functional $W(\Sigma) = \int_\Sigma H^2\, dA$ attains its infimum over smooth embedded spheres $\Sigma \subset \mathbb{R}^3$ of area $A$ and enclosed volume $V$ at a smooth embedded sphere $\Sigma_v$ satisfying $W(\Sigma_v) < 8\pi$.

**2. (Spherical endpoint and axisymmetric stationary branches.)** At $v = 1$, $\Sigma_1$ is uniquely the round sphere of radius $\sqrt{A/(4\pi)}$ with $W(\Sigma_1) = 4\pi$. For $v < 1$, global axisymmetry of $\Sigma_v$ is not established in general; within the axisymmetric class, numerical phase diagrams of the stationary Ou-Yang–Helfrich equations exhibit prolate, oblate biconcave (discocyte), and stomatocyte branches controlled by $(v, c_0 \sqrt{A/(4\pi)})$.

## Depends on

- [Willmore functional and spherical lower bound for symmetric bilayers](willmore-functional-and-spherical-lower-bound.md)
- [First variation of the Canham–Helfrich energy and the vesicle shape equation](helfrich-shape-equation-from-first-variation.md)
- [Ou-Yang–Helfrich shape equation and the second variation of a spherical vesicle](../ou-yang-helfrich-shape-equation-and-spherical-vesicle-instability-thre.md)
- [Critical Pressure](../helfrich-sphere-stability/critical-pressure.md)

## Proof depends on

- [Willmore functional and spherical lower bound for symmetric bilayers](willmore-functional-and-spherical-lower-bound.md)
- [First variation of the Canham–Helfrich energy and the vesicle shape equation](helfrich-shape-equation-from-first-variation.md)
- [Ou-Yang–Helfrich shape equation and the second variation of a spherical vesicle](../ou-yang-helfrich-shape-equation-and-spherical-vesicle-instability-thre.md)

## Expansion

Expand this frontier vesicle-equilibrium theorem into modular analytical pieces:

1. **Strict energy upper bound $W < 8\pi$:** Construct explicit comparison surfaces (e.g., inverted or glued spherical caps) realizing every reduced volume $v \in (0, 1]$ with Willmore energy strictly below the two-sphere threshold $8\pi$, ruling out neck-pinching degeneracy.
2. **Simon's ambient varifold compactness and regularity:** Establish compactness of minimizing sequences with $W < 8\pi$ in the varifold topology and prove smoothness of the constrained minimizer.
3. **Axisymmetric Euler–Lagrange ODE reduction:** Derive the axisymmetric angle–arclength system for the Ou-Yang–Helfrich equation and analyze its prolate, oblate discocyte, and stomatocyte stationary branches.

## Sources

- J. Schygulla, "Willmore minimizers with prescribed isoperimetric ratio", *Archive for Rational Mechanics and Analysis* 203 (2012), 901–941, Theorem 1, [doi:10.1007/s00205-011-0465-4](https://doi.org/10.1007/s00205-011-0465-4).
- U. Seifert, K. Berndl, and R. Lipowsky, "Shape transformations of vesicles: phase diagram for spontaneous-curvature and bilayer-coupling models", *Physical Review A* 44 (1991), 1182–1202, [doi:10.1103/PhysRevA.44.1182](https://doi.org/10.1103/PhysRevA.44.1182).
