# Privacy–accuracy–sample-size minimax trade-offs for linear regression and GLMs

For $d$-dimensional linear regression with well-conditioned covariates and $\sigma$-sub-Gaussian noise, central $(\varepsilon, \delta)$-DP attains minimax $\ell_2$ risk $\tilde{\Theta}(\sigma(\sqrt{d/n} + d\sqrt{\log(1/\delta)}/(n\varepsilon)))$, whereas locally private GLM estimation under $\varepsilon \in (0, 1]$ incurs squared $\ell_2$ risk $\Theta(\min(d, d^2 / (n \varepsilon^2)))$.

Let $d \ge 1$, $n \ge 1$, and consider $n$ i.i.d. observations $(X_1, Y_1), \dots, (X_n, Y_n)$ with bounded covariates $\|X_i\|_\infty \lesssim 1$, design covariance $\Sigma_X = \mathbb{E}[X X^\top]$ satisfying $0 < 1/\Lambda < \lambda_{\min}(\Sigma_X) \le \lambda_{\max}(\Sigma_X) < \Lambda$ for a constant $\Lambda > 0$, and parameter $\|\beta^*\|_2 \le C$.

1. **Central $(\varepsilon, \delta)$-DP linear regression minimax rate (Cai, Wang, and Zhang 2021, Theorems 4.3–4.4).** In the linear model $Y_i = X_i^\top \beta^* + \xi_i$ with $\sigma$-sub-Gaussian noise $\xi_i$, suppose $\varepsilon = O(1)$, $n^{-1} e^{-3\varepsilon n/2} \le \delta \le n^{-(1+\tau)}$ ($\tau > 0$), and $\sqrt{d \log(1/\delta)} / (n\varepsilon) = O(1)$. Then

$$
\inf_{M \in \mathcal{M}_{\varepsilon, \delta}} \sup_{P \in \mathcal{P}_{X, Y}(\sigma, d)} \mathbb{E}\bigl[\|M(D) - \beta^*\|_2\bigr] \gtrsim \sigma\left(\sqrt{\frac{d}{n}} + \frac{d\sqrt{\log(1/\delta)}}{n \varepsilon}\right) \wedge 1,
$$

and noisy truncated ordinary least squares $\hat{\beta}_T = \hat{\beta}(X, f_T(Y)) + W$ (with truncation $T \asymp \sigma \sqrt{\log n}$ and calibrated Gaussian noise $W$) achieves $(\varepsilon, \delta)$-DP and matches this lower bound up to a $\sqrt{\log n}$ factor (with constants depending on $\Lambda$).

2. **Local $\varepsilon$-DP generalized linear model minimax rate (Duchi, Jordan, and Wainwright 2018, Section 5.2.1, Corollary 6).** Under sequentially interactive $\varepsilon$-LDP for $d$-dimensional canonical GLMs with compactly supported covariates and well-conditioned Fisher information (exemplified by logistic regression with $\|\theta^*\|_2 \le \sqrt{d}$), the minimax squared $\ell_2$ risk obeys, for every $\varepsilon > 0$,

$$
\mathfrak{M}_n\bigl(\theta(\mathcal{P}_{\mathrm{GLM}}),\, \|\cdot\|_2^2 \wedge d;\, \varepsilon\bigr) \ge \min\!\left(\frac{d}{4},\; \frac{d^2}{4 n (e^{\varepsilon} - 1)^2}\right).
$$

For $\varepsilon \in (0, 1]$ (where $e^{\varepsilon} - 1 \asymp \varepsilon$), this lower bound scales as $\Omega(\min(d, d^2 / (n \varepsilon^2)))$ and is matched asymptotically by sequentially interactive locally private stochastic gradient descent with Polyak–Ruppert averaging and unbiased $\ell_2$-ball gradient privatization.

## Depends on

- [Locally differentially private Assouad minimax lower bound](private-assouad-minimax-lower-bound.md)
- [Central differential privacy minimax risk via score-attack and packing bounds](central-dp-score-attack-and-minimax-mean-bounds.md)
- [Population least-squares characterization](../../../linear-models-multivariate/ordinary-least-squares/is-min-on-population-least-squares-iff.md)
- [Private stochastic convex optimization has the non-private rate in the common regime](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/private-convex-optimization-and-noisy-sgd/dp-sco-optimal-rate.md)

## Proof depends on

- [Locally differentially private Assouad minimax lower bound](private-assouad-minimax-lower-bound.md)
- [Central differential privacy minimax risk via score-attack and packing bounds](central-dp-score-attack-and-minimax-mean-bounds.md)
- [Private stochastic convex optimization has the non-private rate in the common regime](../../../../ComputerScience/cryptography/privacy-accounting-lower-bounds-and-private-learning/private-convex-optimization-and-noisy-sgd/dp-sco-optimal-rate.md)

## Expansion

Break down into four sub-results following Cai, Wang, and Zhang (2021), Section 4.3, and Duchi, Jordan, and Wainwright (2018), Section 5.2.1:

1. **Classical regression tracing adversary (Cai, Wang, and Zhang 2021, Lemma 4.3.1 and Theorem 4.3):** establish soundness and completeness of the inner-product tracing adversary $\langle x (y - \tilde{y}), M(D) \rangle > \sigma^2 \sqrt{8 d \log(1/\delta)}$ to deduce the central $(\varepsilon, \delta)$-DP minimax lower bound.
2. **Noisy truncated OLS upper bound (Theorem 4.4):** bound the $\ell_2$-sensitivity of truncated OLS $\hat{\beta}(X, f_T(Y))$ on the well-conditioned Gram-matrix event ($\lambda_{\min}(\Sigma_X) > 1/\Lambda$) and analyze the truncation bias and Gaussian perturbation variance.
3. **Locally private GLM lower bound (Duchi, Jordan, and Wainwright 2018, Corollary 6):** apply the sequentially interactive Private Assouad bound (Proposition 3) to a $d$-dimensional hypercube of logistic/GLM parameters shrinking toward $0$ to obtain $\min(d/4,\, d^2 / (4 n (e^\varepsilon - 1)^2))$.
4. **Locally private SGD attainment (Section 5.2.1, Lemma 2):** combine unbiased spherical $\ell_2$-ball privatization of individual GLM score vectors with Polyak–Juditsky averaged SGD to match the $O(d^2 / (n (e^\varepsilon - 1)^2))$ rate.

## Sources

- T. T. Cai, Y. Wang, and L. Zhang, *The cost of privacy: Optimal rates of convergence for parameter estimation with differential privacy*, Annals of Statistics 49 (2021), 2825–2850, [DOI:10.1214/21-AOS2058](https://doi.org/10.1214/21-AOS2058), Section 4.3, Lemma 4.3.1, Theorem 4.3, and Theorem 4.4.
- J. C. Duchi, M. I. Jordan, and M. J. Wainwright, *Minimax optimal procedures for locally private estimation*, Journal of the American Statistical Association 113 (2018), 182–201, [DOI:10.1080/01621459.2017.1389735](https://doi.org/10.1080/01621459.2017.1389735), Section 5.2.1, Lemma 2 and Corollary 6.
