# State-constrained Wasserstein Pontryagin principle and infinite-dimensional HJB verification

Extending the Wasserstein Pontryagin maximum principle to problems with measure-valued state constraints, semiconcavity and sensitivity analysis, and infinite-dimensional Hamilton–Jacobi–Bellman (HJB) verification in $\mathcal{P}_2(\mathbb{R}^d)$ relies on nonsmooth Wasserstein calculus and Radon multiplier measures.

Consider a mean-field optimal control problem on $\mathcal{P}_2(\mathbb{R}^d)$ subject to an additional measure-valued state constraint $g(\mu_t) \le 0$ for all $t \in [0, T]$ (such as a density-congestion cap or obstacle-avoidance constraint). Settled results and open frontier problems include:

1. (**State-constrained Pontryagin maximum principle (Bonnet 2019).**) For control-affine nonlocal velocity fields under running or endpoint measure constraints, introducing an abnormal multiplier $\lambda_0 \in \{0, 1\}$ and a nonnegative Borel multiplier measure $\eta \in \mathcal{M}^+([0, T])$ supported on the active constraint times $\{t : g(\mu_t^*) = 0\}$ yields a generalized jump-adjoint Hamiltonian system on $\mathcal{P}_2(\mathbb{R}^{2d})$ (Bonnet 2019, Theorem 1).
2. (**Semiconcavity and sensitivity relations (Bonnet–Frankowska 2022).**) Along $W_2$-geodesics, the mean-field value function $V(t, \mu)$ is locally semiconcave and the Pontryagin costate curve embeds into the Wasserstein superdifferential of $V$ (Bonnet–Frankowska 2022, Theorems 1 and 2).

## Depends on

- [Pontryagin maximum principle for mean-field optimal control in Wasserstein space](pontryagin-maximum-principle-in-wasserstein-space.md)
- [Needle-variation linearization of controlled nonlocal continuity equations](needle-variation-linearization-of-nonlocal-continuity-equation.md)
- [Viscosity solution of a first-order equation](../../../partial-differential-equations/viscosity-solutions-of-hamilton-jacobi-equations/is-viscosity-solution.md)

## Proof depends on

- [Pontryagin maximum principle for mean-field optimal control in Wasserstein space](pontryagin-maximum-principle-in-wasserstein-space.md)
- [Needle-variation linearization of controlled nonlocal continuity equations](needle-variation-linearization-of-nonlocal-continuity-equation.md)
- [Viscosity solution of a first-order equation](../../../partial-differential-equations/viscosity-solutions-of-hamilton-jacobi-equations/is-viscosity-solution.md)

## Expansion

A full expansion should decompose this frontier node into: (1) the state-constrained Pontryagin maximum principle with Radon multiplier measures on active constraint times and controllability-based normality conditions (Bonnet 2019); (2) local semiconcavity of the mean-field value function $V(t, \mu)$ along $W_2$-geodesics and sensitivity relations embedding the PMP costate in $\partial^+ V(t, \mu_t^*)$ (Bonnet–Frankowska 2022); (3) viscosity HJB comparison principles and verification theorems on infinite-dimensional Wasserstein space $\mathcal{P}_2(\mathbb{R}^d)$; and (4) stochastic controlled McKean–Vlasov limit theory (Lacker 2017).

## Sources

- [B. Bonnet, A Pontryagin maximum principle in Wasserstein spaces for constrained optimal control problems, *ESAIM Control Optim. Calc. Var.* 25 (2019), Article 52](https://doi.org/10.1051/cocv/2019044), Section 3, Theorem 1.
- [B. Bonnet and H. Frankowska, Semiconcavity and sensitivity analysis in mean-field optimal control and applications, *J. Math. Pures Appl.* 157 (2022), 282–345](https://doi.org/10.1016/j.matpur.2021.11.001), Theorems 1 and 2.
- [D. Lacker, Limit theory for controlled McKean–Vlasov dynamics, *SIAM J. Control Optim.* 55 (2017), 1641–1672](https://doi.org/10.1137/16M1095895), Theorem 2.6.
