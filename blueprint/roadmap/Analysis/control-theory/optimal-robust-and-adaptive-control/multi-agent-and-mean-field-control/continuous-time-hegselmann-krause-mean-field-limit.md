# Eulerian mean-field limits of Krause and continuous-time opinion dynamics

The symmetric continuous-time opinion model lifts to an Eulerian nonlocal continuity equation on probability measures that conserves the mean opinion, converges in $W_1$ from empirical measures for Lipschitz influence kernels, and converges to separated consensus clusters, mirroring the discrete-time Eulerian Krause limit.

Let $d \ge 1$ and let $\phi : [0, \infty) \to [0, \infty)$ be a bounded nonnegative influence function. The **symmetric continuous-time bounded-confidence ODE** for $N \ge 2$ agents with opinions $x_i(t) \in \mathbb{R}^d$ (Blondel–Hendrickx–Tsitsiklis 2010) is

$$
\dot{x}_i(t) = \frac{1}{N} \sum_{j=1}^N \phi\bigl(\|x_j(t) - x_i(t)\|_2\bigr)\, \bigl(x_j(t) - x_i(t)\bigr) \qquad (1 \le i \le N),
$$

whose empirical measure $\mu_t^N = \frac{1}{N} \sum_{i=1}^N \delta_{x_i(t)}$ solves the **Eulerian mean-field opinion continuity equation**

$$
\partial_t \mu_t + \operatorname{div}_x\bigl(V[\mu_t]\, \mu_t\bigr) = 0, \qquad V[\mu]\,(x) = \int_{\mathbb{R}^d} \phi\bigl(\|y - x\|_2\bigr)\, (y - x)\, d\mu(y).
$$

**Theorem (Blondel–Hendrickx–Tsitsiklis 2010; Canuto–Fagnani–Tilli 2012).** For compactly supported initial probability measures $\mu_0 \in \mathcal{P}_c(\mathbb{R}^d)$:

1. (**Continuous-time mean-field limit for Lipschitz kernels and finite-agent convergence.**) When $\phi$ is globally Lipschitz with compact support, the Eulerian continuity equation admits a unique global solution $\mu_t \in C^0([0, \infty); \mathcal{P}_1(\mathbb{R}^d))$ that preserves the convex hull $\operatorname{supp}(\mu_t) \subseteq \operatorname{co}(\operatorname{supp}(\mu_0))$, conserves the mean opinion $\int x\, d\mu_t(x)$, and satisfies $\sup_{t \in [0, T]} W_1(\mu_t^N, \mu_t) \to 0$ whenever $W_1(\mu_0^N, \mu_0) \to 0$ by Dobrushin stability. For the 1D finite-agent continuous-time symmetric bounded-confidence ODE with open interaction set $\{j : |x_j - x_i| < R\}$ ($\phi(r) = \mathbf{1}_{[0, R)}(r)$), almost every initial condition admits a unique proper solution (Blondel–Hendrickx–Tsitsiklis 2010, Theorem 1), along which the mean opinion is conserved and variance is nonincreasing (Proposition 1) and opinions converge as $t \to \infty$ to clusters mutually separated by distance at least $R$ (Theorem 2).
2. (**Discrete-time total-mass-normalized Eulerian consensus limit (Canuto–Fagnani–Tilli 2012).**) Consider the discrete-time Eulerian pushforward iteration $\mu_{t+1} = (\mathrm{Id} + \tau V_t)_\# \mu_t$ normalized by total probability mass, where $V_t(x) = \int_{\mathbb{R}^d} \xi(y - x)(y - x)\, d\mu_t(y)$, $\xi \ge 0$ is bounded, measurable, and symmetric ($\xi(-z) = \xi(z)$), and $\tau \|\xi\|_{L^\infty} < 1$. Along every orbit starting from $\mu_0 \in \mathcal{P}_2(\mathbb{R}^d)$, the barycenter is preserved, second moments are nonincreasing, and $\mu_t$ converges weak-$*$ as $t \to \infty$ to a limit probability measure $\mu_\infty$ (Canuto–Fagnani–Tilli 2012, Theorem 1), with convergence in $W_p$ for every $p < 2$ (Remark 2); moreover, if $\xi(z) \ge \delta > 0$ on $\{z : \|z\|_2 < R\}$, then $\mu_\infty$ is purely atomic with atoms mutually separated by distance at least $R$ (Proposition 3).

## Depends on

- [Hegselmann–Krause bounded-confidence opinion model](../../../../Dynamics/topological-symbolic-dynamics/opinion-and-coordination-dynamics/hegselmann-krause-bounded-confidence-model.md)
- [Dobrushin 1-Wasserstein stability theorem for Vlasov-type kinetic equations](dobrushin-wasserstein-stability-for-vlasov-equations.md)
- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Proof depends on

- [Hegselmann–Krause bounded-confidence opinion model](../../../../Dynamics/topological-symbolic-dynamics/opinion-and-coordination-dynamics/hegselmann-krause-bounded-confidence-model.md)
- [Dobrushin 1-Wasserstein stability theorem for Vlasov-type kinetic equations](dobrushin-wasserstein-stability-for-vlasov-equations.md)
- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Sources

- [V. D. Blondel, J. M. Hendrickx, and J. N. Tsitsiklis, Continuous-time average-preserving opinion dynamics with opinion-dependent communications, *SIAM J. Control Optim.* 48 (2010), 5214–5240](https://doi.org/10.1137/090766188), Section 2, Proposition 1 and Theorems 1 and 2.
- [C. Canuto, F. Fagnani, and P. Tilli, An Eulerian approach to the analysis of Krause's consensus models, *SIAM J. Control Optim.* 50 (2012), 243–265](https://doi.org/10.1137/100793177), Section 2, Theorem 1, Remark 2, and Proposition 3.
