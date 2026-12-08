# Optimal evacuation control and obstacle-induced capacity gain in nonlocal crowd PDEs

Optimal control of macroscopic and multiscale crowd continuity equations establishes existence of optimal velocity-field controls minimizing evacuation cost and frames open problems in optimal obstacle geometry, leader placement, and Braess-type bottleneck capacity gains.

Consider a bounded domain $\Omega \subset \mathbb{R}^2$ with exits $\Gamma_{\mathrm{exit}}$ and an evacuation functional such as remaining crowd mass $\int_\Omega \rho(x, T)\,dx$ or total evacuation time $T_{\mathrm{evac}}$ subject to a nonlocal crowd continuity equation.

1. (**Existence of optimal velocity/parameter controls (Colombo–Herty–Mercier 2011).**) By $L^1$ continuity of the solution operator with respect to the desired velocity and parameter controls, compact admissible control families admit minimizers for integral evacuation and congestion functionals (Colombo–Herty–Mercier 2011, Theorem 4.1).
2. (**Braess-type obstacle effect and open control problems.**) Numerical and multiscale modeling studies of congested bottleneck evacuation show that placing an upstream obstacle can redirect pedestrian flow away from clogging zones and strictly increase exit outflow (Cristiani–Piccoli–Tosin 2014, Chapters 6–7); rigorous shape-optimization theory, optimal exit-scheduling existence, and adjoint first-order optimality conditions on bounded domains with outflow boundaries remain active research directions.

## Depends on

- [Global well-posedness and L¹ stability of the Colombo–Garavello–Lécureux-Mercier crowd model](well-posedness-of-colombo-garavello-lecureux-mercier-model.md)
- [Well-posedness of time-evolving measure crowd models in Wasserstein space](time-evolving-measures-crowd-well-posedness.md)
- [Well-posedness of nonlocal transport equations with source in generalized Wasserstein space](transport-equation-with-source-generalized-wasserstein.md)

## Proof depends on

- [Global well-posedness and L¹ stability of the Colombo–Garavello–Lécureux-Mercier crowd model](well-posedness-of-colombo-garavello-lecureux-mercier-model.md)
- [Well-posedness of time-evolving measure crowd models in Wasserstein space](time-evolving-measures-crowd-well-posedness.md)
- [Well-posedness of nonlocal transport equations with source in generalized Wasserstein space](transport-equation-with-source-generalized-wasserstein.md)

## Expansion

A full expansion should decompose this frontier node into: (1) continuity of the control-to-state map in $L^1$ and existence of optimal velocity controls (Colombo–Herty–Mercier 2011, Theorem 4.1); (2) bounded-domain nonlocal conservation laws with outflow boundaries (Colombo–Rossi 2018); (3) existence of optimal obstacle geometries, exit-opening schedules, and leader trajectories in multiscale crowd models (Cristiani–Piccoli–Tosin 2014); and (4) differentiable sensitivity and adjoint calculus for nonlocal continuity equations with shock formation and non-conserved exit mass.

## Sources

- [R. M. Colombo, M. Herty, and M. Mercier, Control of the continuity equation with a non local flow, *ESAIM Control Optim. Calc. Var.* 17 (2011), 353–379](https://doi.org/10.1051/cocv/2010007), Section 4, Theorem 4.1.
- [R. M. Colombo and E. Rossi, Nonlocal conservation laws in bounded domains, *SIAM J. Math. Anal.* 50 (2018), 4041–4065](https://doi.org/10.1137/18M1171783), Sections 2–3.
- [E. Cristiani, B. Piccoli, and A. Tosin, *Multiscale Modeling of Pedestrian Dynamics*, MS&A 12, Springer, 2014](https://doi.org/10.1007/978-3-319-06620-2), Chapters 6–7.
