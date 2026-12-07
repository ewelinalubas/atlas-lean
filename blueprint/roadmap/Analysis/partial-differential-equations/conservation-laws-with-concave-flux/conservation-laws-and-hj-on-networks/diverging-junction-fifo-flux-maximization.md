# Closed-form FIFO flux-maximization solver at a 1-to-m diverging junction

At a 1-to-$m$ diverging junction with positive FIFO split ratios $\alpha_1, \dots, \alpha_m$, the Garavello–Piccoli flux-maximizing incoming flux equals $\min(D_0, \min_j S_j / \alpha_j)$, and any bottlenecked downstream branch caps flow into all other branches and launches a backward shock on the incoming road.

Let $J$ be a diverging junction with $n = 1$ incoming road $I_0 = (-\infty, 0]$ and $m \ge 2$ outgoing roads $I_1, \dots, I_m = [0, +\infty)$, each with strictly concave $C^2$ flux $f_k$ on $[0, \rho_{\max, k}]$. Let $\alpha_1, \dots, \alpha_m > 0$ satisfy $\sum_{j=1}^m \alpha_j = 1$ (fixed first-in-first-out turning fractions). For any Riemann datum $(\rho_0, \rho_1, \dots, \rho_m)$, the unique flux-maximizing solution subject to $0 \le q_0 \le D_0(\rho_0)$ and $q_j = \alpha_j q_0 \le S_j(\rho_j)$ ($1 \le j \le m$) is

$$
q_0 = \min\!\left(D_0(\rho_0),\; \min_{1 \le j \le m} \frac{S_j(\rho_j)}{\alpha_j}\right), \qquad q_j = \alpha_j\, q_0 \quad (1 \le j \le m).
$$

Moreover:

1. (**Spillback capacity drop.**) Whenever $\min_{1 \le j \le m} (S_j(\rho_j) / \alpha_j) < D_0(\rho_0)$, the incoming flux strictly drops below incoming demand ($q_0 < D_0(\rho_0)$). If $\rho_0 \le \rho_{c,0}$, the incoming boundary trace $\hat{\rho}_0$ is the unique congested root in $(\rho_{c,0}, \rho_{\max, 0}]$ of $f_0(\hat{\rho}_0) = q_0$, launching a backward-propagating shock of speed $s_0 = (q_0 - f_0(\rho_0))/(\hat{\rho}_0 - \rho_0) < 0$ on $I_0$.
2. (**Cross-branch starvation.**) Every unconstrained outgoing branch $k$ with $S_k(\rho_k) > \alpha_k q_0$ receives strictly less than its receiving supply because FIFO ordering couples all branches through the single scalar variable $q_0$.

## Depends on

- [Existence and uniqueness of the Garavello–Piccoli flux-maximizing Riemann solver](garavello-piccoli-flux-maximization-solver.md)
- [Demand and supply functions for a concave fundamental diagram](demand-and-supply-functions-for-concave-flux.md)

## Proof depends on

- [Existence and uniqueness of the Garavello–Piccoli flux-maximizing Riemann solver](garavello-piccoli-flux-maximization-solver.md)
- [Demand and supply functions for a concave fundamental diagram](demand-and-supply-functions-for-concave-flux.md)

## Sources

- [C. F. Daganzo, The cell transmission model, part II: Network traffic, *Transp. Res. Part B* 29 (1995), 79–93](https://doi.org/10.1016/0191-2615(94)00022-R), Section 3.2.
- [G. M. Coclite, M. Garavello, and B. Piccoli, Traffic flow on a road network, *SIAM J. Math. Anal.* 36 (2005), 1862–1886](https://doi.org/10.1137/S0036141004402683), Section 3.
- [A. Bressan, S. Čanić, M. Garavello, M. Herty, and B. Piccoli, Flows on networks: recent results and perspectives, *EMS Surv. Math. Sci.* 1 (2014), 47–111](https://doi.org/10.4171/EMSS/2), Section 2.2.
