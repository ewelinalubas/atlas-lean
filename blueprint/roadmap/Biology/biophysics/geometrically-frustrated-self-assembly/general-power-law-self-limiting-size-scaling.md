# Self-limiting equilibrium size scaling for general frustration exponent

For any boundary tension $\gamma > 0$, frustration modulus $c > 0$, and exponent $\alpha > 0$, the frustrated-assembly free-energy density $f_\alpha(W) = \gamma/W + c W^\alpha - \mu$ has a unique global minimizer at $W^* = (\gamma/(\alpha c))^{1/(1+\alpha)}$ with positive local curvature $f_\alpha''(W^*) = (1+\alpha)\gamma/(W^*)^3 > 0$.

**Theorem.** Fix $\gamma > 0$, $c > 0$, $\alpha > 0$, and $\mu \in \mathbb{R}$, and define $f_\alpha(W) = \frac{\gamma}{W} + c W^\alpha - \mu$ on $W \in (0, \infty)$.

**1. (Unique global minimizer and exact scaling law.)** The derivative

$$
f_\alpha'(W) = W^{-2}\bigl(-\gamma + \alpha c W^{1+\alpha}\bigr)
$$

is strictly negative on $(0, W^*)$, vanishes uniquely at

$$
W^* = \left(\frac{\gamma}{\alpha c}\right)^{\frac{1}{1+\alpha}} > 0,
$$

and is strictly positive on $(W^*, \infty)$. Hence $W^*$ is the unique global minimizer of $f_\alpha$ on $(0, \infty)$, with exact minimum excess free energy (using $\gamma / W^* = \alpha c (W^*)^\alpha$) and equilibrium second derivative

$$
f_{\mathrm{ex}}(W^*) = f_\alpha(W^*) + \mu = (1 + \alpha)\, \alpha^{-\frac{\alpha}{1+\alpha}}\, c^{\frac{1}{1+\alpha}}\, \gamma^{\frac{\alpha}{1+\alpha}} = (1 + \alpha)\, c (W^*)^\alpha = \frac{1 + \alpha}{\alpha}\, \frac{\gamma}{W^*},
$$

$$
f_\alpha''(W^*) = \frac{(1 + \alpha)\gamma}{(W^*)^3} > 0.
$$

**2. (Convexity threshold $\alpha \ge 1$.)** The second derivative $f_\alpha''(W) = 2\gamma W^{-3} + \alpha(\alpha - 1) c W^{\alpha - 2}$ is strictly positive for all $W > 0$ (making $f_\alpha$ globally strictly convex on $(0, \infty)$) if and only if $\alpha \ge 1$. For $0 < \alpha < 1$, $f_\alpha''(W)$ turns negative at sufficiently large $W$, yet $f_\alpha$ remains strictly unimodal with unique global minimum at $W^*$.

## Depends on

- [Canonical geometrically frustrated self-assembly free-energy density](geometrically-frustrated-assembly-free-energy-density.md)
- [Unique self-limiting equilibrium width for quadratic geometric frustration](quadratic-frustrated-assembly-worked-capstone.md)

## Proof depends on

- [Canonical geometrically frustrated self-assembly free-energy density](geometrically-frustrated-assembly-free-energy-density.md)
- [Unique self-limiting equilibrium width for quadratic geometric frustration](quadratic-frustrated-assembly-worked-capstone.md)

## Sources

- M. F. Hagan and G. M. Grason, "Equilibrium mechanisms of self-limiting assembly", *Reviews of Modern Physics* 93 (2021), 025008, Section III.A, Eqs. (17)–(19), [doi:10.1103/RevModPhys.93.025008](https://doi.org/10.1103/RevModPhys.93.025008).
- G. M. Grason, "Perspective: Geometrically frustrated assemblies", *The Journal of Chemical Physics* 145 (2016), 110901, Section II, [doi:10.1063/1.4962629](https://doi.org/10.1063/1.4962629).
