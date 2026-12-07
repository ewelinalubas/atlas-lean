# Variational Lax–Hopf formula for Hamilton–Jacobi equations on junctions

The unique $A$-flux-limited viscosity solution of a convex Hamilton–Jacobi equation on a star-shaped junction admits an explicit optimal-control Lax–Hopf formula in which trajectories pay running Lagrangian cost $L_i$ on branch $J_i$ and $-A$ while waiting at the junction vertex.

Under the hypotheses of the Imbert–Monneau junction problem with strictly convex, superlinear $C^1$ branch Hamiltonians $H_i$ ($i = 1, \dots, N$) and flux limiter $A \ge A_0 = \max_i \min H_i$, let $L_i(q) = \sup_{p \in \mathbb{R}} (p\, q - H_i(p))$ denote the Legendre–Fenchel Lagrangian of branch $J_i$, and let the junction-augmented running cost be

$$
L_A(x, q) = \begin{cases} L_i(q), & x \in J_i \setminus \{0\}, \\ -A, & x = 0 \text{ and } q = 0, \\ +\infty, & x = 0 \text{ and } q \ne 0. \end{cases}
$$

**Theorem (Imbert–Monneau 2017).** For any uniformly continuous initial datum $u_0 : J \to \mathbb{R}$, the unique $A$-flux-limited viscosity solution on $J \times [0, \infty)$ is given by the variational **Lax–Hopf formula on a junction**

$$
u(x, t) = \inf \left\{ u_0\bigl(X(0)\bigr) + \int_0^t L_A\bigl(X(s),\, \dot{X}(s)\bigr)\,ds : X \in W^{1,\infty}([0, t]; J),\; X(t) = x \right\},
$$

where the infimum reduces explicitly to the minimum of: (a) direct branch trajectories staying within the same branch $J_i$ (yielding the standard Hopf–Lax value), and (b) junction-crossing trajectories entering the vertex at time $s_1 \in [0, t]$, waiting at $x = 0$ on $[s_1, s_2]$ with cost $-A(s_2 - s_1)$, and departing to $x \in J_i$ on $[s_2, t]$. In the Moskowitz 1-to-1 bottleneck interpretation (with incoming branch re-oriented outward from $0$ by $x \mapsto -x$, so $H_{\mathrm{in}}(p) = -f_{\mathrm{in}}(p)$ and $H_{\mathrm{out}}(p) = -f_{\mathrm{out}}(-p)$), waiting at $x = 0$ at cost $-A$ represents vehicle queueing at a junction whose maximal throughput is $-A$.

## Depends on

- [Imbert–Monneau flux-limited viscosity solutions and comparison principle on junctions](imbert-monneau-flux-limited-hj-on-junctions.md)
- [Lax–Hopf variational formula and inf-morphism property for Moskowitz traffic counts](lax-hopf-variational-formula-for-lwr-traffic.md)

## Proof depends on

- [Imbert–Monneau flux-limited viscosity solutions and comparison principle on junctions](imbert-monneau-flux-limited-hj-on-junctions.md)
- [Lax–Hopf variational formula and inf-morphism property for Moskowitz traffic counts](lax-hopf-variational-formula-for-lwr-traffic.md)

## Sources

- [C. Imbert and R. Monneau, Flux-limited solutions for quasi-convex Hamilton–Jacobi equations on networks, *Ann. Sci. Éc. Norm. Supér.* (4) 50 (2017), 357–448](https://doi.org/10.24033/asens.2323), Section 1.2, Theorem 1.3 and Section 3.
