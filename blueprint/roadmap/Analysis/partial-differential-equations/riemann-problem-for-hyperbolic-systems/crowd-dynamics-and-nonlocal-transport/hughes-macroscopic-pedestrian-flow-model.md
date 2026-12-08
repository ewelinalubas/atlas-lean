# Hughes macroscopic pedestrian flow model

The Hughes model couples a nonlinear scalar mass conservation law for pedestrian density $\rho$ with an instantaneous eikonal equation for a travel-time potential $\phi$, directing pedestrians along the steepest descent of instantaneous exit time.

Let $\Omega \subset \mathbb{R}^d$ ($d \ge 1$) be a bounded connected open walking domain whose boundary $\partial \Omega = \Gamma_{\mathrm{exit}} \cup \Gamma_{\mathrm{wall}}$ is partitioned into a nonempty exit set $\Gamma_{\mathrm{exit}}$ and impermeable walls $\Gamma_{\mathrm{wall}}$. Let $\rho_{\max} > 0$, let $v \in C^1([0, \rho_{\max}]; [0, v_{\max}])$ be a strictly decreasing walking speed with $v(\rho_{\max}) = 0$ and strictly concave flux $f(\rho) = \rho v(\rho)$, and let $c : [0, \rho_{\max}) \to (0, \infty)$ be a nondecreasing running travel cost per unit length (in Hughes's canonical closure, $c(\rho) = 1 / v(\rho)$).

On $\Omega \times (0, T)$, the **Hughes pedestrian flow system** for density $\rho(x, t) \in [0, \rho_{\max}]$ and travel-time potential $\phi(x, t) \ge 0$ is defined by

$$
\partial_t \rho - \operatorname{div}_x\!\left(\rho\, v(\rho)\, \frac{\nabla_x \phi}{\|\nabla_x \phi\|_2}\right) = 0, \qquad \|\nabla_x \phi(x, t)\|_2 = c\bigl(\rho(x, t)\bigr),
$$

with homogeneous Dirichlet exit condition $\phi = 0$ on $\Gamma_{\mathrm{exit}}$ (interpreted in the viscosity sense for the eikonal equation at each frozen time $t$), zero normal flux on $\Gamma_{\mathrm{wall}}$, and absorbing outflow on $\Gamma_{\mathrm{exit}}$. Because the flux direction $-\nabla_x \phi / \|\nabla_x \phi\|_2$ depends globally and nonlinearly on $\rho(\cdot, t)$ through the eikonal solution, the model is both nonlinear and nonlocally coupled in space.

## Depends on

- [Integral weak solution of a scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)
- [Viscosity solution of a first-order equation](../../viscosity-solutions-of-hamilton-jacobi-equations/is-viscosity-solution.md)

## Proof depends on

- [Integral weak solution of a scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)
- [Viscosity solution of a first-order equation](../../viscosity-solutions-of-hamilton-jacobi-equations/is-viscosity-solution.md)

## Sources

- [R. L. Hughes, A continuum theory for the flow of pedestrians, *Transp. Res. Part B* 36 (2002), 507–535](https://doi.org/10.1016/S0191-2615(01)00015-7), Section 2, eqs. (7)–(9).
- [R. L. Hughes, The flow of human crowds, *Annu. Rev. Fluid Mech.* 35 (2003), 169–182](https://doi.org/10.1146/annurev.fluid.35.101101.161136), Section 2.
- [M. Di Francesco, P. A. Markowich, J.-F. Pietschmann, and M.-T. Wolfram, On the Hughes' model for pedestrian flow: the one-dimensional case, *J. Differential Equations* 250 (2011), 1334–1362](https://doi.org/10.1016/j.jde.2010.10.015), Section 1.
