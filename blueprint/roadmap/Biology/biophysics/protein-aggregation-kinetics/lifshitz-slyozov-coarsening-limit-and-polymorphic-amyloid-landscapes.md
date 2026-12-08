# Lifshitz–Slyozov coarsening limit and polymorphic amyloid aggregation landscapes

In the supercritical late-stage regime of the Becker–Döring equations with capillarity rates, the rescaled cluster-size distribution converges to a weak solution of the Lifshitz–Slyozov–Wagner transport PDE, while adding elastic frustration arrests coarsening and selects kinetically and thermodynamically distinct amyloid polymorphs.

**Theorem (Penrose; Niethammer; Knowles et al.).** Consider the Becker–Döring system with supercritical initial mass $\rho > \rho_s$ and capillarity attachment/detachment rates $a_\ell \sim \ell^\gamma$ ($0 < \gamma < 1$), $b_\ell / a_\ell = z_s(1 + q \ell^{-\beta} + o(\ell^{-\beta}))$ ($q > 0, \beta \in (0, 1)$).

**1. (Lifshitz–Slyozov scaling limit.)** Under the late-time similarity rescaling of cluster size $\ell \sim \varepsilon^{-1}$ and time $t \sim \varepsilon^{-(1+\beta-\gamma)}$, the empirical cluster-size measure converges weakly along subsequences to a measure-valued solution of the **Lifshitz–Slyozov–Wagner equation**

$$
\partial_\tau \nu(\tau, x) + \partial_x \Bigl( x^\gamma \bigl( u(\tau) - q x^{-\beta} \bigr) \nu(\tau, x) \Bigr) = 0, \qquad \int_0^\infty x\, \nu(\tau, x)\, dx = \rho - \rho_s,
$$

where the excess monomer supersaturation $u(\tau)$ enforces mass conservation in the macroscopic phase.

**2. (Polymorphic selection with elastic frustration.)** When multiple fibril polymorphs compete for the same monomer pool with distinct nucleation barriers and frustration-limited equilibrium widths $R_\alpha^*$, early kinetic dominance is controlled by nucleation–elongation timescales $t_{1/2}^{(\alpha)}$ while late-time equilibrium selects the polymorph of lowest frustrated free-energy density $f_{\mathrm{fib}}(R_\alpha^*)$.

## Depends on

- [Critical density and supercritical phase transition in the Becker–Döring model](becker-doring-critical-density-and-equilibrium-phase-transition.md)
- [Exact hyperbolic-secant solution and half-time scaling of Oosawa–Asakura kinetics](oosawa-exact-closed-form-solution-and-half-time-scaling.md)
- [Elastic-frustration lateral width saturation of twisted amyloid fibrils](elastic-frustration-width-saturation-of-amyloid-fibrils.md)

## Proof depends on

- [Critical density and supercritical phase transition in the Becker–Döring model](becker-doring-critical-density-and-equilibrium-phase-transition.md)
- [Exact hyperbolic-secant solution and half-time scaling of Oosawa–Asakura kinetics](oosawa-exact-closed-form-solution-and-half-time-scaling.md)
- [Elastic-frustration lateral width saturation of twisted amyloid fibrils](elastic-frustration-width-saturation-of-amyloid-fibrils.md)

## Expansion

Break this frontier aggregation-coarsening umbrella into concrete sub-problems:

1. **Continuous Lifshitz–Slyozov–Wagner PDE well-posedness:** Define weak measure-valued solutions of the LSW transport equation coupled to the integral mass constraint and establish global existence and moment bounds.
2. **Discrete-to-continuum Becker–Döring to LSW passage (Niethammer):** Prove weak compactness of rescaled supercritical Becker–Döring solutions and identify the limiting flux velocity $x^\gamma(u(\tau) - q x^{-\beta})$.
3. **Two-polymorph coupled nucleation–elongation competition:** Formulate coupled Oosawa–Asakura moment equations for two polymorphs sharing one conserved monomer pool $m(t) = m_{\mathrm{tot}} - M_1(t) - M_2(t)$ with finite-width frustration cutoff and analyze kinetic-to-thermodynamic crossover timescales.

## Sources

- B. Niethammer, "On the evolution of large clusters in the Becker–Döring model", *Journal of Nonlinear Science* 13 (2003), 115–155, Theorem 2.1, [doi:10.1007/s00332-002-0535-8](https://doi.org/10.1007/s00332-002-0535-8).
- O. Penrose, "The Becker–Döring equations at large times and their connection with the LSW theory of coarsening", *Journal of Statistical Physics* 89 (1997), 305–320, [doi:10.1007/BF02770767](https://doi.org/10.1007/BF02770767).
- T. P. J. Knowles, M. Vendruscolo, and C. M. Dobson, "The amyloid state and its association with protein misfolding diseases", *Nature Reviews Molecular Cell Biology* 15 (2014), 384–396, [doi:10.1038/nrm3810](https://doi.org/10.1038/nrm3810).
