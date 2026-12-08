# Hamilton–Jacobi–Isaacs characterization of viability and discriminating kernels

Under bounded Lipschitz dynamics and Isaacs' minimax condition, the infinite-horizon viability (discriminating) kernel of a closed proximity-operations safe set $\mathcal{S} = \{x : g(x) \ge 0\}$ equals the nonnegative superlevel set $\bigcap_{T > 0} \{x : V(x, -T) \ge 0\}$ of the HJI variational inequality.

Let $\mathcal{S} = \{x \in \mathbb{R}^n : g(x) \ge 0\}$ be a closed proximity-operations safe set defined by a bounded Lipschitz function $g : \mathbb{R}^n \to \mathbb{R}$ (so $\mathcal{K}^\circ = \{x : g(x) < 0\}$ is the unsafe failure set), and let $\dot x = f(x, u, d)$ satisfy the bounded uniform-Lipschitz hypotheses with compact $\mathcal{U}, \mathcal{D}$, Filippov convexity of the velocity sets $\{f(x, u, d) : u \in \mathcal{U}\}$ for every $(x, d) \in \mathbb{R}^n \times \mathcal{D}$, and Isaacs' minimax condition

$$
\max_{u \in \mathcal{U}} \min_{d \in \mathcal{D}} p^\top f(x, u, d) = \min_{d \in \mathcal{D}} \max_{u \in \mathcal{U}} p^\top f(x, u, d) \qquad \forall x, p \in \mathbb{R}^n
$$

(automatically satisfied by control- and disturbance-affine dynamics $\dot x = f_0(x) + G_u(x)u + G_d(x)d$ with compact convex $\mathcal{U}$). Let $V(x, t)$ be the unique viscosity solution of the avoid HJI variational inequality with terminal data $V(x, 0) = g(x)$.

**Theorem (HJI characterization of finite- and infinite-horizon viability kernels).**
1. **Finite-horizon viability kernel.** For every $T > 0$, the closed set $\mathcal{V}_T = \{x \in \mathbb{R}^n : V(x, -T) \ge 0\}$ equals the exact finite-horizon robust viability kernel of $\mathcal{S}$ over $[0, T]$ (the set of states that can be kept in $\mathcal{S}$ for duration $T$ against all bounded disturbances).
2. **Monotone convergence to the discriminating kernel.** Because $T \mapsto V(x, -T)$ is nonincreasing and bounded below (by $\inf g$), the pointwise limit $V_\infty(x) = \inf_{T > 0} V(x, -T) = \lim_{T \to \infty} V(x, -T)$ always exists, the family $\{\mathcal{V}_T\}_{T > 0}$ is nested and decreasing ($\mathcal{V}_{T_2} \subseteq \mathcal{V}_{T_1} \subseteq \mathcal{S}$ for $T_2 \ge T_1 > 0$), and under Filippov convexity of $f(x, \mathcal{U}, d)$ the infinite-horizon robust discriminating kernel satisfies

$$
\operatorname{Disc}_f(\mathcal{S}) = \bigcap_{T > 0} \mathcal{V}_T = \{x \in \mathbb{R}^n : V_\infty(x) \ge 0\}.
$$

Furthermore, whenever $V(\cdot, -T) \to V_\infty$ locally uniformly, $V_\infty$ is a viscosity solution of the stationary HJI obstacle inequality $\min\{g(x) - V_\infty(x),\; H(x, \nabla V_\infty(x))\} = 0$, and every passively safe invariant relative-orbit set $\mathcal{S}_{\mathrm{ps}} \subseteq \mathcal{S}$ (in the disturbance-free case $\mathcal{D} = \{0\}$) is contained in $\operatorname{Viab}_f(\mathcal{S})$.

## Expansion

Decomposing this frontier theorem into ready concept pages requires:

1. **Isaacs minimax equivalence of upper and lower value functions.** Prove that under Isaacs' minimax condition $H^-(x, p) = H^+(x, p)$, the lower and upper avoid value functions coincide ($V^- = V^+$), closing the informational gap between disturbance-first and control-first strategies (Evans–Souganidis 1984).
2. **Monotonicity and compact-intersection characterization of $\operatorname{Disc}_f(\mathcal{S})$.** Prove $V(x, -T_2) \le V(x, -T_1) \le g(x)$ for $T_2 \ge T_1 > 0$, deduce $\mathcal{V}_{T_2} \subseteq \mathcal{V}_{T_1}$, and use compactness/weak-* sequential compactness of measurable controls (under Filippov convexity of $f(x, \mathcal{U}, d)$) to prove that any point in $\bigcap_{T > 0} \mathcal{V}_T$ admits an infinite-horizon safe strategy (Lygeros 2004; Margellos–Lygeros 2011).
3. **Stationary HJI limit via Barles–Souganidis / viscosity stability.** Pass to the limit $T \to \infty$ using stability of viscosity solutions to obtain the stationary obstacle inequality for $V_\infty$.

## Depends on

- [Backward reachable tube and Hamilton–Jacobi–Isaacs variational inequality](backward-reachable-tube-and-hji-variational-inequality.md)
- [Viability kernel and robust discriminating kernel for continuous-time safety](viability-kernel-and-maximal-controlled-invariant-safe-set.md)
- [Passive safety and abort-invariant relative orbit sets for microgravity proximity operations](passive-safety-and-abort-invariant-relative-orbit-sets.md)

## Proof depends on

- [Backward reachable tube and Hamilton–Jacobi–Isaacs variational inequality](backward-reachable-tube-and-hji-variational-inequality.md)
- [Viability kernel and robust discriminating kernel for continuous-time safety](viability-kernel-and-maximal-controlled-invariant-safe-set.md)

## Sources

- J. Lygeros, *On reachability and minimum cost optimal control*, Automatica 40(6) (2004), 917–927, [doi:10.1016/j.automatica.2004.01.012](https://doi.org/10.1016/j.automatica.2004.01.012), Section 4, Theorem 5 (Viability kernel from Hamilton–Jacobi reachability).
- K. Margellos and J. Lygeros, *Hamilton–Jacobi formulation for reach–avoid differential games*, IEEE Transactions on Automatic Control 56(8) (2011), 1849–1861, [doi:10.1109/TAC.2011.2105730](https://doi.org/10.1109/TAC.2011.2105730), Section III, Theorem 3.
- I. M. Mitchell, A. M. Bayen, and C. J. Tomlin, *A time-dependent Hamilton–Jacobi formulation of reachable sets for continuous dynamic games*, IEEE Transactions on Automatic Control 50(7) (2005), 947–957, [doi:10.1109/TAC.2005.851439](https://doi.org/10.1109/TAC.2005.851439), Section III.
