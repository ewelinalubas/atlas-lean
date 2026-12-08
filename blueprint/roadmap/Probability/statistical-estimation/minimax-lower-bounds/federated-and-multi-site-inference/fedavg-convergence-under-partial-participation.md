# Convergence rate of FedAvg under partial participation and heterogeneity

For $L$-smooth, $\mu$-strongly convex heterogeneous site objectives under partial client participation ($S$ of $M$ sites), stochastic gradient variance $\sigma^2$, and $(G, B)$-gradient dissimilarity, FedAvg converges with additive variance, cohort-sampling, and client-drift error terms.

Let $F(w) = \frac{1}{M} \sum_{m=1}^M F_m(w)$ where every site objective $F_m : \mathbb{R}^d \to \mathbb{R}$ is $L$-smooth and $\mu$-strongly convex ($0 < \mu \le L$), stochastic gradients have variance at most $\sigma^2 \ge 0$, and the family satisfies $(G, B)$-bounded gradient dissimilarity ($\frac{1}{M} \sum_{m=1}^M \|\nabla F_m(w)\|_2^2 \le G^2 + B^2 \|\nabla F(w)\|_2^2$ with $B \ge 1$). Let $w^* = \arg\min_{w \in \mathbb{R}^d} F(w)$ with initial squared distance $D^2 = \|w^{(0)} - w^*\|_2^2$.

Suppose Generalized FedAvg runs for $R \ge 1$ rounds with $K \ge 1$ local steps, uniform without-replacement participation of $S \in \{1, \dots, M\}$ sites per round, server step size $\eta_g \ge 1$, and appropriately tuned local step size $\eta_l \le \frac{1}{8 (1 + B^2) L K \eta_g}$. Then there exists an averaged iterate $\bar{w}^{(R)}$ satisfying

$$
\mathbb{E}\bigl[F(\bar{w}^{(R)}) - F(w^*)\bigr] = \tilde{O}\!\left(\frac{\sigma^2}{\mu S K R} + \frac{(1 - S/M)\, G^2}{\mu S R} + \frac{L G^2}{\mu^2 R^2} + L B^2 D^2 \exp\!\left(-\frac{\mu R}{16 L B^2}\right)\right),
$$

where the four terms separate (i) local stochastic variance $O(\sigma^2 / (\mu S K R))$, (ii) partial-participation client-sampling variance vanishing when $S = M$, (iii) $K$-step client drift $O(L G^2 / (\mu^2 R^2))$ persisting even at $S = M$ and $\sigma = 0$, and (iv) exponentially decaying initialization error. Analogous $O(\sigma D/\sqrt{SKR} + G D\sqrt{1-S/M}/\sqrt{SR} + (L D^4 G^2)^{1/3}/R^{2/3} + L B^2 D^2 / R)$ rates hold for general convex ($\mu = 0$) objectives.

## Depends on

- [Heterogeneous non-i.i.d. multi-site federated estimation model](federated-non-iid-multi-site-model.md)
- [Federated Averaging (FedAvg / Local SGD) protocol](fedavg-local-sgd-algorithm.md)
- [Client drift and stationary bias lower bound for FedAvg under heterogeneity](fedavg-client-drift-lower-bound.md)

## Proof depends on

- [Federated Averaging (FedAvg / Local SGD) protocol](fedavg-local-sgd-algorithm.md)

## Expansion

Break down into three self-contained optimization lemmas following Karimireddy et al. (2020), Theorem I, and Li et al. (2020), Theorem 1:

1. **Bounded client drift lemma:** prove that over $K$ local SGD steps from $w^{(r)}$, the average squared client drift $\frac{1}{M K} \sum_{m, k} \mathbb{E}\|y_m^{(r, k)} - w^{(r)}\|_2^2$ is bounded by $O(\eta_l^2 K \sigma^2 + \eta_l^2 K^2 (G^2 + B^2 \|\nabla F(w^{(r)})\|_2^2))$.
2. **One-round progress recursion under partial participation:** bound $\mathbb{E}\|w^{(r+1)} - w^*\|_2^2$ in terms of $\|w^{(r)} - w^*\|_2^2$, the unbiased without-replacement cohort variance proportional to $(1 - S/M)/S$, and the drift term via co-coercivity of $L$-smooth $\mu$-strongly convex gradients.
3. **Step-size tuning and weighted averaging:** solve the linear recursion over $r = 0, \dots, R - 1$ with exponentially increasing weights (Stich's unified recursion lemma) to optimize the effective step size $\tilde{\eta} = K \eta_l \eta_g$ and obtain the four-term rate.

## Sources

- S. P. Karimireddy, S. Kale, M. Mohri, S. Reddi, S. Stich, and A. T. Suresh, *SCAFFOLD: Stochastic controlled averaging for federated learning*, Proceedings of the 37th International Conference on Machine Learning (ICML 2020), PMLR 119 (2020), 5132–5143, [PMLR](https://proceedings.mlr.press/v119/karimireddy20a.html), Section 3.1, Theorem I.
- X. Li, K. Huang, W. Yang, S. Wang, and Z. Zhang, *On the convergence of FedAvg on non-IID data*, International Conference on Learning Representations (ICLR 2020), [OpenReview](https://openreview.net/forum?id=HJxNAnVtDS), Section 3, Theorem 1.
