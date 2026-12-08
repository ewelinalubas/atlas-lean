# Shuffle-model minimax rate interpolation for bounded scalar mean estimation

In the single-message shuffle model for bounded scalar mean estimation over $[0, 1]$, choosing local privacy parameter $e^{\varepsilon_0} \asymp \varepsilon^2 n / \log(1/\delta)$ satisfies the clone-amplification threshold for central $(\varepsilon, \delta)$-DP and closes the squared-error gap from the $\Omega(1/(n\varepsilon^2))$ local-DP floor down to $O(1/n + \log(1/\delta)/(n^2 \varepsilon^2))$.

Let $n \ge 1$, $\delta \in (0, 1/4)$, and $\varepsilon \in (0, 1]$ with $n \ge C_0 \varepsilon^{-2} \log(4/\delta)$ for a sufficiently large universal constant $C_0 > 0$. Consider $n$ users holding i.i.d. bounded real observations $X_1, \dots, X_n \sim P$ supported on $[0, 1]$ with population mean $\mu = \mathbb{E}_P[X]$.

Each user $i$ applies a randomized-rounding binary $\varepsilon_0$-LDP local randomizer (first rounding $X_i$ independently to $B_i \in \{0, 1\}$ with $\mathbb{P}(B_i = 1 \mid X_i) = X_i$, then releasing $Z_i \in \{0, 1\}$ flipping $B_i$ with probability $1 / (e^{\varepsilon_0} + 1)$), and a uniform random shuffler permutes $(Z_1, \dots, Z_n)$ before the analyzer computes the unbiased estimator

$$
\hat{\mu}_{\mathrm{shuf}} = \frac{e^{\varepsilon_0} + 1}{e^{\varepsilon_0} - 1} \left(\frac{1}{n} \sum_{i=1}^n Z_i - \frac{1}{e^{\varepsilon_0} + 1}\right).
$$

Choose $\varepsilon_0 > 0$ so that

$$
e^{\varepsilon_0} = c_1\, \frac{\varepsilon^2 n}{\log(4/\delta)}
$$

for a sufficiently small universal constant $c_1 \in (0, 1/100]$ (so that $8\sqrt{c_1} + 8 c_1 / \log(4/\delta) < 1$ and $\varepsilon_0 \le \log(n / (16 \log(2/\delta)))$, strictly within the domain of [Hiding among the clones: nearly optimal amplification by shuffling](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/shuffle-model-and-privacy-amplification/amplification-by-shuffling-clones-bound.md)). Then:

1. **Central $(\varepsilon, \delta)$-DP:** by the clone-reduction amplification theorem, the shuffled transcript satisfies central $(\varepsilon, \delta)$-differential privacy.
2. **Near-central minimax squared error:** because $\operatorname{Var}(\hat{\mu}_{\mathrm{shuf}} \mid X_{1:n}) = O(e^{\varepsilon_0} / (n (e^{\varepsilon_0} - 1)^2)) = O(1 / (n e^{\varepsilon_0})) = O(\log(1/\delta) / (n^2 \varepsilon^2))$,

$$
\sup_{P \text{ on } [0, 1]} \mathbb{E}\bigl[(\hat{\mu}_{\mathrm{shuf}} - \mu)^2\bigr] = O\!\left(\frac{1}{n} + \frac{\log(1/\delta)}{n^2 \varepsilon^2}\right),
$$

matching the central-DP minimax rate up to $\log(1/\delta)$ and strictly improving on the $\Omega(1/(n\varepsilon^2))$ non-shuffled $\varepsilon$-LDP lower bound, while single-message shuffle protocols remain separated from central DP on selection ([Shuffled protocols attain central accuracy for sums but not, with one message per user, for selection](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/shuffle-model-and-privacy-amplification/shuffle-model-summation-and-selection.md)).

## Depends on

- [Minimax rates for multidimensional mean estimation under local differential privacy](ldp-minimax-mean-estimation-rates.md)
- [Central differential privacy minimax risk via score-attack and packing bounds](central-dp-score-attack-and-minimax-mean-bounds.md)
- [Local randomizers and the shuffle model](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/shuffle-model-and-privacy-amplification/shuffle-model.md)
- [Hiding among the clones: nearly optimal amplification by shuffling](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/shuffle-model-and-privacy-amplification/amplification-by-shuffling-clones-bound.md)
- [Amplification by shuffling from local to central privacy](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/shuffle-model-and-privacy-amplification/amplification-by-shuffling-local-to-central.md)
- [Shuffled protocols attain central accuracy for sums but not, with one message per user, for selection](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/shuffle-model-and-privacy-amplification/shuffle-model-summation-and-selection.md)

## Proof depends on

- [Minimax rates for multidimensional mean estimation under local differential privacy](ldp-minimax-mean-estimation-rates.md)
- [Central differential privacy minimax risk via score-attack and packing bounds](central-dp-score-attack-and-minimax-mean-bounds.md)
- [Hiding among the clones: nearly optimal amplification by shuffling](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/shuffle-model-and-privacy-amplification/amplification-by-shuffling-clones-bound.md)
- [Shuffled protocols attain central accuracy for sums but not, with one message per user, for selection](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/shuffle-model-and-privacy-amplification/shuffle-model-summation-and-selection.md)

## Sources

- A. Cheu, A. Smith, J. Ullman, D. Zeber, and M. Zhilyaev, *Distributed differential privacy via shuffling*, Advances in Cryptology — EUROCRYPT 2019, Springer LNCS 11476 (2019), 375–403, [DOI:10.1007/978-3-030-17653-2_13](https://doi.org/10.1007/978-3-030-17653-2_13), Sections 3–5.
- V. Feldman, A. McMillan, and K. Talwar, *Hiding among the clones: A simple and nearly optimal analysis of privacy amplification by shuffling*, 62nd IEEE Annual Symposium on Foundations of Computer Science (FOCS 2021), 954–964, [DOI:10.1109/FOCS52979.2021.00096](https://doi.org/10.1109/FOCS52979.2021.00096), Theorem 3.8.
