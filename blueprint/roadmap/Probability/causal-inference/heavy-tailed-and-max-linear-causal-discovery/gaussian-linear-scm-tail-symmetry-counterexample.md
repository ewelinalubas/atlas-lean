# Hypothesis-removal check: symmetry of the bivariate Gaussian linear SCM

Replacing regularly varying Pareto noise by thin-tailed independent Gaussian noise in $Y = \beta X + \varepsilon_Y$ ($\beta \ne 0$) makes $(F_X(X), F_Y(Y))$ exchangeable, forcing $\Gamma_{X \to Y} = \Gamma_{Y \to X}$ and eliminating causal tail asymmetry.

Let $\beta \in \mathbb{R} \setminus \{0\}$, let $X \sim \mathcal{N}(0, 1)$ and $\varepsilon_Y \sim \mathcal{N}(0, 1)$ be independent standard normal random variables, and set $Y = \beta X + \varepsilon_Y$, with marginal standard deviation $\sigma_Y = \sqrt{\beta^2 + 1} > 0$, correlation $\rho = \beta / \sigma_Y \in (-1, 1) \setminus \{0\}$, and continuous marginal distribution functions $F_X(x) = \Phi(x)$ and $F_Y(y) = \Phi(y / \sigma_Y)$, where $\Phi$ is the standard normal cumulative distribution function.

1. **Exact finite-$u$ rank symmetry.** Set $\tilde{Y} = Y / \sigma_Y$. Then $(X, \tilde{Y})$ is a centered bivariate Gaussian vector with unit variances and correlation $\rho$, so $(X, \tilde{Y}) \stackrel{d}{=} (\tilde{Y}, X)$ and therefore $(F_X(X), F_Y(Y)) = (\Phi(X), \Phi(\tilde{Y})) \stackrel{d}{=} (F_Y(Y), F_X(X))$. Consequently, for every quantile $u \in (0, 1)$,

$$
\mathbb{E}\bigl[F_Y(Y) \mid F_X(X) > u\bigr] = \mathbb{E}\bigl[F_X(X) \mid F_Y(Y) > u\bigr].
$$

2. **Symmetric limiting causal tail coefficients.** Write $\tilde{Y} = \rho X + \sqrt{1 - \rho^2}\, Z$ with $Z \sim \mathcal{N}(0, 1)$ independent of $X$. As $u \to 1^-$, $\Phi^{-1}(u) \to +\infty$; hence when $\beta > 0$ ($\rho > 0$), $\tilde{Y} \to +\infty$ in probability on $\{X > \Phi^{-1}(u)\}$ and $\Phi(\tilde{Y}) \to 1$ in $L^1$, yielding

$$
\Gamma_{X \to Y} = \Gamma_{Y \to X} = 1,
$$

while when $\beta < 0$ ($\rho < 0$), $\tilde{Y} \to -\infty$ in probability on $\{X > \Phi^{-1}(u)\}$, yielding $\Gamma_{X \to Y} = \Gamma_{Y \to X} = 0$.

Combined with the existence of a backward linear Gaussian model ([A linear Gaussian additive noise model has a backward model](../../../ComputerScience/machine-learning/probabilistic-graphical-models/additive-noise-models-and-causal-identifiability/exists-indep-fun-backward-of-has-gaussia.md)), this shows that within linear SCMs with Gaussian noise (without non-stationarity), the observational law does not identify $X \to Y$ over $Y \to X$, confirming that the regular-variation tail hypothesis is essential for causal tail asymmetry (while non-Gaussian light-tailed noise still permits identification via LiNGAM).

## Depends on

- [Causal tail coefficient and its rank-based estimator](causal-tail-coefficient.md)
- [A linear Gaussian additive noise model has a backward model](../../../ComputerScience/machine-learning/probabilistic-graphical-models/additive-noise-models-and-causal-identifiability/exists-indep-fun-backward-of-has-gaussia.md)

## Proof depends on

- [Causal tail coefficient and its rank-based estimator](causal-tail-coefficient.md)
- [A linear Gaussian additive noise model has a backward model](../../../ComputerScience/machine-learning/probabilistic-graphical-models/additive-noise-models-and-causal-identifiability/exists-indep-fun-backward-of-has-gaussia.md)
- [Independence of sigma-fields](../../foundations/independent-events-and-random-variables/independence/independence-sigma-fields.md)

## Sources

- N. Gnecco, N. Meinshausen, J. Peters, and S. Engelke, *Causal discovery in heavy-tailed models*, Annals of Statistics 49 (2021), 1755–1778, [DOI:10.1214/20-AOS2021](https://doi.org/10.1214/20-AOS2021), Section 2.1.
- J. Peters, J. M. Mooij, D. Janzing, and B. Schölkopf, *Causal discovery with continuous additive noise models*, Journal of Machine Learning Research 15 (2014), 2009–2053, [JMLR](https://jmlr.org/papers/v15/peters14a.html), Example 12 and Proposition 13.
