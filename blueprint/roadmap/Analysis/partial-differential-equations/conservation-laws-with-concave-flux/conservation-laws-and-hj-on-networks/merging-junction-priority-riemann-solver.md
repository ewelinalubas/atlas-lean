# Priority flux-maximizing Riemann solver at a merging junction

At a 2-to-1 merging junction with right-of-way priorities $(p_1, p_2)$, maximizing total throughput subject to demand and supply bounds yields free passage when $D_1 + D_2 \le S_3$ and the unique median-clamped priority allocation when $D_1 + D_2 > S_3$.

Let $J$ be a merging junction with two incoming roads $I_1, I_2 = (-\infty, 0]$ and one outgoing road $I_3 = [0, +\infty)$, each carrying a strictly concave $C^2$ flux with demands $D_1 = D_1(\rho_{1,0})$, $D_2 = D_2(\rho_{2,0})$ and downstream supply $S_3 = S_3(\rho_{3,0})$. Fix priority weights $p_1, p_2 > 0$ with $p_1 + p_2 = 1$. Then the unique Garavello–Piccoli priority flux-maximizing solution $(q_1, q_2, q_3)$ satisfies $q_3 = q_1 + q_2 = \min(D_1 + D_2, S_3)$ with:

1. (**Uncongested merge.**) If $D_1 + D_2 \le S_3$, then $q_1 = D_1$, $q_2 = D_2$, and $q_3 = D_1 + D_2$.
2. (**Supply-constrained merge.**) If $D_1 + D_2 > S_3$, then $q_3 = S_3$ and the incoming fluxes are given by the exact median (projection onto $[S_3 - D_2, D_1]$ of $p_1 S_3$):

$$
q_1 = \operatorname{mid}\!\bigl(D_1,\; S_3 - D_2,\; p_1 S_3\bigr), \qquad q_2 = S_3 - q_1 = \operatorname{mid}\!\bigl(D_2,\; S_3 - D_1,\; p_2 S_3\bigr).
$$

Equivalently, if $p_1 S_3 \le D_1$ and $p_2 S_3 \le D_2$, both roads enter in exact ratio $q_1 / q_2 = p_1 / p_2$; otherwise the demand-limited road sends its full demand $D_i$ and the other road absorbs the remaining supply $S_3 - D_i$. The same convex-projection rule generalizes to $n$-to-1 merges by projecting the priority ray $t \mapsto t(p_1, \dots, p_n)$ onto the maximizing simplex $\{\gamma \in \prod_i [0, D_i] : \sum_i \gamma_i = S_{\mathrm{out}}\}$.

## Depends on

- [Existence and uniqueness of the Garavello–Piccoli flux-maximizing Riemann solver](garavello-piccoli-flux-maximization-solver.md)
- [Demand and supply functions for a concave fundamental diagram](demand-and-supply-functions-for-concave-flux.md)

## Proof depends on

- [Existence and uniqueness of the Garavello–Piccoli flux-maximizing Riemann solver](garavello-piccoli-flux-maximization-solver.md)
- [Demand and supply functions for a concave fundamental diagram](demand-and-supply-functions-for-concave-flux.md)

## Sources

- [C. F. Daganzo, The cell transmission model, part II: Network traffic, *Transp. Res. Part B* 29 (1995), 79–93](https://doi.org/10.1016/0191-2615(94)00022-R), Section 3.1.
- [G. M. Coclite, M. Garavello, and B. Piccoli, Traffic flow on a road network, *SIAM J. Math. Anal.* 36 (2005), 1862–1886](https://doi.org/10.1137/S0036141004402683), Section 3, eqs. (3.5)–(3.7).
- [H. Holden and N. H. Risebro, A mathematical model of traffic flow on a network of unidirectional roads, *SIAM J. Math. Anal.* 26 (1995), 999–1017](https://doi.org/10.1137/S0036141093243289), Section 3.
