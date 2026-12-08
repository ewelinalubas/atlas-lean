# Runaway coarsening without frustration (hypothesis-removal check)

Removing the elastic frustration penalty ($c = 0$) from the canonical assembly free-energy density leaves $f_0(W) = \gamma/W$ with strictly negative derivative $f_0'(W) = -\gamma/W^2 < 0$ for all $W > 0$, eliminating any finite minimizer and driving runaway macroscopic coarsening $W^* \to +\infty$.

**Theorem (Hypothesis-removal check).** Let $\gamma > 0$, set the frustration modulus to $c = 0$ in the canonical frustrated-assembly excess free-energy density, and define $f_0(W) = \frac{\gamma}{W}$ on $(0, \infty)$. Then:

**1. (Strict monotonicity.)** For every $W \in (0, \infty)$,

$$
f_0'(W) = -\frac{\gamma}{W^2} < 0,
$$

so $f_0$ is strictly decreasing on $(0, \infty)$: for all $0 < W_1 < W_2$, $f_0(W_2) < f_0(W_1)$.

**2. (Non-existence of finite equilibrium size.)** The function $f_0$ has no critical point and no local or global minimizer on $(0, \infty)$; its infimum is

$$
\inf_{W > 0} f_0(W) = \lim_{W \to +\infty} \frac{\gamma}{W} = 0,
$$

which is unattained at any finite $W > 0$. Consequently, the positivity hypothesis $c > 0$ (super-extensive elastic frustration) is strictly necessary for equilibrium self-limiting assembly; without it, surface tension drives unbounded macroscopic coarsening $W \to +\infty$.

## Depends on

- [Canonical geometrically frustrated self-assembly free-energy density](geometrically-frustrated-assembly-free-energy-density.md)
- [Unique self-limiting equilibrium width for quadratic geometric frustration](quadratic-frustrated-assembly-worked-capstone.md)

## Proof depends on

- [Canonical geometrically frustrated self-assembly free-energy density](geometrically-frustrated-assembly-free-energy-density.md)
- [Unique self-limiting equilibrium width for quadratic geometric frustration](quadratic-frustrated-assembly-worked-capstone.md)

## Sources

- G. M. Grason, "Perspective: Geometrically frustrated assemblies", *The Journal of Chemical Physics* 145 (2016), 110901, Section II, [doi:10.1063/1.4962629](https://doi.org/10.1063/1.4962629).
- M. F. Hagan and G. M. Grason, "Equilibrium mechanisms of self-limiting assembly", *Reviews of Modern Physics* 93 (2021), 025008, Section II.A and Section III.A, [doi:10.1103/RevModPhys.93.025008](https://doi.org/10.1103/RevModPhys.93.025008).
