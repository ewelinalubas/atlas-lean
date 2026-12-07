# Global Riemann solution and invariant domain for the Aw–Rascle–Zhang system

For any Riemann states in the physically admissible invariant domain $\mathcal{D}$, the homogeneous Aw–Rascle–Zhang system admits a unique self-similar Lax-entropic solution that preserves nonnegativity of both density and velocity.

Let $v_{\max} > 0$, let $p \in C^2((0, \infty)) \cap C^0([0, \infty))$ satisfy $p(0) = 0$, $p'(\rho) > 0$, $(\rho\, p(\rho))'' > 0$ on $(0, \infty)$, and $\lim_{\rho \to \infty} p(\rho) > v_{\max}$, so that $\rho_{\max} := p^{-1}(v_{\max}) > 0$ is uniquely defined. Define the closed domain

$$
\mathcal{D} = \bigl\{(\rho, v) \in \mathbb{R}^2 : \rho \ge 0,\; 0 \le v \le v_{\max},\; v + p(\rho) \le v_{\max}\bigr\}
$$

(bounded in density by $\rho \le \rho_{\max}$). Given any left and right states $U_L = (\rho_L, v_L)$ and $U_R = (\rho_R, v_R)$ in $\mathcal{D}$ with $\rho_L > 0$, the homogeneous ARZ Riemann problem has a unique self-similar weak solution taking values in $\mathcal{D}$ for all $(x, t) \in \mathbb{R} \times (0, \infty)$, structured as a 1-wave followed by a 2-contact discontinuity:

1. (**Non-vacuum intermediate state.**) If $\rho_R > 0$ and $v_R < w_L := v_L + p(\rho_L)$, there is a unique intermediate state $U_M = (\rho_M, v_M) \in \mathcal{D}$ defined by $v_M = v_R$ and $p(\rho_M) = w_L - v_R > 0$. The transition from $U_L$ to $U_M$ is a Lax 1-shock if $\rho_L < \rho_M$ (equivalently $v_L > v_R$) or a centered 1-rarefaction wave if $\rho_L > \rho_M$ (equivalently $v_L < v_R$), followed by a 2-contact discontinuity from $U_M$ to $U_R$ moving at speed $v_R$.
2. (**Vacuum formation.**) If $\rho_R = 0$ or $v_R \ge w_L$, a 1-rarefaction connects $U_L$ to vacuum $\rho_M = 0$ (where $v = w_L$), followed by vacuum up to $x = v_R t$ (when $\rho_R > 0$) and a vacuum-to-$U_R$ contact discontinuity at speed $v_R$.

In particular, $\mathcal{D}$ is positively invariant for the Riemann solver, so vehicle velocities remain nonnegative ($v \ge 0$) and densities never exceed $\rho_{\max}$.

## Depends on

- [Hyperbolicity, characteristic fields, and anisotropy of the ARZ system](arz-hyperbolicity-riemann-invariants-and-anisotropy.md)
- [Lax's solution of the Riemann problem for small data](../../riemann-problem-for-hyperbolic-systems/lax-s-solution-of-the-riemann-problem-for-small-data.md)

## Proof depends on

- [Hyperbolicity, characteristic fields, and anisotropy of the ARZ system](arz-hyperbolicity-riemann-invariants-and-anisotropy.md)
- [Lax's solution of the Riemann problem for small data](../../riemann-problem-for-hyperbolic-systems/lax-s-solution-of-the-riemann-problem-for-small-data.md)

## Sources

- [A. Aw and M. Rascle, Resurrection of "second order" models of traffic flow, *SIAM J. Appl. Math.* 60 (2000), 916–938](https://doi.org/10.1137/S0036139997332099), Section 3, Theorems 3.1–3.2.
- [M. Garavello and B. Piccoli, Traffic flow on a road network using the Aw–Rascle model, *Comm. Partial Differential Equations* 31 (2006), 243–275](https://doi.org/10.1080/03605300500358053), Section 2, Proposition 2.1.
