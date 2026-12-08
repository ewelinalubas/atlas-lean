# Implicit backup-set control barrier functions for bounded-actuation safety

Given a bounded backup policy $u_b : \mathbb{R}^n \to \mathcal{U}$ rendering a small backup set $\mathcal{C}_b \subseteq \mathcal{S}$ forward invariant, the implicit safe set $\mathcal{C}_I$ of states whose backup flow stays in $\mathcal{S}$ over $[0, T]$ and reaches $\mathcal{C}_b$ at $T$ is controlled forward invariant under $u \in \mathcal{U}$.

Consider a $C^1$ control-affine system $\dot x = f(x) + g(x) u$ with compact convex input constraint set $\mathcal{U} \subset \mathbb{R}^m$ and closed safe constraint set $\mathcal{S} = \{x \in \mathbb{R}^n : h_s(x) \ge 0\}$ ($h_s \in C^1$). Suppose a known $C^1$ **backup control law** $u_b : \mathbb{R}^n \to \mathcal{U}$ generates a unique forward-complete closed-loop flow $\phi_b(\tau; x)$ ($\tau \ge 0$) under $\dot\xi = f_{\mathrm{cl}}(\xi) = f(\xi) + g(\xi) u_b(\xi)$, and suppose $\mathcal{C}_b = \{x \in \mathbb{R}^n : h_b(x) \ge 0\} \subseteq \mathcal{S}$ ($h_b \in C^1$) is a **backup invariant set** under $u_b$: $\phi_b(\tau; x) \in \mathcal{C}_b$ for all $x \in \mathcal{C}_b$ and all $\tau \ge 0$ (for microgravity proximity operations, $u_b \equiv 0$ on a passively safe CW safety ellipse, or a bounded braking maneuver to a holding orbit).

Fix a backup horizon $T > 0$ and define the **implicit safe set**

$$
\mathcal{C}_I = \bigl\{x \in \mathbb{R}^n : h_s(\phi_b(\tau; x)) \ge 0\ \forall \tau \in [0, T] \text{ and } h_b(\phi_b(T; x)) \ge 0\bigr\}.
$$

Let $\Phi_b(\tau; x) = \frac{\partial \phi_b(\tau; x)}{\partial x} \in \mathbb{R}^{n \times n}$ denote the **sensitivity matrix** solving the variational ODE $\frac{d}{d\tau}\Phi_b(\tau; x) = D f_{\mathrm{cl}}(\phi_b(\tau; x))\,\Phi_b(\tau; x)$ with $\Phi_b(0; x) = I_n$.

**Theorem (Gurriet–Singletary–Ames implicit backup-set CBF).**
1. **Controlled forward invariance of $\mathcal{C}_I$.** The implicit set $\mathcal{C}_I$ satisfies $\mathcal{C}_b \subseteq \mathcal{C}_I \subseteq \mathcal{S}$ and is controlled forward invariant under bounded actuation $u \in \mathcal{U}$ (in fact, $u = u_b(x) \in \mathcal{U}$ always keeps $\mathcal{C}_I$ forward invariant).
2. **Boundary feasibility of sensitivity-based barrier constraints.** For any extended class-$\mathcal{K}_\infty$ function $\alpha$, define the family of linear-in-$u$ barrier constraints at state $x \in \mathcal{C}_I$:

$$
\nabla h_s\bigl(\phi_b(\tau; x)\bigr)^\top \Phi_b(\tau; x)\bigl(f(x) + g(x) u\bigr) \ge -\alpha\bigl(h_s(\phi_b(\tau; x))\bigr) \quad (\tau \in [0, T]),
$$

$$
\nabla h_b\bigl(\phi_b(T; x)\bigr)^\top \Phi_b(T; x)\bigl(f(x) + g(x) u\bigr) \ge -\alpha\bigl(h_b(\phi_b(T; x))\bigr).
$$

Because $\Phi_b(\tau; x) f_{\mathrm{cl}}(x) = f_{\mathrm{cl}}(\phi_b(\tau; x))$ by flow invariance, at every active boundary index where $h_s(\phi_b(\tau; x)) = 0$ (with $\tau \in [0, T]$) or $h_b(\phi_b(T; x)) = 0$, the backup control $u = u_b(x) \in \mathcal{U}$ satisfies the corresponding barrier inequality (since $\tau \mapsto h_s(\phi_b(\tau; x))$ attains its minimum $0$ at $\tau$ on $[0, T]$, forcing its right derivative $\nabla h_s^\top f_{\mathrm{cl}}(\phi_b(\tau; x)) \ge 0$, and $h_b$ is a valid barrier for $\mathcal{C}_b$ under $u_b$). Moreover, if $\alpha$ is chosen sufficiently large so that $\nabla h_s(\phi_b(\tau; x))^\top f_{\mathrm{cl}}(\phi_b(\tau; x)) \ge -\alpha(h_s(\phi_b(\tau; x)))$ holds along backup flows (as in Gurriet et al. 2020), then $u = u_b(x) \in \mathcal{U}$ is feasible for the entire family of constraints on all of $\mathcal{C}_I$, and any locally Lipschitz selection $u(x) \in \mathcal{U}$ satisfying these constraints keeps $x(t) \in \mathcal{C}_I \subseteq \mathcal{S}$ for all $t \ge 0$.

