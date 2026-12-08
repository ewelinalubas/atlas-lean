# Forward invariance and Lipschitz feasibility of saturated CBF safety filters

Under strict input-constrained CBF feasibility $L_f h(x) + \sigma_{\mathcal{U}}(L_g h(x)^\top) + \alpha(h(x)) > 0$ on $\mathcal{C}$ with compact strictly convex (or polytopic) $\mathcal{U}$, the saturated CBF-QP safety filter is everywhere feasible, locally Lipschitz, and renders $\mathcal{C}$ forward invariant.

Consider $\dot x = f(x) + g(x) u$ on an open set $D \subseteq \mathbb{R}^n$ with locally Lipschitz $f, g$, a nonempty compact convex actuator set $\mathcal{U} \subset \mathbb{R}^m$ (specified either by a Euclidean thrust ball $\|u\|_2 \le u_{\max}$ or a polytope $A_u u \le b_u$), a locally Lipschitz nominal controller $u_{\mathrm{nom}} : D \to \mathbb{R}^m$, and a $C^1$ function $h : D \to \mathbb{R}$ with locally Lipschitz gradient and safe set $\mathcal{C} = \{x \in D : h(x) \ge 0\} \subset D$ ($\nabla h(x) \neq 0$ on $\partial\mathcal{C}$).

For each $x \in \mathcal{C}$, define the **saturated CBF safety-filter convex program**

$$
u^\star(x) = \arg\min_{u \in \mathcal{U}} \frac{1}{2}\|u - u_{\mathrm{nom}}(x)\|_2^2 \qquad \text{subject to} \qquad L_f h(x) + L_g h(x)\,u + \alpha(h(x)) \ge 0,
$$

where $\alpha$ is locally Lipschitz extended class-$\mathcal{K}_\infty$.

**Theorem (Saturated CBF-QP feasibility, regularity, and forward invariance).** Suppose the **strict input-constrained CBF condition** holds on $\mathcal{C}$:

$$
L_f h(x) + \sigma_{\mathcal{U}}\bigl(L_g h(x)^\top\bigr) + \alpha\bigl(h(x)\bigr) > 0 \qquad \forall x \in \mathcal{C}.
$$

Then:
1. **Unique global feasibility.** For every $x \in \mathcal{C}$, the feasible half-space intersection $\mathcal{K}_{\mathrm{cbf}}(x) = \{u \in \mathcal{U} : L_f h(x) + L_g h(x)\,u + \alpha(h(x)) \ge 0\}$ is nonempty, compact, and convex with Slater strict feasibility, so the strictly convex quadratic objective admits a unique minimizer $u^\star(x) \in \mathcal{U}$.
2. **Local Lipschitz continuity.** Whenever the active constraints of the QP (comprising the CBF half-space and the active boundary constraints of $\mathcal{U}$) satisfy the linear independence constraint qualification (LICQ) at every $x \in \mathcal{C}$ — for example, for a polytopic $\mathcal{U}$ under non-degenerate active-face gradients or for $\mathcal{U} = \{u : \|u\|_2 \le u_{\max}\}$ whenever $u^\star(x)$ does not hit a degenerate tangency — the feedback map $x \mapsto u^\star(x)$ is locally Lipschitz continuous on $\mathcal{C}$ by parametric convex-program strong regularity (Hager 1979; Robinson 1980).
3. **Forward invariance under actuator saturation.** Under local Lipschitz continuity of $u^\star$, every maximal solution of the closed-loop system $\dot x = f(x) + g(x) u^\star(x)$ starting in $x(0) \in \mathcal{C}$ remains inside $\mathcal{C}$ for its entire maximal interval of existence while strictly respecting $u^\star(x(t)) \in \mathcal{U}$.

**Proof.** Compactness of $\mathcal{U}$ guarantees that $\max_{u \in \mathcal{U}} L_g h(x) u = \sigma_{\mathcal{U}}(L_g h(x)^\top)$ is attained at some $\hat u(x) \in \mathcal{U}$; strict positivity $L_f h(x) + L_g h(x)\hat u(x) + \alpha(h(x)) > 0$ implies $\mathcal{K}_{\mathrm{cbf}}(x)$ is nonempty and satisfies Slater's condition. As the metric projection of $u_{\mathrm{nom}}(x)$ onto the nonempty closed convex set $\mathcal{K}_{\mathrm{cbf}}(x)$, $u^\star(x)$ exists and is unique. Because the objective Hessian is $I_m \succ 0$ (strong second-order sufficiency holds identically), Hager's and Robinson's Lipschitz stability theorems for strictly convex parametric programs under LICQ and locally Lipschitz data $(L_f h, L_g h, \alpha \circ h, u_{\mathrm{nom}})$ establish local Lipschitz continuity of $x \mapsto u^\star(x)$ on $\mathcal{C}$. Consequently, the closed-loop vector field $f + g u^\star$ is locally Lipschitz on $\mathcal{C}$ and satisfies $\dot h(x) = L_f h(x) + L_g h(x) u^\star(x) \ge -\alpha(h(x))$ everywhere on $\mathcal{C}$, so the zeroing CBF forward-invariance theorem yields forward invariance of $\mathcal{C}$.

## Depends on

- [Control barrier functions keep the safe set forward invariant](../../../../Analysis/control-theory/nonlinear-controllability-and-stabilisation/control-barrier-functions-keep-the-safe-set-forward-invariant.md)
- [CLF–CBF quadratic program for unified stabilization and safety](../../robot-dynamics-and-control/clf-cbf-quadratic-program-unified-control.md)
- [Input-constrained control barrier functions under actuator saturation](control-barrier-functions-under-input-saturation.md)

## Proof depends on

- [Control barrier functions keep the safe set forward invariant](../../../../Analysis/control-theory/nonlinear-controllability-and-stabilisation/control-barrier-functions-keep-the-safe-set-forward-invariant.md)
- [Input-constrained control barrier functions under actuator saturation](control-barrier-functions-under-input-saturation.md)

## Sources

- W. W. Hager, *Lipschitz continuity for constrained processes*, SIAM Journal on Control and Optimization 17(3) (1979), 321–338, [doi:10.1137/0317026](https://doi.org/10.1137/0317026), Theorem 3.1 (Lipschitz stability of strictly convex QPs under LICQ).
- S. M. Robinson, *Strongly regular generalized equations*, Mathematics of Operations Research 5(1) (1980), 43–62, [doi:10.1287/moor.5.1.43](https://doi.org/10.1287/moor.5.1.43), Theorem 2.1 (Parametric strong regularity under LICQ).
- J. Breeden and D. Panagou, *Robust control barrier functions under high relative degree and input constraints for satellite trajectories*, Automatica 155 (2023), 111109, [doi:10.1016/j.automatica.2023.111109](https://doi.org/10.1016/j.automatica.2023.111109), Section 2.
- D. R. Agrawal and D. Panagou, *Safe control synthesis via input constrained control barrier functions*, Proceedings of the 60th IEEE Conference on Decision and Control (CDC), 2021, 6113–6118, [doi:10.1109/CDC45484.2021.9682940](https://doi.org/10.1109/CDC45484.2021.9682940), Section III.
