# Colombo–Garavello–Lécureux-Mercier nonlocal macroscopic crowd model

The Colombo–Garavello–Lécureux-Mercier crowd model evolves pedestrian density in $\mathbb{R}^d$ by a scalar conservation law whose velocity combines a local congestion speed $v(\rho)$ with a desired exit direction perturbed by a nonlocal density-gradient avoidance field.

Let $d \ge 2$, let $R > 0$ be the maximal pedestrian density, let $v \in C^2([0, R]; [0, \infty))$ be a nonincreasing speed law with $v(R) = 0$, and let $\nu \in (C^2 \cap W^{1,\infty})(\mathbb{R}^d; \mathbb{R}^d)$ be a prescribed desired trajectory vector field (typically a unit vector field pointing toward an exit along geodesics avoiding obstacles). Fix a nonnegative smooth radial convolution kernel $\eta \in C_c^3(\mathbb{R}^d; [0, \infty))$ with $\int_{\mathbb{R}^d} \eta(x)\,dx = 1$ and an avoidance strength $\varepsilon \ge 0$.

We define the **nonlocal congestion-avoidance operator** $\mathcal{I} : L^1(\mathbb{R}^d; [0, R]) \to (C^2 \cap W^{2,\infty})(\mathbb{R}^d; \mathbb{R}^d)$ by

$$
\mathcal{I}(\rho)(x) = -\varepsilon\, \frac{\nabla(\rho * \eta)(x)}{\sqrt{1 + \|\nabla(\rho * \eta)(x)\|_2^2}},
$$

which satisfies $\|\mathcal{I}(\rho)(x)\|_2 \le \varepsilon$ everywhere (strictly $< \varepsilon$ when $\varepsilon > 0$, with denominator $\sqrt{1 + \|\nabla(\rho * \eta)\|_2^2} \ge 1$). The **Colombo–Garavello–Lécureux-Mercier nonlocal crowd model** on $\mathbb{R}^d \times (0, T)$ is defined as the conservation law

$$
\partial_t \rho + \operatorname{div}_x\Bigl(\rho\, v(\rho)\, \bigl(\nu(x) + \mathcal{I}(\rho)(x)\bigr)\Bigr) = 0, \qquad \rho(\cdot, 0) = \rho_0,
$$

interpreted in the Kružkov entropy sense with the nonlocal velocity field $w[\rho]\,(x, t) = \nu(x) + \mathcal{I}(\rho(\cdot, t))(x)$ frozen in the Kružkov inequalities.

## Depends on

- [Nonlocal scalar conservation law with convolution-dependent velocity](nonlocal-scalar-conservation-law.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)

## Proof depends on

- [Nonlocal scalar conservation law with convolution-dependent velocity](nonlocal-scalar-conservation-law.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)

## Sources

- [R. M. Colombo, M. Garavello, and M. Lécureux-Mercier, A class of nonlocal models for pedestrian traffic, *Math. Models Methods Appl. Sci.* 22 (2012), 1150023](https://doi.org/10.1142/S0218202511500230), Section 2, eqs. (2.1)–(2.3).
- [R. M. Colombo, M. Herty, and M. Mercier, Control of the continuity equation with a non local flow, *ESAIM Control Optim. Calc. Var.* 17 (2011), 353–379](https://doi.org/10.1051/cocv/2010007), Section 2.
