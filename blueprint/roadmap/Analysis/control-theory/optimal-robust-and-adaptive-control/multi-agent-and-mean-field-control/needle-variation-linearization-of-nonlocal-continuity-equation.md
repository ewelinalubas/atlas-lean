# Needle-variation linearization of controlled nonlocal continuity equations

Perturbing an admissible control $u^*$ on a vanishingly short interval $[\tau - \varepsilon, \tau]$ around a Lebesgue point $\tau \in (0, T)$ induces a first-order linearized flow along the reference trajectory $\mu_t^*$ whose terminal Wasserstein variation pairs linearly with the backward symplectic adjoint measure.

Let $u^* : [0, T] \to U$ be an admissible control with compactly supported trajectory $\mu^* \in \mathrm{AC}([0, T]; \mathcal{P}_2(\mathbb{R}^d))$ solving $\partial_t \mu_t^* + \operatorname{div}_x(v(t, \mu_t^*, u^*(t))\, \mu_t^*) = 0$, where $v$ is uniformly $C^{1,1}$ in $(x, \mu)$ on bounded balls. Fix a Lebesgue point $\tau \in (0, T)$ of $t \mapsto v(t, \mu_t^*, u^*(t))$ and any control value $\omega \in U$. For $\varepsilon \in (0, \tau)$, define the **needle variation**

$$
u_\varepsilon(t) = \begin{cases} \omega, & t \in [\tau - \varepsilon, \tau], \\ u^*(t), & t \in [0, T] \setminus [\tau - \varepsilon, \tau], \end{cases}
$$

and let $\mu_t^\varepsilon = (\Phi_t^\varepsilon)_\# \mu_0$ denote the perturbed trajectory. Then as $\varepsilon \to 0^+$:

1. (**First-order flow linearization.**) The rescaled flow displacement $w_t^\varepsilon(x) = \varepsilon^{-1}(\Phi_t^\varepsilon(x) - \Phi_t^*(x))$ converges uniformly on $\operatorname{supp}(\mu_0)$ for every $t \in [\tau, T]$ to the unique solution $w_t$ of the linearized nonlocal variational equation

$$
\partial_t w_t(x) = D_x v\bigl(t, \mu_t^*, u^*(t)\bigr)(\Phi_t^*(x))\, w_t(x) + \int_{\mathbb{R}^d} D_\mu v\bigl(t, \mu_t^*, u^*(t)\bigr)(\Phi_t^*(x))(\Phi_t^*(y))\, w_t(y)\, d\mu_0(y)
$$

initialized at time $t = \tau$ by $w_\tau(x) = v(\tau, \mu_\tau^*, \omega)(\Phi_\tau^*(x)) - v(\tau, \mu_\tau^*, u^*(\tau))(\Phi_\tau^*(x))$.
2. (**Symplectic duality invariance.**) Along any solution $\nu_t$ of the backward symplectic Hamiltonian continuity equation covering $\mu_t^*$, the pairing $\iint \langle r, w_t((\Phi_t^*)^{-1}(x)) \rangle\, d\nu_t(x, r)$ is constant for $t \in [\tau, T]$, equating the terminal first-order cost variation to the instantaneous Hamiltonian increment $\mathbb{H}(\tau, \nu_\tau, \omega) - \mathbb{H}(\tau, \nu_\tau, u^*(\tau))$.

## Depends on

- [Wasserstein subdifferential and symplectic Hamiltonian lift on T*P₂(ℝᵈ)](wasserstein-subdifferential-and-symplectic-hamiltonian-flow.md)
- [Dobrushin 1-Wasserstein stability theorem for Vlasov-type kinetic equations](dobrushin-wasserstein-stability-for-vlasov-equations.md)

## Proof depends on

- [Wasserstein subdifferential and symplectic Hamiltonian lift on T*P₂(ℝᵈ)](wasserstein-subdifferential-and-symplectic-hamiltonian-flow.md)
- [Dobrushin 1-Wasserstein stability theorem for Vlasov-type kinetic equations](dobrushin-wasserstein-stability-for-vlasov-equations.md)

## Sources

- [B. Bonnet and F. Rossi, The Pontryagin maximum principle in the Wasserstein space, *Calc. Var. Partial Differential Equations* 58 (2019), Article 15](https://doi.org/10.1007/s00526-018-1447-2), Section 4, Propositions 4 and 5.
- [B. Bonnet and H. Frankowska, Necessary optimality conditions for optimal control problems in Wasserstein spaces, *Appl. Math. Optim.* 84 (2021), 1281–1330](https://doi.org/10.1007/s00245-021-09772-w), Section 4, Theorem 2.
