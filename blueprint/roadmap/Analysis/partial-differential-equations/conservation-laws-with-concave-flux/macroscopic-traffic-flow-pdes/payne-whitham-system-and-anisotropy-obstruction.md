# Payne–Whitham second-order traffic system and Daganzo anisotropy obstruction

The classical Payne–Whitham second-order traffic system has a faster-than-vehicle characteristic speed $\lambda_2 = v + c_0 > v$, violating traffic anisotropy and producing negative vehicle velocities behind a dense downstream queue even from nonnegative initial velocities.

Let $c_0 > 0$ be a constant anticipation (sound) speed, let $\tau > 0$ be a relaxation time, and let $V_{\mathrm{eq}} : [0, \rho_{\max}] \to [0, v_{\max}]$ be a $C^1$ decreasing equilibrium velocity. On the state domain $\{(\rho, v) \in \mathbb{R}^2 : \rho > 0\}$, the **Payne–Whitham system** is

$$
\partial_t \rho + \partial_x (\rho v) = 0, \qquad \partial_t v + v\, \partial_x v + \frac{c_0^2}{\rho}\, \partial_x \rho = \frac{V_{\mathrm{eq}}(\rho) - v}{\tau}.
$$

Its quasilinear flux Jacobian in primitive variables $(\rho, v)$ is

$$
A(\rho, v) = \begin{pmatrix} v & \rho \\ c_0^2 / \rho & v \end{pmatrix},
$$

with real distinct eigenvalues $\lambda_1(\rho, v) = v - c_0$ and $\lambda_2(\rho, v) = v + c_0$. Consequently:

1. (**Violation of anisotropy.**) Because $c_0 > 0$, the second characteristic speed strictly exceeds the vehicle velocity: $\lambda_2(\rho, v) = v + c_0 > v$ at every state with $\rho > 0$. Smooth disturbances therefore propagate downstream faster than the vehicles carrying them, allowing drivers to react to vehicles behind them.
2. (**Wrong-way velocity formation.**) Consider the homogeneous isothermal Riemann problem ($\tau = \infty$) for a less dense road behind a denser stopped queue: $0 < \rho_L < \rho_R$ with $v_L = v_R = 0$. Across the positive spatial density jump ($\partial_x \rho > 0$), the pressure-gradient term $-(c_0^2/\rho)\partial_x \rho$ drives $\partial_t v < 0$; in the self-similar Lax Riemann solution connecting $(\rho_L, 0)$ to $(\rho_R, 0)$ by a 1-shock and a 2-rarefaction (or, for small jumps, along the Riemann invariants $w_\pm = v \pm c_0 \ln \rho$), the intermediate state $(\rho_*, v_*)$ satisfies $v_* < 0$ for every $\rho_R > \rho_L > 0$, creating backward-moving vehicles from nonnegative initial speeds.

## Depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Rankine–Hugoniot jump condition for hyperbolic systems of conservation laws](../../../../Physics/fluid-mechanics/oblique-shock-waves/rankine-hugoniot-jump-condition-for-hyperbolic-systems.md)

## Proof depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Rankine–Hugoniot jump condition for hyperbolic systems of conservation laws](../../../../Physics/fluid-mechanics/oblique-shock-waves/rankine-hugoniot-jump-condition-for-hyperbolic-systems.md)

## Sources

- [C. F. Daganzo, Requiem for second-order fluid approximations of traffic flow, *Transp. Res. Part B* 29 (1995), 279–286](https://doi.org/10.1016/0191-2615(95)00007-Z), Sections 2–3.
- [A. Aw and M. Rascle, Resurrection of "second order" models of traffic flow, *SIAM J. Appl. Math.* 60 (2000), 916–938](https://doi.org/10.1137/S0036139997332099), Section 1.
- [G. B. Whitham, *Linear and Nonlinear Waves*, Wiley, 1999](https://doi.org/10.1002/9781118032954), Chapter 3, Section 3.1.
