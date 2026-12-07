# L¹ stability limits and optimal network routing for conservation laws on cyclic graphs

Extending well-posedness and optimal control of conservation laws and Hamilton–Jacobi equations to general cyclic road networks faces BV amplification across interacting junctions, non-uniqueness without germ selection, and nonsmooth sensitivity of optimal routing controls.

Consider a general directed network $\mathcal{G} = (\mathcal{I}, \mathcal{J})$ containing directed cycles and general $n$-to-$m$ junctions ($n, m \ge 2$) governed by LWR conservation laws with Riemann solvers $\mathcal{RS}_J$ or flux-limited Hamilton–Jacobi equations. Key structural phenomena surveyed at the frontier of network flows (Bressan et al. 2014) include:

1. (**Absence of global $L^1$ contraction.**) Unlike the scalar Cauchy problem on $\mathbb{R}$, general $n$-to-$m$ junctions with flux maximization can amplify $L^1$ perturbations, and cyclic feedback loops can produce unbounded total variation over large time horizons unless dissipativity or buffer regularization is introduced (Garavello–Piccoli 2009; Herty–Lebacque–Moutari 2009; Bressan et al. 2014).
2. (**Germ-based uniqueness and Hamilton–Jacobi bridge.**) Characterizing $L^1$-contractive interface conditions via $L^1$-dissipative germs (Andreianov–Karlsen–Risebro 2011) connects scalar conservation laws to Imbert–Monneau flux-limited Hamilton–Jacobi comparison principles at star-shaped junctions, while general coupled multi-in/multi-out network control remains an active research direction (Bressan et al. 2014, Section 6).

## Depends on

- [Wave-front tracking existence and BV estimates on road networks](wave-front-tracking-well-posedness-on-networks.md)
- [Imbert–Monneau flux-limited viscosity solutions and comparison principle on junctions](imbert-monneau-flux-limited-hj-on-junctions.md)

## Proof depends on

- [Wave-front tracking existence and BV estimates on road networks](wave-front-tracking-well-posedness-on-networks.md)
- [Imbert–Monneau flux-limited viscosity solutions and comparison principle on junctions](imbert-monneau-flux-limited-hj-on-junctions.md)

## Expansion

A full expansion should decompose this frontier node into: (1) definition of $L^1$-dissipative junction germs and classification of $L^1$-contractive Riemann solvers (Andreianov–Karlsen–Risebro 2011); (2) explicit counterexamples showing failure of $L^1$ contraction at 2-to-2 junctions and BV blowup on cyclic networks (Garavello–Piccoli 2009; Bressan et al. 2014); (3) junction buffer models (Herty–Lebacque–Moutari 2009) restoring Lipschitz continuous dependence; and (4) first-order sensitivity and adjoint calculus for optimal ramp metering and dynamic split-ratio control on networks.

## Sources

- [M. Garavello and B. Piccoli, Conservation laws on complex networks, *Ann. Inst. H. Poincaré C Anal. Non Linéaire* 26 (2009), 1925–1951](https://doi.org/10.1016/j.anihpc.2009.04.001), Sections 4–5.
- [B. Andreianov, K. H. Karlsen, and N. H. Risebro, A theory of $L^1$-dissipative solvers for scalar conservation laws with discontinuous flux, *Arch. Ration. Mech. Anal.* 201 (2011), 27–86](https://doi.org/10.1007/s00205-010-0389-4), Sections 2–3.
- [M. Herty, J.-P. Lebacque, and S. Moutari, A novel model for intersections of vehicular traffic flow, *Netw. Heterog. Media* 4 (2009), 813–826](https://doi.org/10.3934/nhm.2009.4.813), Section 2.
- [A. Bressan, S. Čanić, M. Garavello, M. Herty, and B. Piccoli, Flows on networks: recent results and perspectives, *EMS Surv. Math. Sci.* 1 (2014), 47–111](https://doi.org/10.4171/EMSS/2), Sections 2.3 and 6.
- [C. Imbert and R. Monneau, Flux-limited solutions for quasi-convex Hamilton–Jacobi equations on networks, *Ann. Sci. Éc. Norm. Supér.* (4) 50 (2017), 357–448](https://doi.org/10.24033/asens.2323), Section 1.
