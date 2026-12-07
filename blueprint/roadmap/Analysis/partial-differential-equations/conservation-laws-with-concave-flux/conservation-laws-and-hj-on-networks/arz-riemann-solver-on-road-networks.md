# Garavello–Piccoli Riemann solvers for the Aw–Rascle–Zhang system on networks

Extending the Aw–Rascle–Zhang second-order traffic system to road networks requires conserving both vehicle mass and generalized momentum across junctions while enforcing demand–supply and wave-speed admissibility on both characteristic families.

Let $J$ be a road junction with $n \ge 1$ incoming and $m \ge 1$ outgoing roads, each carrying the homogeneous Aw–Rascle–Zhang system $\partial_t \rho + \partial_x(\rho v) = 0$, $\partial_t y + \partial_x(y v) = 0$ with $y = \rho(v + p(\rho))$. Given constant Riemann states $(\rho_{k,0}, v_{k,0}) \in \mathcal{D}$, a junction Riemann solver selects admissible traces $(\hat{\rho}_k, \hat{v}_k)$ such that:

1. only waves with negative speeds enter incoming roads and only waves with positive speeds enter outgoing roads;
2. total mass flux $\sum_{i=1}^n \hat{\rho}_i \hat{v}_i = \sum_{j=n+1}^{n+m} \hat{\rho}_j \hat{v}_j$ is conserved, together with a prescribed junction transfer rule for the Lagrangian marker $w = v + p(\rho)$ (either mass-weighted homogenization of $w$ across merging streams or generalized-momentum conservation $\sum_i \hat{y}_i \hat{v}_i = \sum_j \hat{y}_j \hat{v}_j$);
3. under a distribution matrix $A$ and flux maximization (with priorities when $n > m$), the resulting Riemann solver exists uniquely for non-vacuum data in $\mathcal{D}$ and supports wave-front tracking existence for small-BV network data (Garavello–Piccoli 2006).

## Depends on

- [Aw–Rascle–Zhang second-order traffic system](../macroscopic-traffic-flow-pdes/aw-rascle-zhang-second-order-traffic-system.md)
- [Global Riemann solution and invariant domain for the Aw–Rascle–Zhang system](../macroscopic-traffic-flow-pdes/arz-riemann-problem-and-invariant-region.md)
- [Garavello–Piccoli axiomatic Riemann solver at a junction](garavello-piccoli-riemann-solver-at-junction.md)

## Proof depends on

- [Aw–Rascle–Zhang second-order traffic system](../macroscopic-traffic-flow-pdes/aw-rascle-zhang-second-order-traffic-system.md)
- [Global Riemann solution and invariant domain for the Aw–Rascle–Zhang system](../macroscopic-traffic-flow-pdes/arz-riemann-problem-and-invariant-region.md)
- [Garavello–Piccoli axiomatic Riemann solver at a junction](garavello-piccoli-riemann-solver-at-junction.md)

## Expansion

A full expansion should decompose this frontier node into: (1) demand and supply curves along constant-$w$ 1-wave curves for ARZ; (2) distinct junction Riemann solvers (RS1 maximizing flux with homogenized outgoing $w$, versus RS2 conserving both mass and generalized momentum); (3) verification of positivity and invariant-region preservation at 1-to-2 and 2-to-1 junctions; and (4) wave-front tracking BV estimates for coupled 1-waves and 2-contact discontinuities at junctions.

## Sources

- [M. Garavello and B. Piccoli, Traffic flow on a road network using the Aw–Rascle model, *Comm. Partial Differential Equations* 31 (2006), 243–275](https://doi.org/10.1080/03605300500358053), Sections 3–5, Theorems 3.1 and 5.1.
- [A. Bressan, S. Čanić, M. Garavello, M. Herty, and B. Piccoli, Flows on networks: recent results and perspectives, *EMS Surv. Math. Sci.* 1 (2014), 47–111](https://doi.org/10.4171/EMSS/2), Section 2.4.
