# Moskowitz cumulative-count Hamilton–Jacobi formulation of LWR traffic

Integrating LWR traffic density in space produces the Moskowitz cumulative vehicle count $N(x, t)$, which satisfies a first-order Hamilton–Jacobi equation whose viscosity solutions correspond to Kružkov entropy solutions of LWR.

Let $f : [0, \rho_{\max}] \to [0, f_{\max}]$ be a continuous concave fundamental diagram with $f(0) = f(\rho_{\max}) = 0$, extended by $-\infty$ outside $[0, \rho_{\max}]$. We define the **Moskowitz (cumulative vehicle count) function** $N : \mathbb{R} \times [0, T] \to \mathbb{R}$ as a Lipschitz continuous function whose weak partial derivatives represent negative traffic density and traffic flux:

$$
\partial_x N(x, t) = -\rho(x, t) \in [-\rho_{\max}, 0], \qquad \partial_t N(x, t) = f\bigl(-\partial_x N(x, t)\bigr) \ge 0.
$$

Equivalently, setting the convex Hamiltonian $H(p) = -f(-p)$ for $p \in [-\rho_{\max}, 0]$, $N$ satisfies the **Moskowitz Hamilton–Jacobi PDE**

$$
\partial_t N(x, t) + H\bigl(\partial_x N(x, t)\bigr) = 0 \quad \text{in } \mathbb{R} \times (0, T), \qquad N(x, 0) = N_0(x) := -\int_0^x \rho_0(y)\,dy.
$$

With this sign convention, $N(x, t)$ counts vehicles (in continuous mass units) that have crossed location $x$ by time $t$ relative to a reference trajectory; it is nonincreasing in $x$ and nondecreasing in $t$. On a homogeneous road, $N$ is the unique Lipschitz viscosity solution of $\partial_t N + H(\partial_x N) = 0$ if and only if $\rho = -\partial_x N$ is the unique Kružkov entropy solution of $\partial_t \rho + \partial_x f(\rho) = 0$ with initial datum $\rho_0$. (For the piecewise-linear triangular fundamental diagram of Newell 1993, see also [Waves for a triangular flux](../waves-for-a-triangular-flux.md).)

## Depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](../macroscopic-traffic-flow-pdes/lwr-traffic-flow-conservation-law.md)
- [Viscosity solution of a first-order equation](../../viscosity-solutions-of-hamilton-jacobi-equations/is-viscosity-solution.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)

## Proof depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](../macroscopic-traffic-flow-pdes/lwr-traffic-flow-conservation-law.md)
- [Viscosity solution of a first-order equation](../../viscosity-solutions-of-hamilton-jacobi-equations/is-viscosity-solution.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)

## Sources

- [G. F. Newell, A simplified theory of kinematic waves in highway traffic, part I: General theory, *Transp. Res. Part B* 27 (1993), 281–287](https://doi.org/10.1016/0191-2615(93)90038-C), Sections 1–2.
- [C. F. Daganzo, A variational formulation of kinematic waves: basic theory and complex boundary conditions, *Transp. Res. Part B* 39 (2005), 187–196](https://doi.org/10.1016/j.trb.2004.04.003), Section 2.
- [J.-P. Aubin, A. M. Bayen, and P. Saint-Pierre, Dirichlet problems for some Hamilton–Jacobi equations with inequality constraints, *SIAM J. Control Optim.* 47 (2008), 2348–2380](https://doi.org/10.1137/060659569), Section 2.
