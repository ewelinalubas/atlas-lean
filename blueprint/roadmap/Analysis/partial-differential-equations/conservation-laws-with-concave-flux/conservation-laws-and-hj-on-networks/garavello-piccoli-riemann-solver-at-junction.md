# Garavello–Piccoli axiomatic Riemann solver at a junction

Because flux conservation alone underdetermines boundary traces at a road junction with $n + m \ge 3$ roads, a Garavello–Piccoli Riemann solver selects a unique self-similar, flux-conserving, and idempotent resolution of constant junction Riemann data.

Consider a junction $J$ with $n \ge 1$ incoming roads $I_1, \dots, I_n = (-\infty, 0]$ and $m \ge 1$ outgoing roads $I_{n+1}, \dots, I_{n+m} = [0, +\infty)$, each endowed with a strictly concave $C^2$ flux $f_k$ on $[0, \rho_{\max, k}]$. A **Riemann problem at $J$** prescribes constant initial densities $\bar{\rho} = (\rho_{1,0}, \dots, \rho_{n+m,0}) \in \prod_{k=1}^{n+m} [0, \rho_{\max, k}]$. A **Garavello–Piccoli Riemann solver** is defined as a map

$$
\mathcal{RS} : \prod_{k=1}^{n+m} [0, \rho_{\max, k}] \to \prod_{k=1}^{n+m} [0, \rho_{\max, k}], \qquad \bar{\rho} \mapsto \hat{\rho} = (\hat{\rho}_1, \dots, \hat{\rho}_{n+m})
$$

satisfying three axioms for every $\bar{\rho}$:

1. (**Wave admissibility.**) For every incoming road $i \in \{1, \dots, n\}$, the standard scalar Riemann problem with left state $\rho_{i,0}$ and right state $\hat{\rho}_i$ produces only waves of negative speed (or no wave), so $\hat{\rho}_i$ lies in the admissible incoming trace set corresponding to $f_i(\hat{\rho}_i) \le D_i(\rho_{i,0})$; for every outgoing road $j \in \{n+1, \dots, n+m\}$, the Riemann problem with left state $\hat{\rho}_j$ and right state $\rho_{j,0}$ produces only waves of positive speed (or no wave), corresponding to $f_j(\hat{\rho}_j) \le S_j(\rho_{j,0})$.
2. (**Flux conservation.**) The selected boundary traces conserve total flux across the junction: $\sum_{i=1}^n f_i(\hat{\rho}_i) = \sum_{j=n+1}^{n+m} f_j(\hat{\rho}_j)$.
3. (**Consistency (idempotence).**) Re-applying the solver to its output traces returns the same traces: $\mathcal{RS}(\mathcal{RS}(\bar{\rho})) = \mathcal{RS}(\bar{\rho})$.

Axiom (3) ensures stability of piecewise-constant wave-front tracking approximations under small perturbations near the junction.

## Depends on

- [Road network and weak entropy solution at a junction](road-network-and-weak-entropy-solution-at-junction.md)
- [Riemann solution for the concave LWR conservation law](../macroscopic-traffic-flow-pdes/lwr-riemann-problem-shocks-and-rarefactions.md)

## Proof depends on

- [Road network and weak entropy solution at a junction](road-network-and-weak-entropy-solution-at-junction.md)
- [Riemann solution for the concave LWR conservation law](../macroscopic-traffic-flow-pdes/lwr-riemann-problem-shocks-and-rarefactions.md)

## Sources

- [G. M. Coclite, M. Garavello, and B. Piccoli, Traffic flow on a road network, *SIAM J. Math. Anal.* 36 (2005), 1862–1886](https://doi.org/10.1137/S0036141004402683), Section 2, Definition 2.3.
- [M. Garavello and B. Piccoli, Conservation laws on complex networks, *Ann. Inst. H. Poincaré C Anal. Non Linéaire* 26 (2009), 1925–1951](https://doi.org/10.1016/j.anihpc.2009.04.001), Section 2.
- [A. Bressan, S. Čanić, M. Garavello, M. Herty, and B. Piccoli, Flows on networks: recent results and perspectives, *EMS Surv. Math. Sci.* 1 (2014), 47–111](https://doi.org/10.4171/EMSS/2), Section 2.2, Definition 2.1.
