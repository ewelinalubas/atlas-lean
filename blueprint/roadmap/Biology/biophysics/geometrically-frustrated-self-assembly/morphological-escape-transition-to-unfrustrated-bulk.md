# First-order morphological escape transition from self-limiting assembly to bulk

When subunits can alternatively adopt an unfrustrated macroscopic bulk state at an energy penalty $\Delta\varepsilon_{\mathrm{esc}} > 0$ per subunit, self-limiting assembly is globally stable only below a critical frustration modulus $c_{\mathrm{esc}}$, above which the system undergoes a discontinuous morphological escape to macroscopic bulk.

**Theorem.** Fix $\gamma > 0$, $\alpha > 0$, $c > 0$, $\mu \in \mathbb{R}$, and an unfrustrated bulk escape penalty $\Delta\varepsilon_{\mathrm{esc}} > 0$. Compare the equilibrium frustrated-assembly free-energy density $f_{\mathrm{frust}}^* = \inf_{W > 0} (\gamma/W + c W^\alpha - \mu) = f_{\mathrm{ex}}(W^*) - \mu$ against the macroscopic ($W \to +\infty$) unfrustrated escaped phase with free-energy density $f_{\mathrm{bulk}} = -\mu + \Delta\varepsilon_{\mathrm{esc}}$.

Then $f_{\mathrm{frust}}^* < f_{\mathrm{bulk}}$ if and only if $c < c_{\mathrm{esc}}$, where the exact **morphological escape threshold** is

$$
c_{\mathrm{esc}}(\gamma, \alpha, \Delta\varepsilon_{\mathrm{esc}}) = \frac{\alpha^\alpha}{(1 + \alpha)^{1+\alpha}}\, \frac{\Delta\varepsilon_{\mathrm{esc}}^{1+\alpha}}{\gamma^\alpha} > 0.
$$

At $c = c_{\mathrm{esc}}$, the two phases coexist with equal free energy while the equilibrium width jumps discontinuously from the finite maximum self-limiting size

$$
W_{\max} = \frac{1 + \alpha}{\alpha}\, \frac{\gamma}{\Delta\varepsilon_{\mathrm{esc}}}
$$

to $W = +\infty$ (macroscopic bulk). For $c > c_{\mathrm{esc}}$, the unfrustrated bulk phase has strictly lower free energy than any finite frustrated aggregate.

## Depends on

- [Self-limiting equilibrium size scaling for general frustration exponent](general-power-law-self-limiting-size-scaling.md)
- [Cohesive assembly threshold and frustration-shifted critical concentration](cohesive-saturation-and-assembly-threshold.md)

## Proof depends on

- [Self-limiting equilibrium size scaling for general frustration exponent](general-power-law-self-limiting-size-scaling.md)
- [Cohesive assembly threshold and frustration-shifted critical concentration](cohesive-saturation-and-assembly-threshold.md)

## Sources

- G. M. Grason, "Perspective: Geometrically frustrated assemblies", *The Journal of Chemical Physics* 145 (2016), 110901, Section III, [doi:10.1063/1.4962629](https://doi.org/10.1063/1.4962629).
- M. F. Hagan and G. M. Grason, "Equilibrium mechanisms of self-limiting assembly", *Reviews of Modern Physics* 93 (2021), 025008, Section III.D, Eqs. (32)–(35), [doi:10.1103/RevModPhys.93.025008](https://doi.org/10.1103/RevModPhys.93.025008).
