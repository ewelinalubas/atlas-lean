# Control barrier–value function unification of CBFs and HJI reachability under bounded thrust

The viscosity solution $B_\gamma(x, t)$ of the exponentially discounted Hamilton–Jacobi–Isaacs variational inequality with decay rate $\gamma \ge 0$ is the maximal valid input-constrained control barrier function under bounded thrust $u \in \mathcal{U}$ and bounded disturbance $d \in \mathcal{D}$.

Consider a bounded uniformly Lipschitz control- and disturbance-affine proximity-operations system $\dot x = f(x) + g(x) u + p(x) d$ with compact convex thruster set $\mathcal{U} \subset \mathbb{R}^m$, compact disturbance set $\mathcal{D} \subset \mathbb{R}^q$, and safe set $\mathcal{S} = \{x \in \mathbb{R}^n : h_s(x) \ge 0\}$ ($h_s$ bounded and Lipschitz). Fix a CBF decay rate $\gamma \ge 0$.

Define the **Control Barrier–Value Function (CBVF)** on $\mathbb{R}^n \times [-T, 0]$ ($T > 0$) by

$$
B_\gamma(x, t) = \inf_{\beta \in \mathcal{B}(t)} \sup_{u \in \mathfrak{U}(t)} \min_{s \in [t, 0]} e^{\gamma(s - t)}\,h_s\bigl(\xi_{x,t}^{u, \beta[u]}(s)\bigr).
$$

**Theorem (Choi–Lee–Sreenath–Tomlin–Herbert CBVF unification).**
1. **Discounted HJI variational inequality.** $B_\gamma(x, t)$ is the unique bounded uniformly continuous viscosity solution of the terminal-value discounted HJI-VI

$$
\min\!\Bigl\{h_s(x) - B_\gamma(x, t),\;\frac{\partial B_\gamma}{\partial t}(x, t) + \max_{u \in \mathcal{U}} \min_{d \in \mathcal{D}} \nabla_x B_\gamma(x, t)^\top \bigl(f(x) + g(x)u + p(x)d\bigr) + \gamma B_\gamma(x, t)\Bigr\} = 0,
$$

with terminal condition $B_\gamma(x, 0) = h_s(x)$.
2. **Maximality among saturated CBFs.** For $\gamma = 0$, $B_0(x, t)$ reduces identically to the standard HJI reachability value function $V(x, t)$ whose superlevel set $\{B_0(\cdot, -T) \ge 0\}$ is the exact $T$-horizon robust viability kernel. For every $\gamma > 0$, any continuously differentiable robust input-constrained CBF $h(x)$ satisfying $h(x) \le h_s(x)$ and $\max_{u \in \mathcal{U}} \min_{d \in \mathcal{D}} \dot h(x, u, d) \ge -\gamma h(x)$ obeys $h(x) \le B_\gamma(x, -T)$ for all $x$ and $T > 0$; passing to the infinite-horizon limit $B_\gamma^\infty(x) = \lim_{T \to \infty} B_\gamma(x, -T)$ (when it exists) yields the **largest robust forward-invariant safe set** certifiable at decay rate $\gamma$ under actuator saturation $u \in \mathcal{U}$.

## Expansion

Breaking this unification theorem into ready pages requires:

1. **Discounted dynamic programming principle.** Prove the time-discounted DPP $B_\gamma(x, t) = \inf_\beta \sup_u \min\{\min_{s \in [t, t+\tau]} e^{\gamma(s-t)} h_s(\xi(s)),\; e^{\gamma\tau} B_\gamma(\xi(t+\tau), t+\tau)\}$ and verify that $B_\gamma$ is the unique viscosity solution of the discounted HJI-VI.
2. **Comparison bound for any valid saturated CBF.** Apply Grönwall's inequality along trajectories satisfying $\dot h + \gamma h \ge 0$ to show $e^{\gamma(s-t)} h(\xi(s)) \ge h(x)$ for $s \in [t, 0]$, yielding $h(x) \le B_\gamma(x, t)$ globally for every valid $C^1$ saturated CBF $h \le h_s$.
3. **Nonsmooth viscosity-gradient safety filter.** Show that at differentiable points of $B_\gamma^\infty$ (and via Clarke generalized gradients at kinks), the linear-in-$u$ constraint $\max_{u \in \mathcal{U}} \min_{d \in \mathcal{D}} \nabla B_\gamma^\infty(x)^\top (f + gu + pd) + \gamma B_\gamma^\infty(x) \ge 0$ is automatically feasible on $\{B_\gamma^\infty \ge 0\}$.

## Depends on

- [Backward reachable tube and Hamilton–Jacobi–Isaacs variational inequality](backward-reachable-tube-and-hji-variational-inequality.md)
- [Hamilton–Jacobi–Isaacs characterization of viability and discriminating kernels](hji-viability-characterization-of-collision-free-proximity-sets.md)
- [Input-constrained control barrier functions under actuator saturation](control-barrier-functions-under-input-saturation.md)

## Proof depends on

- [Backward reachable tube and Hamilton–Jacobi–Isaacs variational inequality](backward-reachable-tube-and-hji-variational-inequality.md)
- [Input-constrained control barrier functions under actuator saturation](control-barrier-functions-under-input-saturation.md)

## Sources

- J. J. Choi, D. Lee, K. Sreenath, C. J. Tomlin, and S. L. Herbert, *Robust control barrier–value functions for safety-critical control*, Proceedings of the 60th IEEE Conference on Decision and Control (CDC), 2021, 6814–6821, [doi:10.1109/CDC45484.2021.9683085](https://doi.org/10.1109/CDC45484.2021.9683085), Section III, Theorem 3 (CBVF as viscosity solution of discounted HJI-VI and maximality).
- S. Tonkens and S. Herbert, *Refining control barrier functions through Hamilton–Jacobi reachability*, Proceedings of the 2022 IEEE/RSJ International Conference on Intelligent Robots and Systems (IROS), 13355–13362, [doi:10.1109/IROS47612.2022.9981140](https://doi.org/10.1109/IROS47612.2022.9981140), Section III.
