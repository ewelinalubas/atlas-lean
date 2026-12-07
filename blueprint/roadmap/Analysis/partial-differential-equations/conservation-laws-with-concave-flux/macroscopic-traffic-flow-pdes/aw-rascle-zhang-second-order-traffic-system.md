# Aw–Rascle–Zhang second-order traffic system

The Aw–Rascle–Zhang (ARZ) system replaces the spatial pressure gradient of gas-dynamics traffic models by a convective derivative of a density-dependent hesitation function $p(\rho)$, yielding an anisotropic $2 \times 2$ hyperbolic conservation law.

Let $\rho_{\max} > 0$ and let $p \in C^2((0, \rho_{\max}]) \cap C^0([0, \rho_{\max}])$ be a **hesitation (pressure) function** satisfying $p(0) = 0$, $p'(\rho) > 0$, and $(\rho\, p(\rho))'' > 0$ for all $\rho \in (0, \rho_{\max}]$ (for example, $p(\rho) = \rho^\gamma$ with $\gamma > 0$, or Zhang's equilibrium closure $p(\rho) = v_{\max} - V_{\mathrm{eq}}(\rho)$). Setting $w = v + p(\rho)$ (the **Lagrangian marker** or desired free speed) and $y = \rho w = \rho(v + p(\rho))$ (the **generalized momentum**), the **homogeneous Aw–Rascle–Zhang system** in conservative variables $(\rho, y)$ on $\mathbb{R} \times (0, T)$ is defined by

$$
\partial_t \rho + \partial_x (\rho v) = 0, \qquad \partial_t y + \partial_x (y v) = 0, \qquad v = \frac{y}{\rho} - p(\rho) \quad (\rho > 0).
$$

For smooth solutions with $\rho > 0$, the second equation is equivalent to the convective transport equation $\partial_t (v + p(\rho)) + v\, \partial_x (v + p(\rho)) = 0$. The **inhomogeneous (relaxed) ARZ system** with relaxation time $\tau > 0$ and equilibrium speed $V_{\mathrm{eq}} : [0, \rho_{\max}] \to [0, v_{\max}]$ adds the velocity-relaxation source term

$$
\partial_t y + \partial_x (y v) = \frac{\rho\bigl(V_{\mathrm{eq}}(\rho) - v\bigr)}{\tau}.
$$

Weak solutions are defined distributionally in the conservative pair $(\rho, y)$ so that Rankine–Hugoniot jump relations across shocks are well defined.

## Depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Rankine–Hugoniot jump condition for hyperbolic systems of conservation laws](../../../../Physics/fluid-mechanics/oblique-shock-waves/rankine-hugoniot-jump-condition-for-hyperbolic-systems.md)

## Proof depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Rankine–Hugoniot jump condition for hyperbolic systems of conservation laws](../../../../Physics/fluid-mechanics/oblique-shock-waves/rankine-hugoniot-jump-condition-for-hyperbolic-systems.md)

## Sources

- [A. Aw and M. Rascle, Resurrection of "second order" models of traffic flow, *SIAM J. Appl. Math.* 60 (2000), 916–938](https://doi.org/10.1137/S0036139997332099), Section 2, eqs. (2.1)–(2.6).
- [H. M. Zhang, A non-equilibrium traffic model devoid of gas-like behavior, *Transp. Res. Part B* 36 (2002), 275–290](https://doi.org/10.1016/S0191-2615(00)00050-3), Section 2.
