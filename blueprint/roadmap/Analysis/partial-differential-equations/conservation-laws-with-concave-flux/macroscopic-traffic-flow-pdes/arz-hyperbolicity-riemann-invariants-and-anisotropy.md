# Hyperbolicity, characteristic fields, and anisotropy of the ARZ system

On the non-vacuum region $\rho > 0$, the homogeneous Aw–Rascle–Zhang system is strictly hyperbolic with eigenvalues $\lambda_1 = v - \rho p'(\rho) < \lambda_2 = v$, satisfying traffic anisotropy with a genuinely nonlinear 1-field and a linearly degenerate 2-field.

Let $p \in C^2((0, \rho_{\max}])$ satisfy $p'(\rho) > 0$ and $(\rho\, p(\rho))'' > 0$ on $(0, \rho_{\max}]$. Consider the homogeneous Aw–Rascle–Zhang system in conservative variables $U = (\rho, y)$ with $v = y/\rho - p(\rho)$ on $\Omega = \{(\rho, y) : \rho \in (0, \rho_{\max}],\; v \ge 0\}$. Then at every $U \in \Omega$:

1. (**Strict hyperbolicity and anisotropy.**) The flux Jacobian $DF(U)$ has two real, strictly ordered eigenvalues

$$
\lambda_1(\rho, v) = v - \rho\, p'(\rho) < \lambda_2(\rho, v) = v.
$$

Because $\lambda_1 < \lambda_2 = v$, no wave propagates faster than the local vehicle velocity $v$.
2. (**Characteristic field structure.**) Corresponding right eigenvectors in $(\rho, v)$ coordinates are $r_1 = (1, -p'(\rho))^\top$ and $r_2 = (1, 0)^\top$. The 1-characteristic field is **genuinely nonlinear**, since $\nabla \lambda_1 \cdot r_1 = -(\rho\, p(\rho))'' < 0$ everywhere on $\Omega$, while the 2-characteristic field is **linearly degenerate**, since $\nabla \lambda_2 \cdot r_2 = 0$ identically.
3. (**Riemann invariants.**) The functions $w = v + p(\rho)$ and $v$ form a global coordinate system of Riemann invariants on $\Omega$: $w$ is constant across 1-rarefaction waves and across 1-shocks (satisfies $\nabla w \cdot r_1 = 0$), while $v$ is constant across 2-contact discontinuities (satisfies $\nabla v \cdot r_2 = 0$).

## Depends on

- [Aw–Rascle–Zhang second-order traffic system](aw-rascle-zhang-second-order-traffic-system.md)

## Proof depends on

- [Aw–Rascle–Zhang second-order traffic system](aw-rascle-zhang-second-order-traffic-system.md)

## Sources

- [A. Aw and M. Rascle, Resurrection of "second order" models of traffic flow, *SIAM J. Appl. Math.* 60 (2000), 916–938](https://doi.org/10.1137/S0036139997332099), Section 2, Proposition 2.1.
- [M. Garavello and B. Piccoli, Traffic flow on a road network using the Aw–Rascle model, *Comm. Partial Differential Equations* 31 (2006), 243–275](https://doi.org/10.1080/03605300500358053), Section 2.
