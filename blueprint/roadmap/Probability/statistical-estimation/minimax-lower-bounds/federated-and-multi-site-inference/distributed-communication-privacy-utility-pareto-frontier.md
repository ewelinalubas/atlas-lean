# Communication–privacy–utility Pareto frontier for distributed statistical estimation

Under simultaneous $b$-bit per-user communication and $\varepsilon$-local differential privacy constraints across $n$ sites, the minimax squared $\ell_2$ risk for $d$-dimensional mean estimation scales as $\Theta(\min(1, d / (n \min(b, d, \varepsilon^2, \varepsilon))))$, showing that $O(\max(1, \varepsilon))$ bits suffice to attain the optimal local privacy rate.

Let $n \ge 1$, $d \ge 1$, $b \ge 1$, and $\varepsilon > 0$. Consider $n$ distributed clients, each holding one observation $X_i \in \mathbb{R}^d$ drawn i.i.d. from a distribution $P \in \mathcal{P}_2(1)$ supported on the unit Euclidean ball $\{x \in \mathbb{R}^d : \|x\|_2 \le 1\}$ with unknown mean $\theta(P) = \mathbb{E}_P[X]$. Each client $i$ applies a randomized channel $Q_i : \mathbb{R}^d \to \{0, 1\}^b$ that simultaneously satisfies:

1. **Communication constraint:** the output $Z_i = Q_i(X_i)$ uses at most $b$ bits;
2. **Local privacy constraint:** $Q_i$ is $\varepsilon$-locally differentially private ($Q_i(z \mid x) \le e^\varepsilon Q_i(z \mid x')$ for all $z \in \{0, 1\}^b$ and $x, x'$ in the unit ball).

Then for all $n, d, b \ge 1$ and $\varepsilon > 0$, the joint communication–privacy minimax squared $\ell_2$ risk satisfies the Pareto frontier characterization

$$
\inf_{Q \in \mathcal{Q}_{\varepsilon, b}} \inf_{\hat{\theta}} \sup_{P \in \mathcal{P}_2(1)} \mathbb{E}\bigl[\|\hat{\theta}(Z_{1:n}) - \theta(P)\|_2^2\bigr] \asymp \min\!\left(1,\; \frac{d}{n \min\bigl(b,\, d,\, \varepsilon^2,\, \varepsilon\bigr)}\right)
$$

(with analogous Pareto scaling $\Theta(k / (n \min(2^b, e^\varepsilon, k) \cdot \min(1, \varepsilon^2)))$ for $k$-ary discrete distribution estimation in $\ell_2^2$, up to logarithmic factors in the non-shared-randomness setting, and exactly optimal using shared public randomness via random Kashin / Hadamard / spherical-cap encodings).

In particular, along the Pareto frontier:

- When $b \ge \lceil \varepsilon \rceil$ (including $b = 1$ bit for all $\varepsilon \le 1$), the communication constraint incurs **zero asymptotic penalty** beyond $\varepsilon$-LDP;
- When $b \ll \min(d, \varepsilon)$, communication rather than privacy governs the statistical error at rate $\Theta(d / (n b))$.

## Depends on

- [Minimax rates for multidimensional mean estimation under local differential privacy](../differentially-private-minimax-theory/ldp-minimax-mean-estimation-rates.md)
- [Information-theoretic minimax lower bounds for communication-constrained distributed estimation](communication-constrained-distributed-minimax-lower-bound.md)

## Proof depends on

- [Minimax rates for multidimensional mean estimation under local differential privacy](../differentially-private-minimax-theory/ldp-minimax-mean-estimation-rates.md)
- [Information-theoretic minimax lower bounds for communication-constrained distributed estimation](communication-constrained-distributed-minimax-lower-bound.md)

## Expansion

Break down into three self-contained components following Chen, Kairouz, and Özgür (2020/2023):

1. **Joint lower bound:** combine the locally private $\chi^2$/Assouad contraction bound ($\Omega(d / (n \min(\varepsilon^2, \varepsilon)))$) with the $b$-bit Fisher-information / blackboard communication lower bound ($\Omega(d / (n \min(b, d)))$) to establish the maximum of the two lower bounds as the Pareto lower envelope.
2. **Shared-randomness optimal spherical/Hadamard encoding:** construct an $\varepsilon$-LDP, $O(\lceil \varepsilon \rceil)$-bit unbiased mean estimator on the unit $\ell_2$-ball (using $1$-bit randomized response along a shared random unit direction for $\varepsilon \le 1$ and recursive-Kashin / PrivUnit quantization for $\varepsilon > 1$) whose per-client variance is $O(d / \min(b, d, \varepsilon^2, \varepsilon))$.
3. **Extension to discrete distribution estimation and multi-round federated aggregation:** extend the Pareto trade-off from $\ell_2$-ball mean estimation to $k$-ary frequency estimation via subset selection / projective Hadamard response and relate $b$-bit gradient compression to multi-round federated stochastic optimization.

## Sources

- W.-N. Chen, P. Kairouz, and A. Özgür, *Breaking the communication-privacy-accuracy trilemma*, Advances in Neural Information Processing Systems 33 (NeurIPS 2020), [NeurIPS](https://proceedings.neurips.cc/paper/2020/hash/222afbe0d68c61de60374b96f1d86715-Abstract.html), Section 2 and Theorems 1–3.
- W.-N. Chen, P. Kairouz, and A. Özgür, *Breaking the communication-privacy-accuracy trilemma*, IEEE Transactions on Information Theory 69 (2023), 1261–1281, [DOI:10.1109/TIT.2022.3218772](https://doi.org/10.1109/TIT.2022.3218772), Sections II–IV.
