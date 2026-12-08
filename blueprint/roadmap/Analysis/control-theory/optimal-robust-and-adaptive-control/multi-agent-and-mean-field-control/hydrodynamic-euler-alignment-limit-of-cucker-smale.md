# Hydrodynamic Euler–alignment limit and 1D critical threshold for Cucker–Smale flocking

Taking velocity moments of the kinetic Cucker–Smale equation under the monokinetic closure $\mu_t(x, v) = \rho(x, t)\delta_{u(x, t)}(v)$ produces the pressureless Euler–alignment system, whose 1D smooth solutions obey a sharp critical threshold separating global regularity with flocking from finite-time shock blowup.

Let $d \ge 1$, $\lambda > 0$, and let $\psi : [0, \infty) \to (0, \infty)$ be a smooth bounded radial communication weight. Substituting the monokinetic (zero-temperature) ansatz $\mu_t(x, v) = \rho(x, t)\, \delta_{u(x, t)}(v)$ into the kinetic Vlasov-type Cucker–Smale equation yields the **pressureless Euler–alignment system** for macroscopic density $\rho(x, t) \ge 0$ and velocity $u(x, t) \in \mathbb{R}^d$:

$$
\partial_t \rho + \operatorname{div}_x(\rho u) = 0, \qquad \partial_t(\rho u) + \operatorname{div}_x(\rho u \otimes u) = \lambda\, \rho(x, t) \int_{\mathbb{R}^d} \psi\bigl(\|x - y\|_2\bigr)\, \bigl(u(y, t) - u(x, t)\bigr)\, \rho(y, t)\,dy.
$$

In one space dimension ($d = 1$) with smooth bounded communication kernel $\psi$, define the auxiliary quantity $e(x, t) = \partial_x u(x, t) + \lambda\, (\psi * \rho)(x, t)$, which satisfies the continuity equation $\partial_t e + \partial_x(u\, e) = 0$ (so $e / \rho$ is conserved along particle trajectories whenever $\rho > 0$).

**Critical threshold theorem (Carrillo–Choi–Tadmor–Tan 2016).** For smooth compactly supported (or periodic) initial data $(\rho_0, u_0) \in H^2(\mathbb{R}) \times H^3(\mathbb{R})$ with $\rho_0 \ge 0$:

1. (**Global regularity.**) If $e_0(x) := u_0'(x) + \lambda (\psi * \rho_0)(x) \ge 0$ for all $x \in \mathbb{R}$, then the 1D Euler–alignment system admits a unique global classical solution for all $t \ge 0$; if in addition $\int_0^\infty \psi(r)\,dr = \infty$, the solution flocks exponentially.
2. (**Finite-time shock formation.**) If there exists $x_0 \in \mathbb{R}$ with $e_0(x_0) < 0$, then $\partial_x u$ blows up to $-\infty$ in finite time along the characteristic starting at $x_0$.

## Depends on

- [Kinetic Vlasov-type Cucker–Smale alignment equation](kinetic-vlasov-cucker-smale-alignment-equation.md)
- [Integral weak solution of a scalar conservation law](../../../partial-differential-equations/riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)

## Proof depends on

- [Kinetic Vlasov-type Cucker–Smale alignment equation](kinetic-vlasov-cucker-smale-alignment-equation.md)
- [Integral weak solution of a scalar conservation law](../../../partial-differential-equations/riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)

## Sources

- [S.-Y. Ha and E. Tadmor, From particle to kinetic and hydrodynamic descriptions of flocking, *Kinet. Relat. Models* 1 (2008), 415–435](https://doi.org/10.3934/krm.2008.1.415), Section 4.
- [J. A. Carrillo, Y.-P. Choi, E. Tadmor, and C. Tan, Critical thresholds in 1D Euler equations with non-local forces, *Math. Models Methods Appl. Sci.* 26 (2016), 185–206](https://doi.org/10.1142/S0218202516500068), Section 2, Theorem 1.1.
