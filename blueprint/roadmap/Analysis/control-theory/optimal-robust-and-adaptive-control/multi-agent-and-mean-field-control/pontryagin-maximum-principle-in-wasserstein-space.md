# Pontryagin maximum principle for mean-field optimal control in Wasserstein space

Every optimal trajectory–control pair $(\mu^*, u^*)$ of a Mayer mean-field optimal control problem in $\mathcal{P}_2(\mathbb{R}^d)$ lifts to a state–costate curve $\nu_t \in \mathcal{P}_2(\mathbb{R}^{2d})$ solving the symplectic Hamiltonian continuity equation and maximizing the lifted Hamiltonian pointwise almost everywhere.

Let $d \ge 1$, $T > 0$, let $U$ be a compact metric control set, and consider the Mayer mean-field optimal control problem of minimizing $\Psi(\mu_T)$ subject to $\partial_t \mu_t + \operatorname{div}_x(v(t, \mu_t, u(t))\, \mu_t) = 0$ on $\mathbb{R}^d \times [0, T]$ with compactly supported initial measure $\mu_0 \in \mathcal{P}_c(\mathbb{R}^d)$ (Bolza problems with running cost $L(t, \mu_t, u(t))$ reduce to Mayer form by adjoining an auxiliary scalar state). Assume:

1. $v(t, \mu, u)$ is measurable in $t$, continuous in $(\mu, u)$, and uniformly $C^{1,1}$ in $(x, \mu)$ on bounded balls of $\mathbb{R}^d \times \mathcal{P}_2(\mathbb{R}^d)$ with at-most-linear growth;
2. $\Psi : \mathcal{P}_2(\mathbb{R}^d) \to \mathbb{R}$ is locally Lipschitz and Wasserstein differentiable at $\mu_T^*$ with bounded continuous gradient $\nabla_\mu \Psi(\mu_T^*) \in \mathrm{Tan}_{\mu_T^*} \mathcal{P}_2(\mathbb{R}^d)$.

**Theorem (Bonnet–Rossi 2019; Bonnet–Frankowska 2021).** If $(\mu^*, u^*)$ is a local minimizer of $\Psi(\mu_T)$, then there exists a state–costate curve $\nu \in \mathrm{AC}([0, T]; \mathcal{P}_2(\mathbb{R}^{2d}))$ satisfying:

1. (**State projection.**) $(\pi_1)_\# \nu_t = \mu_t^*$ for every $t \in [0, T]$;
2. (**Hamiltonian dynamics and terminal transversality.**) $\nu_t$ solves the symplectic Hamiltonian continuity equation $\partial_t \nu_t + \operatorname{div}_{(x, r)}(J_{2d} \nabla_\nu \mathbb{H}(t, \nu_t, u^*(t))\, \nu_t) = 0$ with terminal condition $\nu_T = \bigl(\mathrm{Id},\, -\nabla_\mu \Psi(\mu_T^*)\bigr)_\# \mu_T^*$;
3. (**Pontryagin maximization condition.**) For almost every $t \in [0, T]$,

$$
\mathbb{H}\bigl(t, \nu_t, u^*(t)\bigr) = \max_{u \in U} \mathbb{H}(t, \nu_t, u) = \max_{u \in U} \iint_{\mathbb{R}^{2d}} \bigl\langle r,\, v(t, \mu_t^*, u)(x) \bigr\rangle\, d\nu_t(x, r).
$$

## Depends on

- [Wasserstein subdifferential and symplectic Hamiltonian lift on T*P₂(ℝᵈ)](wasserstein-subdifferential-and-symplectic-hamiltonian-flow.md)
- [Needle-variation linearization of controlled nonlocal continuity equations](needle-variation-linearization-of-nonlocal-continuity-equation.md)

## Proof depends on

- [Wasserstein subdifferential and symplectic Hamiltonian lift on T*P₂(ℝᵈ)](wasserstein-subdifferential-and-symplectic-hamiltonian-flow.md)
- [Needle-variation linearization of controlled nonlocal continuity equations](needle-variation-linearization-of-nonlocal-continuity-equation.md)

## Sources

- [B. Bonnet and F. Rossi, The Pontryagin maximum principle in the Wasserstein space, *Calc. Var. Partial Differential Equations* 58 (2019), Article 15](https://doi.org/10.1007/s00526-018-1447-2), Section 3, Theorem 1.
- [B. Bonnet and H. Frankowska, Necessary optimality conditions for optimal control problems in Wasserstein spaces, *Appl. Math. Optim.* 84 (2021), 1281–1330](https://doi.org/10.1007/s00245-021-09772-w), Section 3, Theorem 3.
