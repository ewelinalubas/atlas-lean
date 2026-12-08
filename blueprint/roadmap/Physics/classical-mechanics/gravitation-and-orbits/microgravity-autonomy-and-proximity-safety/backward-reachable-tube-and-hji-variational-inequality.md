# Backward reachable tube and Hamilton–Jacobi–Isaacs variational inequality

The avoid-game lower value function $V(x, t)$ is the unique bounded uniformly continuous viscosity solution of the Hamilton–Jacobi–Isaacs variational inequality $\min\{\ell(x) - V(x, t),\, V_t + H(x, \nabla V)\} = 0$, whose strict zero sublevel set coincides with the frozen-target PDE solution and equals the exact backward reachable tube.

Consider the two-player zero-sum proximity-safety differential game on $\mathbb{R}^n \times [-T, 0]$ ($T > 0$) with bounded uniformly Lipschitz dynamics $f(x, u, d)$, compact sets $\mathcal{U}, \mathcal{D}$, bounded Lipschitz target function $\ell : \mathbb{R}^n \to \mathbb{R}$, and avoid-game lower value function $V(x, t) = \inf_{\beta \in \mathcal{B}(t)} \sup_{u \in \mathfrak{U}(t)} \min_{s \in [t, 0]} \ell(\xi_{x,t}^{u, \beta[u]}(s))$. Define the **Isaacs Hamiltonian**

$$
H(x, p) = \max_{u \in \mathcal{U}} \min_{d \in \mathcal{D}} p^\top f(x, u, d) \qquad (x, p \in \mathbb{R}^n).
$$

Define the **backward reachable tube (BRT)** of the open keep-out interior $\mathcal{K}^\circ = \{x : \ell(x) < 0\}$ over horizon $T > 0$ as the set of states from which the disturbance can force entry into $\mathcal{K}^\circ$ within $[-T, 0]$ despite optimal control:

$$
\operatorname{BRT}(T) = \Bigl\{x \in \mathbb{R}^n : \exists\,\beta \in \mathcal{B}(-T),\;\forall u \in \mathfrak{U}(-T),\;\exists s \in [-T, 0],\;\xi_{x,-T}^{u,\beta[u]}(s) \in \mathcal{K}^\circ\Bigr\}.
$$

**Theorem (Mitchell–Bayen–Tomlin HJI reachability theorem).**
1. **Viscosity-solution characterization.** The value function $V(x, t)$ is bounded and uniformly continuous on $\mathbb{R}^n \times [-T, 0]$, and is the unique viscosity solution of the terminal-value **Hamilton–Jacobi–Isaacs variational inequality (HJI-VI)**

$$
\min\!\Bigl\{\ell(x) - V(x, t),\;\frac{\partial V}{\partial t}(x, t) + H\bigl(x, \nabla_x V(x, t)\bigr)\Bigr\} = 0 \quad \text{on } \mathbb{R}^n \times (-T, 0), \qquad V(x, 0) = \ell(x)
$$

(and the frozen-target Hamilton–Jacobi–Isaacs PDE $\frac{\partial \tilde V}{\partial t}(x, t) + \min\bigl\{0,\, H(x, \nabla_x \tilde V(x, t))\bigr\} = 0$ with $\tilde V(x, 0) = \ell(x)$ shares the identical strict zero sublevel set $\{\tilde V(\cdot, -T) < 0\} = \{V(\cdot, -T) < 0\}$; Mitchell–Bayen–Tomlin 2005).
2. **Exact backward reachable tube identity.** For every $T > 0$,

$$
\operatorname{BRT}(T) = \{x \in \mathbb{R}^n : V(x, -T) < 0\}.
$$

