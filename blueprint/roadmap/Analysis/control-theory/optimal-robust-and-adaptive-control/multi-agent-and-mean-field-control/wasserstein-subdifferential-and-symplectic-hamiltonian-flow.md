# Wasserstein subdifferential and symplectic Hamiltonian lift on T*P₂(ℝᵈ)

To formulate first-order optimality conditions in Wasserstein space $\mathcal{P}_2(\mathbb{R}^d)$, costate variables are lifted to state–costate probability measures $\nu_t \in \mathcal{P}_2(\mathbb{R}^d \times \mathbb{R}^d)$ evolving along a symplectic Hamiltonian continuity equation driven by the Wasserstein gradient of the control Hamiltonian.

Let $d \ge 1$ and let $\Psi : \mathcal{P}_2(\mathbb{R}^d) \to \mathbb{R}$ be a functional. A vector field $\xi \in L^2(\mu; \mathbb{R}^d)$ lies in the **(local) Wasserstein subdifferential** $\partial^- \Psi(\mu)$ at $\mu \in \mathcal{P}_2(\mathbb{R}^d)$ if for every $\nu \in \mathcal{P}_2(\mathbb{R}^d)$ and every optimal 2-Wasserstein coupling $\gamma \in \Gamma_o(\mu, \nu)$,

$$
\Psi(\nu) - \Psi(\mu) \ge \iint_{\mathbb{R}^d \times \mathbb{R}^d} \langle \xi(x),\, y - x \rangle\, d\gamma(x, y) + o\bigl(W_2(\mu, \nu)\bigr).
$$

Following Ambrosio–Gigli–Savaré (2008, Chapter 10) and Bonnet–Rossi (2019, Section 2), $\Psi$ is defined to be **Wasserstein differentiable** at $\mu$ if $\partial^- \Psi(\mu) \cap \bigl(-\partial^-(-\Psi)(\mu)\bigr) \ne \emptyset$, in which case this intersection contains a unique element $\nabla_\mu \Psi(\mu)$ lying in the **Wasserstein tangent space** $\mathrm{Tan}_\mu \mathcal{P}_2(\mathbb{R}^d) = \overline{\{\nabla \varphi : \varphi \in C_c^\infty(\mathbb{R}^d)\}}^{L^2(\mu)}$.

For a controlled nonlocal velocity field $v(t, \mu, u)(x)$ smooth in $(x, \mu)$, we define the **lifted control Hamiltonian** on state–costate measures $\nu \in \mathcal{P}_2(\mathbb{R}^d \times \mathbb{R}^d)$ (with first marginal $\mu = (\pi_1)_\# \nu$) by

$$
\mathbb{H}(t, \nu, u) = \iint_{\mathbb{R}^d \times \mathbb{R}^d} \bigl\langle r,\, v(t, (\pi_1)_\# \nu, u)(x) \bigr\rangle\, d\nu(x, r).
$$

Using the canonical symplectic matrix $J_{2d} = \begin{pmatrix} 0 & I_d \\ -I_d & 0 \end{pmatrix}$, the **symplectic Hamiltonian continuity equation** on $\mathcal{P}_2(\mathbb{R}^{2d})$ is defined by

$$
\partial_t \nu_t + \operatorname{div}_{(x, r)}\Bigl(J_{2d}\, \nabla_\nu \mathbb{H}(t, \nu_t, u(t))(x, r)\, \nu_t\Bigr) = 0,
$$

whose first component reproduces $\dot{x} = v(t, \mu_t, u(t))(x)$ and whose second component gives the backward nonlocal adjoint equation $\dot{r} = -D_x v(t, \mu_t, u(t))(x)^\top r - \iint D_\mu v(t, \mu_t, u(t))(y)(x)^\top q\, d\nu_t(y, q)$.

## Depends on

- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)
- [Mean-field sparse optimal control problem in Wasserstein space](mean-field-sparse-optimal-control-problem.md)

## Proof depends on

- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)
- [Mean-field sparse optimal control problem in Wasserstein space](mean-field-sparse-optimal-control-problem.md)

## Sources

- [L. Ambrosio, N. Gigli, and G. Savaré, *Gradient Flows in Metric Spaces and in the Space of Probability Measures*, 2nd ed., Birkhäuser, 2008](https://doi.org/10.1007/978-3-7643-8722-8), Chapter 10, Section 10.3.
- [B. Bonnet and F. Rossi, The Pontryagin maximum principle in the Wasserstein space, *Calc. Var. Partial Differential Equations* 58 (2019), Article 15](https://doi.org/10.1007/s00526-018-1447-2), Sections 2–3.
- [B. Bonnet and H. Frankowska, Necessary optimality conditions for optimal control problems in Wasserstein spaces, *Appl. Math. Optim.* 84 (2021), 1281–1330](https://doi.org/10.1007/s00245-021-09772-w), Section 2.
