# Localized approximate controllability and atomic obstruction for the continuity equation

A continuity equation on $\mathbb{R}^d$ actuated only on a fixed open control region $\omega$ cannot split a Dirac atom into distinct masses under smooth flows, yet is approximately controllable in $W_p$ between any two compactly supported absolutely continuous probability measures when the uncontrolled drift carries trajectories through $\omega$.

Let $d \ge 1$, $p \in [1, \infty)$, $T > 0$, let $\omega \subseteq \mathbb{R}^d$ be a nonempty open control region, and consider the continuity equation with localized control vector field $u(t, \cdot)$ supported in $\omega$:

$$
\partial_t \mu_t + \operatorname{div}_x\Bigl(\bigl(V(x) + \mathbf{1}_\omega(x)\, u(t, x)\bigr)\, \mu_t\Bigr) = 0 \qquad \text{in } \mathbb{R}^d \times (0, T),
$$

with $V \in C_c^\infty(\mathbb{R}^d; \mathbb{R}^d)$ (or globally Lipschitz) and $u \in L^1((0, T); C_c^\infty(\omega; \mathbb{R}^d))$.

1. (**Topological obstruction for atoms.**) Because every admissible smooth velocity field generates a diffeomorphism $\Phi_t : \mathbb{R}^d \to \mathbb{R}^d$, the pushforward $(\Phi_t)_\#$ preserves the number and weights of Dirac atoms (and the topology of the support); in particular, no smooth velocity field can steer a single Dirac mass $\delta_{x_0}$ to a non-atomic measure or to a sum of two distinct atoms $\frac{1}{2}(\delta_{y_1} + \delta_{y_2})$ ($y_1 \ne y_2$).
2. (**Approximate controllability in $W_p$ (Duprez–Morancey–Rossi 2019).**) Suppose the uncontrolled flow of $V$ satisfies the geometric crossing condition that every trajectory from the initial support enters $\omega$ before $T$ and every point of the target support can be reached from $\omega$ before $T$. Then for every pair of compactly supported absolutely continuous probability measures $\mu_0, \mu_1 \in \mathcal{P}_p(\mathbb{R}^d)$ and every $\varepsilon > 0$, there exists a smooth localized control $u$ supported in $\omega$ whose solution satisfies $W_p(\mu_T, \mu_1) < \varepsilon$.

## Depends on

- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)
- [Global existence and uniqueness for globally Lipschitz ODEs](../../../ordinary-differential-equations/maximal-solutions-and-global-existence/ode-global-exists-of-global-lipschitz.md)

## Proof depends on

- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)
- [Global existence and uniqueness for globally Lipschitz ODEs](../../../ordinary-differential-equations/maximal-solutions-and-global-existence/ode-global-exists-of-global-lipschitz.md)

## Sources

- [M. Duprez, M. Morancey, and F. Rossi, Approximate and exact controllability of the continuity equation with a localized vector field, *SIAM J. Control Optim.* 57 (2019), 1284–1311](https://doi.org/10.1137/17M1152917), Section 2, Theorems 1 and 2.
