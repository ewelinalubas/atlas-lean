# Input-constrained control barrier functions under actuator saturation

For a control-affine system $\dot x = f(x) + g(x) u$ with compact convex actuator-saturation set $\mathcal{U} \subset \mathbb{R}^m$, an input-constrained control barrier function (IC-CBF) on $\mathcal{C} = \{h \ge 0\}$ is defined by the support-function inequality $L_f h(x) + \sigma_{\mathcal{U}}(L_g h(x)^\top) \ge -\alpha(h(x))$.

Consider a control-affine dynamical system on an open domain $D \subseteq \mathbb{R}^n$,

$$
\dot x = f(x) + g(x) u, \qquad u \in \mathcal{U} \subset \mathbb{R}^m,
$$

where $f : D \to \mathbb{R}^n$ and $g : D \to \mathbb{R}^{n \times m}$ are locally Lipschitz and the **actuator saturation set** $\mathcal{U} \subset \mathbb{R}^m$ is nonempty, compact, and convex (for example, the Euclidean thruster norm bound $\mathcal{U} = \{u \in \mathbb{R}^m : \|u\|_2 \le u_{\max}\}$ or independent reaction-wheel/thruster box $\mathcal{U} = \prod_{i=1}^m [-u_{\max,i}, u_{\max,i}]$). Let $h : D \to \mathbb{R}$ be continuously differentiable with closed safe superlevel set $\mathcal{C} = \{x \in D : h(x) \ge 0\} \subset D$ and regular boundary ($\nabla h(x) \neq 0$ for all $x \in \partial\mathcal{C}$).

Denote the **support function** of $\mathcal{U}$ by $\sigma_{\mathcal{U}}(v) = \max_{u \in \mathcal{U}} v^\top u$ ($v \in \mathbb{R}^m$). In closed form:
- for the Euclidean thrust ball $\|u\|_2 \le u_{\max}$, $\sigma_{\mathcal{U}}(v) = u_{\max}\|v\|_2$;
- for the symmetric thruster box $|u_i| \le u_{\max,i}$, $\sigma_{\mathcal{U}}(v) = \sum_{i=1}^m u_{\max,i}|v_i|$.

The function $h$ is an **input-constrained (saturated) zeroing control barrier function (IC-CBF)** for $(\mathcal{C}, \mathcal{U})$ if there exists a locally Lipschitz extended class-$\mathcal{K}_\infty$ function $\alpha : \mathbb{R} \to \mathbb{R}$ ($\alpha(0) = 0$, strictly increasing) such that for all $x \in D$ (or on a neighborhood of $\mathcal{C}$):

$$
\sup_{u \in \mathcal{U}} \bigl[L_f h(x) + L_g h(x)\,u\bigr] = L_f h(x) + \sigma_{\mathcal{U}}\bigl(L_g h(x)^\top\bigr) \ge -\alpha\bigl(h(x)\bigr),
$$

where $L_f h(x) = \nabla h(x)^\top f(x)$ and $L_g h(x) = \nabla h(x)^\top g(x) \in \mathbb{R}^{1 \times m}$. At points on the boundary $\partial\mathcal{C}$ where $L_g h(x) = 0$, the condition reduces to the zero-control Nagumo inwardness requirement $L_f h(x) \ge 0$.

## Depends on

- [Control barrier functions keep the safe set forward invariant](../../../../Analysis/control-theory/nonlinear-controllability-and-stabilisation/control-barrier-functions-keep-the-safe-set-forward-invariant.md)
- [Zeroing CBF robustness and input-to-state safety](../../robot-dynamics-and-control/zeroing-cbf-robustness-and-input-to-state-safety.md)

## Proof depends on

- [Control barrier functions keep the safe set forward invariant](../../../../Analysis/control-theory/nonlinear-controllability-and-stabilisation/control-barrier-functions-keep-the-safe-set-forward-invariant.md)

## Sources

- A. D. Ames, S. Coogan, M. Egerstedt, G. Notomista, K. Sreenath, and P. Tabuada, *Control barrier functions: theory and applications*, Proceedings of the 18th European Control Conference (ECC), 2019, 3420–3431, [doi:10.23919/ECC.2019.8796030](https://doi.org/10.23919/ECC.2019.8796030), Section II (Control barrier functions with input bounds).
- D. R. Agrawal and D. Panagou, *Safe control synthesis via input constrained control barrier functions*, Proceedings of the 60th IEEE Conference on Decision and Control (CDC), 2021, 6113–6118, [doi:10.1109/CDC45484.2021.9682940](https://doi.org/10.1109/CDC45484.2021.9682940), Definition 2 and Section III.