Its complement $\{x \in \mathbb{R}^n : V(x, -T) \ge 0\}$ is the exact set of states from which for every non-anticipative disturbance strategy $\beta \in \mathcal{B}(-T)$ (and every $\varepsilon > 0$) there exists an admissible thruster control $u \in \mathfrak{U}(-T)$ keeping $\ell(\xi(s)) \ge -\varepsilon$ on $[-T, 0]$ (and under Isaacs' minimax condition $\max_u \min_d p^\top f = \min_d \max_u p^\top f$, where upper and lower values coincide, the chaser possesses a non-anticipative safety strategy avoiding $\mathcal{K}^\circ$ for duration $T$ against every measurable disturbance signal). Whenever $V$ is differentiable at $(x, t)$, the optimal safety-preserving thruster law is $u^\star(x, t) \in \arg\max_{u \in \mathcal{U}} \min_{d \in \mathcal{D}} \nabla_x V(x, t)^\top f(x, u, d)$.

## Expansion

Breaking this theorem into modular ready pages requires:

1. **Dynamic programming principle (DPP) for the minimum-over-time payoff.** Prove that for every $-T \le t \le t + \tau \le 0$, $V(x, t) = \inf_{\beta \in \mathcal{B}(t)} \sup_{u \in \mathfrak{U}(t)} \min\bigl\{\min_{s \in [t, t+\tau]} \ell(\xi(s)),\; V(\xi(t+\tau), t+\tau)\bigr\}$ using concatenation of non-anticipative strategies.
2. **Viscosity sub- and supersolution verification.** Apply the DPP with smooth test functions $\phi \in C^1(\mathbb{R}^n \times (-T, 0))$ touching $V$ from above and below to prove $V$ satisfies the HJI-VI in the Crandall–Lions viscosity sense (Evans–Souganidis 1984; Mitchell–Bayen–Tomlin 2005).
3. **Comparison principle and uniqueness for obstacle-type HJI-VI.** Extend the first-order viscosity comparison principle to the obstacle variational inequality $\min\{\ell - V, V_t + H(x, \nabla V)\} = 0$ to conclude uniqueness of $V$ and deduce the exact level-set identity $\operatorname{BRT}(T) = \{V(\cdot, -T) < 0\}$ (Fisac et al. 2015).

## Depends on

- [Viscosity solution of a first-order equation](../../../../Analysis/partial-differential-equations/viscosity-solutions-of-hamilton-jacobi-equations/is-viscosity-solution.md)
- [Comparison principle for first-order equations, continuous case](../../../../Analysis/partial-differential-equations/viscosity-solutions-of-hamilton-jacobi-equations/comparison-principle-continuous-case.md)
- [Two-player zero-sum differential game for spacecraft proximity safety](two-player-zero-sum-differential-game-for-proximity-safety.md)

## Proof depends on

- [Viscosity solution of a first-order equation](../../../../Analysis/partial-differential-equations/viscosity-solutions-of-hamilton-jacobi-equations/is-viscosity-solution.md)
- [Comparison principle for first-order equations, continuous case](../../../../Analysis/partial-differential-equations/viscosity-solutions-of-hamilton-jacobi-equations/comparison-principle-continuous-case.md)
- [Two-player zero-sum differential game for spacecraft proximity safety](two-player-zero-sum-differential-game-for-proximity-safety.md)

## Sources

- I. M. Mitchell, A. M. Bayen, and C. J. Tomlin, *A time-dependent Hamilton–Jacobi formulation of reachable sets for continuous dynamic games*, IEEE Transactions on Automatic Control 50(7) (2005), 947–957, [doi:10.1109/TAC.2005.851439](https://doi.org/10.1109/TAC.2005.851439), Section III, Theorem 2.
- J. F. Fisac, M. Chen, C. J. Tomlin, and S. S. Sastry, *Reach-avoid problems with time-varying dynamics, targets and constraints*, Proceedings of the 18th International Conference on Hybrid Systems: Computation and Control (HSCC), 2015, 11–20, [doi:10.1145/2728606.2728612](https://doi.org/10.1145/2728606.2728612), Theorem 1 (HJI variational inequality for backward reachable tubes).
- L. C. Evans and P. E. Souganidis, *Differential games and representation formulas for solutions of Hamilton–Jacobi–Isaacs equations*, Indiana University Mathematics Journal 33(5) (1984), 773–797, [doi:10.1512/iumj.1984.33.33040](https://doi.org/10.1512/iumj.1984.33.33040), Theorem 4.1.
