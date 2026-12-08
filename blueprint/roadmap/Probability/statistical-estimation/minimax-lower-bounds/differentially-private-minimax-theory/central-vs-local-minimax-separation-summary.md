# Effective sample-size separation between local and central differential privacy

Comparing the minimax squared $\ell_2$ risk for $d$-dimensional bounded-support mean estimation on $[-1, 1]^d$ shows that central $(\varepsilon, \delta)$-DP pays an additive second-order privacy penalty $\tilde{\Theta}(d^2 / (n\varepsilon)^2)$ whereas $\varepsilon$-LDP contracts the effective sample size multiplicatively from $n$ to $n \varepsilon^2 / d$.

Let $d \ge 1$, $n \ge 1$, $\varepsilon \in (0, 1]$, and $\delta = n^{-2}$. Consider $d$-dimensional mean estimation over the bounded-support family $\mathcal{P}_\infty(1)$ of all distributions supported on $[-1, 1]^d$ (which contains the product-Rademacher hard instances on $\{-1, +1\}^d$ used in fingerprinting-code lower bounds for central $(\varepsilon, \delta)$-DP, Steinke and Ullman 2017, Section 5, and is simultaneously $1$-sub-Gaussian per coordinate for the clipped Gaussian upper bound). Let $R_{\mathrm{np}}(n, d)$, $R_{\mathrm{central}}(n, d, \varepsilon, \delta)$, and $R_{\mathrm{local}}(n, d, \varepsilon)$ denote the respective non-private, central $(\varepsilon, \delta)$-DP, and sequentially interactive $\varepsilon$-LDP minimax squared $\ell_2$ risks on $\mathcal{P}_\infty(1)$.

In the non-trivial regime $n \varepsilon^2 \ge C d \log(1/\delta)$:

$$
R_{\mathrm{np}} \asymp \frac{d}{n}, \qquad \frac{d}{n} + \frac{d^2}{n^2 \varepsilon^2} \lesssim R_{\mathrm{central}} \lesssim \frac{d}{n} + \frac{d^2 \log(1/\delta)}{n^2 \varepsilon^2}, \qquad R_{\mathrm{local}} \asymp \min\!\left(d,\, \frac{d^2}{n \varepsilon^2}\right).
$$

Consequently:

1. **Free-privacy threshold in the central model:** central $(\varepsilon, \delta)$-DP matches the non-private rate $d / n$ up to constant factors whenever $n \varepsilon^2 \gtrsim d \log(1/\delta)$.
2. **Multiplicative gap in the local model:** whenever $n \varepsilon^2 \gtrsim d \log(1/\delta)$ (so $R_{\mathrm{central}} \asymp d / n$ and $R_{\mathrm{local}} \asymp d^2 / (n \varepsilon^2)$), the risk ratio satisfies

$$
\frac{R_{\mathrm{local}}}{R_{\mathrm{central}}} \asymp \frac{d}{\varepsilon^2},
$$

which saturates at $\Theta(d / \varepsilon^2)$ as $n \to \infty$ for fixed $(d, \varepsilon)$ and grows without bound as $d \to \infty$ or $\varepsilon \to 0$.

## Depends on

- [Minimax rates for multidimensional mean estimation under local differential privacy](ldp-minimax-mean-estimation-rates.md)
- [Central differential privacy minimax risk via score-attack and packing bounds](central-dp-score-attack-and-minimax-mean-bounds.md)
- [Shuffle-model minimax rate interpolation for bounded scalar mean estimation](shuffle-model-minimax-amplification-bridge.md)
- [Fingerprinting lemma for estimating a random coin bias](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/fingerprinting-lower-bounds-and-adaptive-data-analysis/fingerprinting-lemma.md)

## Proof depends on

- [Minimax rates for multidimensional mean estimation under local differential privacy](ldp-minimax-mean-estimation-rates.md)
- [Central differential privacy minimax risk via score-attack and packing bounds](central-dp-score-attack-and-minimax-mean-bounds.md)
- [Fingerprinting lemma for estimating a random coin bias](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/fingerprinting-lower-bounds-and-adaptive-data-analysis/fingerprinting-lemma.md)

## Sources

- J. C. Duchi, M. I. Jordan, and M. J. Wainwright, *Minimax optimal procedures for locally private estimation*, Journal of the American Statistical Association 113 (2018), 182–201, [DOI:10.1080/01621459.2017.1389735](https://doi.org/10.1080/01621459.2017.1389735), Section 1 and Section 4.2.
- T. Steinke and J. Ullman, *Between pure and approximate differential privacy*, Journal of Privacy and Confidentiality 7(2) (2017), 3–22, [DOI:10.29012/jpc.v7i2.648](https://doi.org/10.29012/jpc.v7i2.648), Section 5.
- T. T. Cai, Y. Wang, and L. Zhang, *The cost of privacy: Optimal rates of convergence for parameter estimation with differential privacy*, Annals of Statistics 49 (2021), 2825–2850, [DOI:10.1214/21-AOS2058](https://doi.org/10.1214/21-AOS2058), Section 1 and Section 2.3 (Theorem 2.2).
