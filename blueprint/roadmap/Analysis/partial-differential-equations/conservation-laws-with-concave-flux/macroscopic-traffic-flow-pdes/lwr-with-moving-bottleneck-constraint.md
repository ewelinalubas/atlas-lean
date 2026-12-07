# Coupled PDE–ODE LWR traffic model with a moving bottleneck constraint

A slow-moving vehicle in an LWR traffic stream acts as a unilateral point flux constraint along its trajectory $x = y(t)$, yielding a strongly coupled PDE–ODE system with global existence of constrained entropy solutions exhibiting non-classical shocks.

Let $f(\rho) = \rho v(\rho)$ be a strictly concave $C^2$ fundamental diagram on $[0, \rho_{\max}]$, let $\alpha \in (0, 1)$ be the fraction of road capacity remaining alongside a slow vehicle (bus or truck), and let $V_b \in (0, v_{\max})$ be its maximal speed. Define the reduced-capacity flux $f_\alpha(\rho) = \rho\, v(\rho / \alpha)$ on $[0, \alpha \rho_{\max}]$ (for Greenshields flux $f(\rho) = v_{\max}\rho(1 - \rho/\rho_{\max})$, $f_\alpha(\rho) = \alpha f(\rho/\alpha)$), and let $F_\alpha(w) = \max_{\rho \in [0, \alpha \rho_{\max}]} \bigl(f_\alpha(\rho) - w\, \rho\bigr)$ denote the maximal relative passing flux in the moving frame of speed $w$.

The **Delle Monache–Goatin moving-bottleneck model** couples the scalar LWR conservation law $\partial_t \rho + \partial_x f(\rho) = 0$ on $\mathbb{R} \times (0, T)$ with the vehicle ODE

$$
\dot{y}(t) = \min\!\bigl(V_b,\; v(\rho(y(t)^+, t))\bigr), \qquad y(0) = y_0,
$$

subject to the moving unilateral flux constraint across $x = y(t)$:

$$
f\bigl(\rho(y(t)^\pm, t)\bigr) - \dot{y}(t)\, \rho(y(t)^\pm, t) \le F_\alpha\bigl(\dot{y}(t)\bigr).
$$

For initial data $\rho_0 \in \mathrm{BV}(\mathbb{R}; [0, \rho_{\max}])$ and $y_0 \in \mathbb{R}$, wave-front tracking constructs a global constrained entropy solution $(\rho, y)$ exhibiting a non-classical capacity-drop shock moving at speed $V_b$ whenever the flux constraint is active (Delle Monache–Goatin 2014, Theorem 2.1). General uniqueness and $L^1$ stability with respect to initial data remain open for the strongly coupled PDE–ODE system (Chalons–Delle Monache–Goatin 2017).

## Depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Riemann solution for the concave LWR conservation law](lwr-riemann-problem-shocks-and-rarefactions.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Proof depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Riemann solution for the concave LWR conservation law](lwr-riemann-problem-shocks-and-rarefactions.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Expansion

A full expansion should decompose this frontier node into: (1) definition of constrained Kružkov entropy solutions along a Lipschitz curve $y(t)$ with Colombo–Goatin moving interface remainder terms; (2) explicit solution of the coupled PDE–ODE Riemann problem distinguishing active-constraint (non-classical shock at speed $V_b$) and inactive-constraint regimes; (3) wave-front tracking interaction estimates showing boundedness of total variation and finitely many speed switches; and (4) conservative numerical schemes and the open uniqueness and $L^1$-stability problem for strongly coupled moving constraints (Chalons–Delle Monache–Goatin 2017).

## Sources

- [M. L. Delle Monache and P. Goatin, Scalar conservation laws with moving constraints arising in traffic flow modeling: an existence result, *J. Differential Equations* 257 (2014), 4015–4029](https://doi.org/10.1016/j.jde.2014.07.014), Sections 2–3, Theorem 2.1.
- [C. Chalons, M. L. Delle Monache, and P. Goatin, A conservative scheme for non-classical solutions to a strongly coupled PDE-ODE problem, *Interfaces Free Bound.* 19 (2017), 553–570](https://doi.org/10.4171/IFB/392), Section 1.
