# Turning-curve reduction of the one-dimensional Hughes pedestrian model

On the one-dimensional corridor $(-1, 1)$ with exits at both endpoints, the viscosity solution of the Hughes eikonal equation attains a unique maximum along a turning curve $x = \xi(t)$ that equalizes travel costs to the left and right exits and splits the PDE into opposite signed fluxes.

Consider the one-dimensional Hughes model on $\Omega = (-1, 1)$ with exits at $x = -1$ and $x = 1$, strictly concave flux $f(\rho) = \rho v(\rho)$ on $[0, 1]$ ($v(1) = 0$), and positive integrable cost function $c(\rho) \ge c_0 > 0$ (for example, $c(\rho) = 1 / v(\rho)$ on $[0, 1)$ when $c(\rho(\cdot, t)) \in L^1(-1, 1)$).

**Theorem (Di Francesco–Markowich–Pietschmann–Wolfram 2011; Amadori–Di Francesco 2012).** At each time $t \ge 0$ for any measurable $\rho(\cdot, t) : [-1, 1] \to [0, 1]$ with $c(\rho(\cdot, t)) \in L^1(-1, 1)$, the unique viscosity solution of $|\partial_x \phi| = c(\rho)$ with $\phi(-1, t) = \phi(1, t) = 0$ is

$$
\phi(x, t) = \min\!\left( \int_{-1}^x c\bigl(\rho(y, t)\bigr)\,dy,\; \int_x^1 c\bigl(\rho(y, t)\bigr)\,dy \right).
$$

Because $c \ge c_0 > 0$, there exists a unique **turning point** $\xi(t) \in (-1, 1)$ solving the equal-cost integral equation

$$
\int_{-1}^{\xi(t)} c\bigl(\rho(y, t)\bigr)\,dy = \int_{\xi(t)}^1 c\bigl(\rho(y, t)\bigr)\,dy.
$$

Hence $\operatorname{sgn}(\partial_x \phi(x, t)) = +1$ on $(-1, \xi(t))$ (pedestrians move left toward $x = -1$) and $-1$ on $(\xi(t), 1)$ (pedestrians move right toward $x = 1$), reducing the 1D Hughes system to the coupled discontinuous-flux conservation law

$$
\partial_t \rho + \partial_x\bigl(\operatorname{sgn}(x - \xi(t))\, f(\rho)\bigr) = 0 \quad \text{in } (-1, 1) \times (0, T),
$$

with homogeneous Dirichlet boundary conditions $\rho(-1, t) = \rho(1, t) = 0$ in the Bardos–LeRoux–Nédélec sense.

## Depends on

- [Hughes macroscopic pedestrian flow model](hughes-macroscopic-pedestrian-flow-model.md)

## Proof depends on

- [Hughes macroscopic pedestrian flow model](hughes-macroscopic-pedestrian-flow-model.md)

## Sources

- [M. Di Francesco, P. A. Markowich, J.-F. Pietschmann, and M.-T. Wolfram, On the Hughes' model for pedestrian flow: the one-dimensional case, *J. Differential Equations* 250 (2011), 1334–1362](https://doi.org/10.1016/j.jde.2010.10.015), Section 2, eqs. (2.1)–(2.6).
- [D. Amadori and M. Di Francesco, The one-dimensional Hughes model for pedestrian flow: Riemann-type solutions, *Acta Math. Sci.* 32 (2012), 259–280](https://doi.org/10.1016/S0252-9602(12)60016-2), Section 2.