**Proof.** For any $x \in \mathcal{C}_I$ and $\delta > 0$, flowing under $u_b$ for time $\delta$ produces $x' = \phi_b(\delta; x)$; by the semigroup property $\phi_b(\tau; x') = \phi_b(\tau + \delta; x)$, for $\tau \in [0, T - \delta]$ we have $\phi_b(\tau; x') \in \mathcal{S}$ (as $\tau + \delta \in [0, T]$), while for $\tau \in [T - \delta, T]$ we have $\phi_b(\tau; x') = \phi_b(\tau + \delta - T; \phi_b(T; x)) \in \mathcal{C}_b \subseteq \mathcal{S}$ because $\phi_b(T; x) \in \mathcal{C}_b$ and $\mathcal{C}_b$ is $u_b$-invariant. Hence $x' \in \mathcal{C}_I$, proving $\mathcal{C}_I$ is forward invariant under $u_b$ and contains $\mathcal{C}_b$. Differentiating $h_s(\phi_b(\tau; x(t)))$ and $h_b(\phi_b(T; x(t)))$ with respect to $t$ along $\dot x = f(x) + g(x) u$ via the chain rule yields the exact sensitivity inner products above; at $u = u_b(x)$, differentiating $\phi_b(\tau; \phi_b(t; x)) = \phi_b(\tau + t; x)$ at $t = 0$ gives $\Phi_b(\tau; x) f_{\mathrm{cl}}(x) = \frac{d}{d\tau}\phi_b(\tau; x) = f_{\mathrm{cl}}(\phi_b(\tau; x))$. At any $\tau \in [0, T]$ with $h_s(\phi_b(\tau; x)) = 0$, nonnegativity of $h_s(\phi_b(s; x))$ for $s \ge \tau$ (extending beyond $T$ into $\mathcal{C}_b \subseteq \mathcal{S}$) implies $\frac{d}{d\tau} h_s(\phi_b(\tau; x)) = \nabla h_s^\top f_{\mathrm{cl}}(\phi_b(\tau; x)) \ge 0 = -\alpha(0)$, and similarly $\nabla h_b^\top f_{\mathrm{cl}}(\phi_b(T; x)) \ge 0$ when $h_b(\phi_b(T; x)) = 0$, proving boundary feasibility of $u_b(x) \in \mathcal{U}$ and forward invariance of $\mathcal{C}_I$.

## Depends on

- [Control barrier functions keep the safe set forward invariant](../../../../Analysis/control-theory/nonlinear-controllability-and-stabilisation/control-barrier-functions-keep-the-safe-set-forward-invariant.md)
- [Passive safety and abort-invariant relative orbit sets for microgravity proximity operations](passive-safety-and-abort-invariant-relative-orbit-sets.md)
- [Input-constrained control barrier functions under actuator saturation](control-barrier-functions-under-input-saturation.md)
- [Forward invariance and Lipschitz feasibility of saturated CBF safety filters](saturated-cbf-forward-invariance-and-feasibility-theorem.md)

## Proof depends on

- [Control barrier functions keep the safe set forward invariant](../../../../Analysis/control-theory/nonlinear-controllability-and-stabilisation/control-barrier-functions-keep-the-safe-set-forward-invariant.md)
- [Input-constrained control barrier functions under actuator saturation](control-barrier-functions-under-input-saturation.md)

## Sources

- T. Gurriet, M. Mote, A. Singletary, P. Nilsson, E. Feron, and A. D. Ames, *A scalable safety critical control framework for nonlinear systems*, IEEE Access 8 (2020), 187249–187275, [doi:10.1109/ACCESS.2020.3025248](https://doi.org/10.1109/ACCESS.2020.3025248), Section III, Theorem 1 (Implicit backup-set CBF).
- Y. Chen, A. Singletary, and A. D. Ames, *Guaranteed obstacle avoidance for multi-robot operations with limited actuation: a control barrier function approach*, IEEE Control Systems Letters 5(1) (2021), 127–132, [doi:10.1109/LCSYS.2020.3000748](https://doi.org/10.1109/LCSYS.2020.3000748), Section II.
- J. Breeden and D. Panagou, *Robust control barrier functions under high relative degree and input constraints for satellite trajectories*, Automatica 155 (2023), 111109, [doi:10.1016/j.automatica.2023.111109](https://doi.org/10.1016/j.automatica.2023.111109), Section 3 (Backup-set CBFs for spacecraft proximity operations).
