# Existence of weak entropy solutions for the one-dimensional Hughes model

For the one-dimensional Hughes model with Greenshields flux $f(\rho) = \rho(1 - \rho)$ and cost $c(\rho) = 1 / (1 - \rho)$, global weak entropy solutions exist for every even bounded datum below jam density and for every BV datum satisfying the explicit Amadori–Goatin–Rosini small-variation threshold.

Consider the one-dimensional Hughes turning-curve system on $\Omega = (-1, 1)$ with $f(\rho) = \rho(1 - \rho)$ and $c(\rho) = 1 / (1 - \rho)$ for $\rho \in [0, 1)$, where $[z]_+ := \max\{z, 0\}$.

**Theorem (Amadori–Goatin–Rosini 2014, Theorems 2 and 3).**

1. (**Symmetric case.**) For every even initial datum $\bar{\rho} \in L^\infty(\Omega; [0, 1))$ satisfying $\|\bar{\rho}\|_{L^\infty(\Omega)} < 1$ ($\bar{\rho}(-x) = \bar{\rho}(x)$ a.e.), there exists a unique even global entropy weak solution $\rho$ with stationary turning curve $\xi \equiv 0$, satisfying $\rho(t, 0^\pm) = 0$ for all $t > 0$ and vanishing identically in the vacuum cone $|x| < (1 - \|\bar{\rho}\|_{L^\infty(\Omega)})\, t$.
2. (**General small-variation case.**) If the initial datum $\bar{\rho} \in \mathrm{BV}(\Omega; [0, 1))$ satisfies the explicit bound

$$
3\|\bar{\rho}\|_{L^\infty(\Omega)} + \mathrm{TV}\bigl(c(\bar{\rho})\bigr) + \bigl[c(\bar{\rho}(-1^+)) - c(1/2)\bigr]_+ + \bigl[c(\bar{\rho}(1^-)) - c(1/2)\bigr]_+ < 2,
$$

then wave-front tracking constructs a global entropy weak solution $(\rho, \xi)$ with Lipschitz turning curve $\xi$ solving $\int_{-1}^{\xi(t)} c(\rho(y, t))\,dy = \int_{\xi(t)}^1 c(\rho(y, t))\,dy$, solving $\partial_t \rho \mp \partial_x f(\rho) = 0$ in the Kružkov sense on either side of $x = \xi(t)$, and obeying the Rankine–Hugoniot balance $\dot{\xi}(t)(\rho_+ - \rho_-) = f(\rho_+) + f(\rho_-)$ across $x = \xi(t)$.

## Depends on

- [Turning-curve reduction of the one-dimensional Hughes pedestrian model](one-dimensional-hughes-turning-curve-formulation.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)

## Proof depends on

- [Turning-curve reduction of the one-dimensional Hughes pedestrian model](one-dimensional-hughes-turning-curve-formulation.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)

## Sources

- [D. Amadori, P. Goatin, and M. D. Rosini, Existence results for Hughes' model for pedestrian flows, *J. Math. Anal. Appl.* 420 (2014), 387–406](https://doi.org/10.1016/j.jmaa.2014.05.072), Section 1, Theorems 2 and 3, eq. (7).
- [D. Amadori and M. Di Francesco, The one-dimensional Hughes model for pedestrian flow: Riemann-type solutions, *Acta Math. Sci.* 32 (2012), 259–280](https://doi.org/10.1016/S0252-9602(12)60016-2), Sections 3–4, Theorem 1.
