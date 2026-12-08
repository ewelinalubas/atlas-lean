# Central differential privacy minimax risk via score-attack and packing bounds

Under central $(\varepsilon, \delta)$-differential privacy with $n^{-1} e^{-3\varepsilon n/2} \le \delta \le n^{-(1+\tau)}$, the minimax $\ell_2$ risk for $d$-dimensional sub-Gaussian mean estimation scales as $\Omega(\sigma(\sqrt{d/n} + d\sqrt{\log(1/\delta)}/(n\varepsilon)))$ and is matched up to $\sqrt{\log n}$ by clipped Gaussian averaging.

Let $d \ge 1$, $n \ge 1$, $\sigma > 0$, $\varepsilon = O(1)$, and let $\mathcal{P}(\sigma, d)$ denote the class of $d$-dimensional $\sigma$-sub-Gaussian distributions with mean $\mu_P = \mathbb{E}_P[X] \in \mathbb{R}^d$ (or bounded-mean sub-Gaussian distributions with $\|\mu_P\|_2 \le R$). Let $\mathcal{M}_{\varepsilon, \delta}$ denote the collection of all centrally $(\varepsilon, \delta)$-differentially private estimators under single-record replacement adjacency on $(\mathbb{R}^d)^n$.

1. **Tracing-adversary lower bound (Theorem 2.2).** Suppose $\varepsilon = O(1)$, $n^{-1} e^{-3\varepsilon n / 2} \le \delta \le n^{-(1 + \tau)}$ for some $\tau > 0$, and $\frac{\sqrt{d \log(1/\delta)}}{n \varepsilon} = O(1)$. Then there exists a universal constant $c > 0$ such that

$$
\inf_{M \in \mathcal{M}_{\varepsilon, \delta}} \sup_{P \in \mathcal{P}(\sigma, d)} \mathbb{E}\bigl[\|M(X_{1:n}) - \mu_P\|_2\bigr] \ge c\, \sigma\left(\sqrt{\frac{d}{n}} + \frac{d\sqrt{\log(1/\delta)}}{n \varepsilon}\right),
$$

which by Jensen's inequality implies the squared $\ell_2$ minimax lower bound $\Omega(\sigma^2(d/n + d^2 \log(1/\delta) / (n^2 \varepsilon^2)))$.

2. **Matching upper bound.** Coordinatewise or $\ell_2$-clipped sample averaging perturbed by calibrated centered Gaussian noise achieves, on bounded-mean sub-Gaussian families,

$$
\sup_{P} \mathbb{E}\bigl[\|M(X_{1:n}) - \mu_P\|_2^2\bigr] = O\!\left(\sigma^2\left(\frac{d}{n} + \frac{d^2 \log(1/\delta) \log n}{n^2 \varepsilon^2}\right)\right).
$$

In contrast to $\varepsilon$-local DP (where privacy error decays only as $1/n$), the central-DP privacy term decays quadratically as $1/(n\varepsilon)^2$ and becomes lower-order than the statistical error $d/n$ whenever $n \varepsilon^2 \gg d \log(1/\delta)$.

## Depends on

- [Differential privacy](../../../../ComputerScience/cryptography/differential-privacy/differentially-private.md)
- [The Gaussian mechanism](../../../../ComputerScience/cryptography/differential-privacy/gaussian-mechanism-differentially-privat.md)
- [Packing lower bound for pure differential privacy](../../../../ComputerScience/cryptography/differential-privacy/packing-lower-bound-for-pure-differential.md)
- [Packing lower bound for approximate differential privacy](../../../../ComputerScience/cryptography/differential-privacy-lower-bounds/packing-bound-approximate-dp.md)
- [Fingerprinting lemma for estimating a random coin bias](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/fingerprinting-lower-bounds-and-adaptive-data-analysis/fingerprinting-lemma.md)

## Proof depends on

- [The Gaussian mechanism](../../../../ComputerScience/cryptography/differential-privacy/gaussian-mechanism-differentially-privat.md)
- [Packing lower bound for pure differential privacy](../../../../ComputerScience/cryptography/differential-privacy/packing-lower-bound-for-pure-differential.md)
- [Packing lower bound for approximate differential privacy](../../../../ComputerScience/cryptography/differential-privacy-lower-bounds/packing-bound-approximate-dp.md)
- [Fingerprinting lemma for estimating a random coin bias](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/fingerprinting-lower-bounds-and-adaptive-data-analysis/fingerprinting-lemma.md)

## Sources

- T. T. Cai, Y. Wang, and L. Zhang, *The cost of privacy: Optimal rates of convergence for parameter estimation with differential privacy*, Annals of Statistics 49 (2021), 2825–2850, [DOI:10.1214/21-AOS2058](https://doi.org/10.1214/21-AOS2058), Section 2 (Theorem 2.1 and Theorem 2.2) and Section 3.
