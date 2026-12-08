# Client drift and stationary bias lower bound for FedAvg under heterogeneity

Under non-i.i.d. site objectives with heterogeneity $G > 0$, even deterministic full-participation FedAvg ($\sigma = 0$, $S = M$) with $K \ge 2$ local steps and constant local step size $\eta_l$ suffers client drift and converges to a biased fixed point separated from the global optimum $w^*$.

Consider $M = 2$ sites with equal weights $p_1 = p_2 = 1/2$, deterministic exact local gradients ($\sigma = 0$), and full participation ($S = M = 2$). For any smoothness $L > 0$, strong convexity $\mu \in (0, L)$ strictly smaller than $L$, heterogeneity level $G > 0$, and $B \ge 1$, there exist $L$-smooth, $\mu$-strongly convex quadratic local objectives $F_1, F_2 : \mathbb{R} \to \mathbb{R}$ satisfying $(G, B)$-bounded gradient dissimilarity $\frac{1}{2}(|\nabla F_1(w)|^2 + |\nabla F_2(w)|^2) \le G^2 + B^2 |\nabla F(w)|^2$ (for $F = \frac{1}{2}(F_1 + F_2)$ with unique minimizer $w^*$ and initial distance $D = |w^{(0)} - w^*|$) such that:

1. **Fixed-step-size stationary bias.** Running FedAvg with $K \ge 2$ local steps, fixed local step size $\eta_l \in (0, 1/L]$, and $\eta_g = 1$ on $F_1(w) = \frac{L}{2}(w - c)^2$ and $F_2(w) = \frac{\mu}{2}(w + c)^2$ ($0 < \mu < L$, $c > 0$) converges to a unique fixed point $\tilde{w}_{\eta_l, K} \ne w^*$ given by

$$
\tilde{w}_{\eta_l, K} = \frac{\bigl(1 - (1 - \eta_l L)^K\bigr) c - \bigl(1 - (1 - \eta_l \mu)^K\bigr) c}{\bigl(1 - (1 - \eta_l L)^K\bigr) + \bigl(1 - (1 - \eta_l \mu)^K\bigr)} \ne \frac{L - \mu}{L + \mu}\, c = w^*,
$$

with strictly positive suboptimality $F(\tilde{w}_{\eta_l, K}) - F(w^*) > 0$ approaching $F(0) - F(w^*)$ as $K \to \infty$.

2. **Worst-case strongly convex lower bound for tuned step sizes (Theorem II).** Over general $L$-smooth, $\mu$-strongly convex heterogeneous site objectives with $G > 0$, even with optimally tuned step sizes across $R$ communication rounds and $K \ge 2$ local steps at $\sigma = 0$ and $S = M$, there exist objectives satisfying $(G, 1)$-bounded gradient dissimilarity on which FedAvg obeys

$$
F(w^{(R)}) - F(w^*) = \Omega\!\left(\frac{G^2}{\mu R^2}\right),
$$

strictly slower than the linear $\exp(-\mu R / L)$ rate of centralized full-gradient descent ($K = 1$).

## Depends on

- [Heterogeneous non-i.i.d. multi-site federated estimation model](federated-non-iid-multi-site-model.md)
- [Federated Averaging (FedAvg / Local SGD) protocol](fedavg-local-sgd-algorithm.md)

## Proof depends on

- [Federated Averaging (FedAvg / Local SGD) protocol](fedavg-local-sgd-algorithm.md)

## Sources

- S. P. Karimireddy, S. Kale, M. Mohri, S. Reddi, S. Stich, and A. T. Suresh, *SCAFFOLD: Stochastic controlled averaging for federated learning*, Proceedings of the 37th International Conference on Machine Learning (ICML 2020), PMLR 119 (2020), 5132–5143, [PMLR](https://proceedings.mlr.press/v119/karimireddy20a.html), Section 3.1, Theorem II.
