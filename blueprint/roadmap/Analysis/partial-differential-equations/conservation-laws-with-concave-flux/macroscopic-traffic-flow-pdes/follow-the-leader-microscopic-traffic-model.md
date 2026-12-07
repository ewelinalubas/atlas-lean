# Follow-the-Leader microscopic traffic ODE model

The Follow-the-Leader (FTL) model describes $N + 1$ ordered vehicles $x_0 < \dots < x_N$ on the line whose speeds depend on the discrete local density inversely proportional to the headway to the vehicle immediately ahead.

Let $N \ge 1$, let $\rho_{\max} > 0$, let $L > 0$ be the total traffic mass, and set the per-interval mass $\ell = L / N > 0$. Let $v \in C^1([0, \rho_{\max}])$ be a strictly decreasing velocity map with $v(0) = v_{\max} > 0$ and $v(\rho_{\max}) = 0$. Given strictly ordered initial vehicle positions $x_0^0 < x_1^0 < \dots < x_N^0$ satisfying the non-overlap headway constraint $x_{i+1}^0 - x_i^0 \ge \ell / \rho_{\max}$ for every $i \in \{0, \dots, N - 1\}$, the **Follow-the-Leader ODE system** on $[0, T]$ is defined by

$$
\dot{x}_i(t) = v\!\left(\frac{\ell}{x_{i+1}(t) - x_i(t)}\right) \quad (0 \le i \le N - 1), \qquad \dot{x}_N(t) = v_{\max},
$$

with initial data $x_i(0) = x_i^0$. Associated with any non-colliding trajectory are the $N$ **discrete local densities** $R_i(t) = \ell / (x_{i+1}(t) - x_i(t)) \in (0, \rho_{\max}]$ for $0 \le i \le N - 1$ and the piecewise-constant **macroscopic empirical density**

$$
\rho^N(x, t) = \sum_{i=0}^{N-1} R_i(t)\, \mathbf{1}_{[x_i(t),\, x_{i+1}(t))}(x),
$$

whose spatial integral over $\mathbb{R}$ equals $N \ell = L$ identically for every $t \ge 0$.

## Depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Global existence and uniqueness for globally Lipschitz ODEs](../../../ordinary-differential-equations/maximal-solutions-and-global-existence/ode-global-exists-of-global-lipschitz.md)

## Proof depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Global existence and uniqueness for globally Lipschitz ODEs](../../../ordinary-differential-equations/maximal-solutions-and-global-existence/ode-global-exists-of-global-lipschitz.md)

## Sources

- [M. Di Francesco and M. D. Rosini, Rigorous derivation of nonlinear scalar conservation laws from follow-the-leader type models via many particle limit, *Arch. Ration. Mech. Anal.* 217 (2015), 831–871](https://doi.org/10.1007/s00205-015-0843-4), Section 2, eqs. (2.1)–(2.5).
- [H. Holden and N. H. Risebro, Follow-the-Leader models can be viewed as a numerical approximation to the Lighthill–Whitham–Richards model for traffic flow, *Netw. Heterog. Media* 13 (2018), 409–421](https://doi.org/10.3934/nhm.2018018), Section 2.
