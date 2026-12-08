# Unique self-limiting equilibrium width for quadratic geometric frustration

For the canonical quadratic frustrated-assembly excess free-energy density $f(W) = \gamma/W + c W^2$ on $W > 0$ with $\gamma > 0$ and $c > 0$, $f$ is strictly convex and achieves a unique global minimum at $W^* = (\gamma/(2c))^{1/3}$ with value $f(W^*) = 3(c\gamma^2/4)^{1/3}$ and curvature $f''(W^*) = 6c > 0$.

**Theorem (Worked capstone).** Let $\gamma > 0$ and $c > 0$, and consider the quadratic frustrated-assembly excess free-energy density $f(W) = \frac{\gamma}{W} + c W^2$ for $W \in (0, \infty)$. Then:

**1. (Derivatives and strict convexity.)** On $(0, \infty)$, $f$ is infinitely differentiable with first and second derivatives

$$
f'(W) = -\frac{\gamma}{W^2} + 2 c W, \qquad f''(W) = \frac{2\gamma}{W^3} + 2 c > 0.
$$

In particular, $f$ is strictly convex on $(0, \infty)$.

**2. (Unique global minimizer and minimum value.)** The first-order stationarity equation $f'(W) = 0$ on $(0, \infty)$ is equivalent to $2 c W^3 = \gamma$, which has the unique positive solution

$$
W^* = \left(\frac{\gamma}{2c}\right)^{1/3} > 0.
$$

Because $f'(W) < 0$ on $(0, W^*)$ and $f'(W) > 0$ on $(W^*, \infty)$ (and $f''(W) > 0$ everywhere on $(0, \infty)$), $W^*$ is the unique global minimizer of $f$ on $(0, \infty)$, with exact minimum excess free energy and curvature

$$
f(W^*) = 3\left(\frac{c \gamma^2}{4}\right)^{1/3} > 0, \qquad f''(W^*) = 6 c > 0.
$$

**3. (Explicit numerical witness.)** At $\gamma = 2$ and $c = 1$, the unique equilibrium width is $W^* = (2/2)^{1/3} = 1$, with $f(1) = 2/1 + 1 \cdot 1^2 = 3 = 3(1 \cdot 4/4)^{1/3}$, $f'(1) = -2 + 2 = 0$, and $f''(1) = 4 + 2 = 6 > 0$.

## Depends on

- [Canonical geometrically frustrated self-assembly free-energy density](geometrically-frustrated-assembly-free-energy-density.md)

## Proof depends on

- [Canonical geometrically frustrated self-assembly free-energy density](geometrically-frustrated-assembly-free-energy-density.md)
- [Critical nucleus radius and homogeneous nucleation barrier](../../../Chemistry/chemical-thermodynamics/homogeneous-nucleation/critical-radius-and-barrier.md)

## Sources

- G. M. Grason, "Perspective: Geometrically frustrated assemblies", *The Journal of Chemical Physics* 145 (2016), 110901, Section II, Eqs. (2)–(3), [doi:10.1063/1.4962629](https://doi.org/10.1063/1.4962629).
- M. F. Hagan and G. M. Grason, "Equilibrium mechanisms of self-limiting assembly", *Reviews of Modern Physics* 93 (2021), 025008, Section III.A, Eqs. (17)–(19), [doi:10.1103/RevModPhys.93.025008](https://doi.org/10.1103/RevModPhys.93.025008).
