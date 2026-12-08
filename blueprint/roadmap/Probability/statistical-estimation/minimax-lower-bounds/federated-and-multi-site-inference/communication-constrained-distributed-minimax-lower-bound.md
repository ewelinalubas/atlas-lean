# Information-theoretic minimax lower bounds for communication-constrained distributed estimation

When $M$ distributed sites each hold $n$ i.i.d. Gaussian observations in $\mathbb{R}^d$ and transmit at most $b$ bits per site, the minimax squared $\ell_2$ risk is $\Omega(\min(d, (\sigma^2 d / (M n)) \max(1, d / b)))$ in one-round protocols and $\Omega(\min(d, (\sigma^2 d / (M n)) \max(1, d / (b \log M))))$ under interactive blackboard protocols.

Let $M \ge 1$, $n \ge 1$, $d \ge 1$, and $b \ge 1$. Suppose $M$ sites each observe $n$ i.i.d. samples $X^{(m)}_1, \dots, X^{(m)}_n \sim \mathcal{N}(\theta, \sigma^2 I_d)$ ($\sigma > 0$) with unknown parameter $\theta \in [-1, 1]^d$ (total sample size $N = M n$). In a **$b$-bit communication-constrained protocol** $\Pi$, each site $m \in \{1, \dots, M\}$ transmits a transcript $Y_m$ of at most $b$ bits (either simultaneously in one round, or interactively onto a shared public blackboard where the total transcript has at most $M b$ bits), and a central estimator $\hat{\theta}(\Pi)$ outputs an estimate in $\mathbb{R}^d$.

1. **One-round (simultaneous-message) minimax lower bound (Han, Özgür, and Weissman 2021, Theorem 1; Zhang et al. 2013, Theorem 1).** There exists a universal constant $c > 0$ such that for every one-round protocol sending at most $b$ bits per site,

$$
\inf_{\Pi, \hat{\theta}} \sup_{\theta \in [-1, 1]^d} \mathbb{E}\bigl[\|\hat{\theta}(\Pi) - \theta\|_2^2\bigr] \ge c\, \min\!\left(d,\; \frac{\sigma^2 d}{M n} \max\!\left(1,\, \frac{d}{b}\right)\right).
$$

2. **Interactive blackboard lower bound (Braverman et al. 2016, Theorem 1.1).** For any interactive blackboard protocol with total communication budget $B_{\mathrm{tot}} = M b$ bits across all $M$ sites,

$$
\inf_{\Pi, \hat{\theta}} \sup_{\theta \in [-1, 1]^d} \mathbb{E}\bigl[\|\hat{\theta}(\Pi) - \theta\|_2^2\bigr] \ge c'\, \min\!\left(d,\; \frac{\sigma^2 d}{M n} \max\!\left(1,\, \frac{d}{b \log M}\right)\right)
$$

(sharpened without the $\log M$ gap for $b \le d$ in the single-observation-per-site setting $n = 1$ via geometric Fisher-information bounds). Consequently, achieving the pooled statistical minimax rate $\Theta(\sigma^2 d / (M n))$ requires $\Omega(d)$ bits of communication per site (up to logarithmic factors).

## Depends on

- [Fano minimax lower bound for estimation over a separated packing](../fano-and-two-point-minimax-rates/fano-minimax-risk-lower-bound.md)
- [Tensorization of KL divergence and product Pinsker bounds](../../../../InformationTheory/information-inequalities/kl-tensorization-and-product-conditioning/kl-tensorization-for-products.md)
- [Heterogeneous non-i.i.d. multi-site federated estimation model](federated-non-iid-multi-site-model.md)

## Proof depends on

- [Fano minimax lower bound for estimation over a separated packing](../fano-and-two-point-minimax-rates/fano-minimax-risk-lower-bound.md)
- [Tensorization of KL divergence and product Pinsker bounds](../../../../InformationTheory/information-inequalities/kl-tensorization-and-product-conditioning/kl-tensorization-for-products.md)

## Sources

- Y. Zhang, J. C. Duchi, M. I. Jordan, and M. J. Wainwright, *Information-theoretic lower bounds for distributed statistical estimation with communication constraints*, Advances in Neural Information Processing Systems 26 (NeurIPS 2013), [NeurIPS](https://proceedings.neurips.cc/paper/2013/hash/d6ef5f7fa914c19931a55bb262ec879c-Abstract.html), Theorem 1 and Corollary 1.
- M. Braverman, A. Garg, T. Ma, H. L. Nguyen, and D. P. Woodruff, *Communication lower bounds for statistical estimation problems via a distributed data processing inequality*, Proceedings of the 48th Annual ACM Symposium on Theory of Computing (STOC 2016), 1011–1020, [DOI:10.1145/2897518.2897582](https://doi.org/10.1145/2897518.2897582), Theorem 1.1.
- Y. Han, A. Özgür, and T. Weissman, *Geometric lower bounds for distributed parameter estimation under communication constraints*, IEEE Transactions on Information Theory 67 (2021), 8248–8263, [DOI:10.1109/TIT.2021.3108952](https://doi.org/10.1109/TIT.2021.3108952), Theorem 1.
