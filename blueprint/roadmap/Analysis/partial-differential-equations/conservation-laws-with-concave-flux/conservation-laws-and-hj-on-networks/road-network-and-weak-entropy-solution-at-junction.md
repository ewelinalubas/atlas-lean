# Road network and weak entropy solution at a junction

A macroscopic traffic road network models roads as one-dimensional intervals meeting at junctions, where weak solutions solve the LWR conservation law on each edge and conserve total traffic flux across every junction.

A **road network** is a finite directed graph $\mathcal{G} = (\mathcal{I}, \mathcal{J})$ whose edges $I_i = [a_i, b_i]$ (with $-\infty \le a_i < b_i \le +\infty$) represent one-way roads and whose vertices $J \in \mathcal{J}$ represent junctions. At a single junction $J$ with $n \ge 1$ incoming roads $I_1, \dots, I_n$ (parametrized as $(-\infty, 0]$ meeting $J$ at $x = 0$) and $m \ge 1$ outgoing roads $I_{n+1}, \dots, I_{n+m}$ (parametrized as $[0, +\infty)$ leaving $J$ at $x = 0$), each road $I_k$ carries a strictly concave $C^2$ flux $f_k : [0, \rho_{\max, k}] \to [0, \infty)$.

A tuple of densities $\rho = (\rho_1, \dots, \rho_{n+m})$ with $\rho_k \in L^\infty(I_k \times (0, T); [0, \rho_{\max, k}])$ and strong boundary traces at $x = 0$ is defined to be a **weak solution at the junction $J$** if:

1. on each road $I_k$, $\rho_k$ is a Kružkov entropy solution of $\partial_t \rho_k + \partial_x f_k(\rho_k) = 0$ in the interior $\operatorname{int}(I_k) \times (0, T)$;
2. for every family of smooth compactly supported test functions $\varphi_k \in C_c^\infty(I_k \times (0, T))$ satisfying $\varphi_i(0, t) = \varphi_j(0, t)$ and $\partial_x \varphi_i(0, t) = \partial_x \varphi_j(0, t)$ for all $i, j \in \{1, \dots, n+m\}$ and all $t \in (0, T)$,

$$
\sum_{k=1}^{n+m} \int_0^T \int_{I_k} \bigl(\rho_k\, \partial_t \varphi_k + f_k(\rho_k)\, \partial_x \varphi_k\bigr)\,dx\,dt = 0.
$$

For functions of bounded variation admitting one-sided traces at $x = 0$, condition (2) is equivalent to the **Rankine–Hugoniot flux conservation law at the junction**:

$$
\sum_{i=1}^n f_i\bigl(\rho_i(0^-, t)\bigr) = \sum_{j=n+1}^{n+m} f_j\bigl(\rho_j(0^+, t)\bigr) \qquad \text{for a.e. } t \in (0, T).
$$

## Depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](../macroscopic-traffic-flow-pdes/lwr-traffic-flow-conservation-law.md)
- [Integral weak solution of a scalar conservation law](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)
- [Demand and supply functions for a concave fundamental diagram](demand-and-supply-functions-for-concave-flux.md)

## Proof depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](../macroscopic-traffic-flow-pdes/lwr-traffic-flow-conservation-law.md)
- [Integral weak solution of a scalar conservation law](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)
- [Demand and supply functions for a concave fundamental diagram](demand-and-supply-functions-for-concave-flux.md)

## Sources

- [H. Holden and N. H. Risebro, A mathematical model of traffic flow on a network of unidirectional roads, *SIAM J. Math. Anal.* 26 (1995), 999–1017](https://doi.org/10.1137/S0036141093243289), Section 2.
- [G. M. Coclite, M. Garavello, and B. Piccoli, Traffic flow on a road network, *SIAM J. Math. Anal.* 36 (2005), 1862–1886](https://doi.org/10.1137/S0036141004402683), Section 2, Definitions 2.1–2.2.
