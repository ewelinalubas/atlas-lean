# Many-particle approximation and zero-relaxation limit of the ARZ system

Second-order Follow-the-Leader particle approximations converge in the many-particle limit to weak solutions of the Aw–Rascle–Zhang system, and in the stiff relaxation limit $\tau \to 0^+$ the inhomogeneous ARZ system relaxes to the scalar LWR conservation law under the subcharacteristic condition.

Let $p \in C^2((0, \rho_{\max}]) \cap C^0([0, \rho_{\max}])$ satisfy $p(0) = 0$, $p'(\rho) > 0$, and $(\rho\, p(\rho))'' > 0$, and let $V_{\mathrm{eq}} \in C^1([0, \rho_{\max}])$ be strictly decreasing with $f(\rho) = \rho V_{\mathrm{eq}}(\rho)$ strictly concave. Under BV initial data in the invariant region $\mathcal{D}$:

1. (**Many-particle ARZ limit.**) The second-order Follow-the-Leader ODE system $\dot{x}_i = w_i - p(\ell_N / (x_{i+1} - x_i))$ with constant vehicle markers $w_i$ admits uniform BV bounds on density and Lagrangian markers, and its empirical density–momentum pair $(\rho^N, y^N)$ converges along subsequences in $L^1_{\mathrm{loc}}$ to a weak solution of the homogeneous ARZ system (Di Francesco–Fagioli–Rosini 2017).
2. (**Zero-relaxation limit to LWR.**) For the inhomogeneous ARZ system with relaxation term $\rho(V_{\mathrm{eq}}(\rho) - v)/\tau$, whenever the subcharacteristic condition $\lambda_1(\rho, V_{\mathrm{eq}}(\rho)) \le f'(\rho) \le \lambda_2(\rho, V_{\mathrm{eq}}(\rho))$ holds (equivalently $0 \le -V'_{\mathrm{eq}}(\rho) \le p'(\rho)$), solutions converge as $\tau \to 0^+$ to the Kružkov entropy solution of the scalar LWR equation (Li 2000).

## Depends on

- [Aw–Rascle–Zhang second-order traffic system](aw-rascle-zhang-second-order-traffic-system.md)
- [Global Riemann solution and invariant domain for the Aw–Rascle–Zhang system](arz-riemann-problem-and-invariant-region.md)
- [Micro-to-macro convergence of Follow-the-Leader dynamics to the LWR equation](ftl-micro-to-macro-convergence-to-lwr.md)

## Proof depends on

- [Aw–Rascle–Zhang second-order traffic system](aw-rascle-zhang-second-order-traffic-system.md)
- [Global Riemann solution and invariant domain for the Aw–Rascle–Zhang system](arz-riemann-problem-and-invariant-region.md)
- [Micro-to-macro convergence of Follow-the-Leader dynamics to the LWR equation](ftl-micro-to-macro-convergence-to-lwr.md)

## Expansion

A full expansion should decompose this frontier node into: (1) Lagrangian mass-coordinate transformation reducing the homogeneous ARZ system to a $2 \times 2$ triangular p-system with stationary marker $w$; (2) discrete BV and $L^\infty$ stability estimates for the second-order Follow-the-Leader particle scheme with non-constant markers $w_i$; (3) compactness and distributional weak-solution passage in Eulerian variables as $N \to \infty$; and (4) BV or compensated-compactness estimates for the stiff relaxation limit $\tau \to 0^+$ under the Whitham subcharacteristic inequality $-V'_{\mathrm{eq}}(\rho) \le p'(\rho)$ (Li 2000).

## Sources

- [M. Di Francesco, S. Fagioli, and M. D. Rosini, Many particle approximation of the Aw–Rascle–Zhang second order model for vehicular traffic, *Math. Biosci. Eng.* 14 (2017), 127–141](https://doi.org/10.3934/mbe.2017009), Theorems 3.1 and 4.1.
- [T. Li, Global solutions and zero relaxation limit for a traffic flow model, *SIAM J. Appl. Math.* 61 (2000), 1042–1061](https://doi.org/10.1137/S0036139999356788), Section 4, Theorem 4.1.
