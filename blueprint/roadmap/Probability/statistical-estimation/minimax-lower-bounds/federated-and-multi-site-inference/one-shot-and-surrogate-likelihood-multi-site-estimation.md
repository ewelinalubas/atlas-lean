# Communication-efficient surrogate likelihood (CSL) for multi-site M-estimation

In multi-site M-estimation across $M$ sites holding $n$ observations each ($N = M n$), minimizing the gradient-shifted surrogate likelihood $\tilde{L}(\theta) = L_1(\theta) - \langle \nabla L_1(\bar{\theta}) - \nabla L_N(\bar{\theta}), \theta \rangle$ at a pilot estimator $\bar{\theta}$ requires only one round of $O(d)$ gradient communication per iteration and matches pooled $\sqrt{N}$-efficiency when $M = o(n)$.

Let $M \ge 1$ sites each hold $n \ge 1$ i.i.d. observations from a common (or mildly shift-tilted) parametric model with true parameter $\theta^* \in \Theta \subseteq \mathbb{R}^d$, local empirical loss $L_m(\theta) = \frac{1}{n} \sum_{i=1}^n \ell(\theta; X_{m,i})$, and pooled empirical loss $L_N(\theta) = \frac{1}{M} \sum_{m=1}^M L_m(\theta)$ ($N = M n$). Assume $L_m$ is twice continuously differentiable in a neighborhood of $\theta^*$, $\nabla^2 L_1(\theta^*) \xrightarrow{\mathbb{P}} H(\theta^*) \succ 0$ with $O_P(n^{-1/2})$ Hessian concentration $\|\nabla^2 L_1(\theta^*) - \nabla^2 L_N(\theta^*)\|_{\mathrm{op}} = O_P(n^{-1/2})$, and $\nabla^2 L_m$ is locally Lipschitz around $\theta^*$.

Given an initial consistent estimator $\bar{\theta}$ (for instance the local site-1 MLE $\bar{\theta} = \hat{\theta}_1$ with $\|\bar{\theta} - \theta^*\|_2 = O_P(n^{-1/2})$), each site $m$ computes and transmits only the $d$-dimensional gradient $\nabla L_m(\bar{\theta})$, and site 1 forms the **communication-efficient surrogate likelihood (CSL)**

$$
\tilde{L}(\theta) = L_1(\theta) - \bigl\langle \nabla L_1(\bar{\theta}) - \nabla L_N(\bar{\theta}),\, \theta \bigr\rangle
$$

and computes $\tilde{\theta} = \arg\min_{\theta \in \Theta} \tilde{L}(\theta)$ (without communicating raw data or $d \times d$ Hessians). Then:

1. **One-round error contraction:**

$$
\|\tilde{\theta} - \theta^*\|_2 = O_P\!\left(\frac{1}{\sqrt{N}} + \frac{\|\bar{\theta} - \theta^*\|_2}{\sqrt{n}} + \|\bar{\theta} - \theta^*\|_2^2\right).
$$

2. **Pooled asymptotic efficiency:** whenever $M = o(n)$ (so $n^{-1} = o(N^{-1/2})$) and $\|\bar{\theta} - \theta^*\|_2 = O_P(n^{-1/2})$, a single round achieves $\sqrt{N}(\tilde{\theta} - \theta^*) \xrightarrow{d} \mathcal{N}(0, H(\theta^*)^{-1} \Sigma(\theta^*) H(\theta^*)^{-1})$, matching the pooled MLE; iterating $T = \lceil \log M / \log n \rceil + 1$ rounds (so $n^T / M \ge n \to \infty$ and $n^{-(T+1)/2} = o(N^{-1/2})$) extends pooled efficiency to arbitrary $M \gg n$. Under site-specific nuisance parameters $\gamma_m$, density-ratio tilting extends this construction to the surrogate efficient score.

## Depends on

- [Heterogeneous non-i.i.d. multi-site federated estimation model](federated-non-iid-multi-site-model.md)
- [Density-ratio-tilted surrogate efficient score for multi-site data with site-specific nuisance parameters](../../../../Biology/epidemiology/sensitivity-specificity-and-predictive-values/causal-inference-and-biostatistics/distributed-multi-site-inference/density-ratio-tilted-surrogate-efficient-score.md)
- [Convergence and efficiency of the surrogate efficient score estimator](../../../../Biology/epidemiology/sensitivity-specificity-and-predictive-values/causal-inference-and-biostatistics/distributed-multi-site-inference/surrogate-efficient-score-convergence-and-efficiency.md)

## Proof depends on

- [Heterogeneous non-i.i.d. multi-site federated estimation model](federated-non-iid-multi-site-model.md)
- [Convergence and efficiency of the surrogate efficient score estimator](../../../../Biology/epidemiology/sensitivity-specificity-and-predictive-values/causal-inference-and-biostatistics/distributed-multi-site-inference/surrogate-efficient-score-convergence-and-efficiency.md)

## Sources

- M. I. Jordan, J. D. Lee, and Y. Yang, *Communication-efficient distributed statistical inference*, Journal of the American Statistical Association 114 (2019), 668–681, [DOI:10.1080/01621459.2018.1429274](https://doi.org/10.1080/01621459.2018.1429274), Section 2 and Section 3 (Theorem 3.1 and Theorem 3.4).
