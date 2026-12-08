# Cohesive assembly threshold and frustration-shifted critical concentration

Self-limiting aggregates of equilibrium size $W^*$ are thermodynamically favored over dispersed monomers if and only if the cohesive chemical-potential gain $\mu$ exceeds the minimum excess free-energy density $f_{\mathrm{ex}}(W^*)$, raising the critical aggregation concentration exponentially with frustration.

**Theorem.** Consider the canonical frustrated-assembly free-energy density $f_\alpha(W) = \frac{\gamma}{W} + c W^\alpha - \mu$ with $\gamma > 0$, $c > 0$, $\alpha > 0$, and chemical potential $\mu \in \mathbb{R}$ measured relative to the dispersed monomer reference state ($f_{\mathrm{mon}} = 0$). Let $W^* = (\gamma/(\alpha c))^{1/(1+\alpha)}$ and

$$
f_{\mathrm{ex}}(W^*) = (1 + \alpha)\, \alpha^{-\frac{\alpha}{1+\alpha}}\, c^{\frac{1}{1+\alpha}}\, \gamma^{\frac{\alpha}{1+\alpha}}.
$$

**1. (Thermodynamic assembly condition.)** There exists an aggregate size $W > 0$ with $f_\alpha(W) < 0$ if and only if $\mu > \mu_{\mathrm{crit}}(\gamma, c, \alpha) := f_{\mathrm{ex}}(W^*) > 0$.

**2. (Monotonicity and critical aggregation concentration.)** For fixed $\gamma > 0$ and $\alpha > 0$, $\mu_{\mathrm{crit}}(\gamma, c, \alpha)$ is strictly increasing in $c > 0$ with $\lim_{c \downarrow 0} \mu_{\mathrm{crit}} = 0$ and $\lim_{c \to +\infty} \mu_{\mathrm{crit}} = +\infty$. In a dilute solution at thermal energy $k_B T > 0$ with ideal monomer chemical potential $\mu(\phi) = \mu_0 + k_B T \ln \phi$ ($\phi > 0$), define the frustrated critical aggregation volume fraction $\phi_c$ by $\mu(\phi_c) = \mu_{\mathrm{crit}}$ and the unfrustrated ($c = 0$) bulk threshold by $\phi_c^{(0)} = \exp(-\mu_0/(k_B T))$ (where $\mu(\phi_c^{(0)}) = 0$). Then

$$
\frac{\phi_c}{\phi_c^{(0)}} = \exp\!\left(\frac{f_{\mathrm{ex}}(W^*)}{k_B T}\right) > 1.
$$

## Depends on

- [Self-limiting equilibrium size scaling for general frustration exponent](general-power-law-self-limiting-size-scaling.md)
- [Runaway coarsening without frustration (hypothesis-removal check)](unfrustrated-coarsening-hypothesis-removal-check.md)

## Proof depends on

- [Self-limiting equilibrium size scaling for general frustration exponent](general-power-law-self-limiting-size-scaling.md)
- [Runaway coarsening without frustration (hypothesis-removal check)](unfrustrated-coarsening-hypothesis-removal-check.md)

## Sources

- M. F. Hagan and G. M. Grason, "Equilibrium mechanisms of self-limiting assembly", *Reviews of Modern Physics* 93 (2021), 025008, Section III.A–B, Eqs. (19)–(24), [doi:10.1103/RevModPhys.93.025008](https://doi.org/10.1103/RevModPhys.93.025008).
