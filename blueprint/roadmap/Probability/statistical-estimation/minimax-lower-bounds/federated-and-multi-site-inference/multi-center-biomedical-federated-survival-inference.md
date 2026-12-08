# Communication-efficient multi-center federated Cox survival inference (ODAC)

In multi-center biomedical survival studies across $M$ clinical sites where patient-level covariate records cannot be pooled, the One-Shot Distributed Algorithm for Cox regression (ODAC) constructs a surrogate partial log-likelihood from $O(p^2)$ aggregate risk-set moments per pooled distinct event time and achieves root-$N$ asymptotic equivalence to the pooled Cox estimator.

Let $M \ge 1$ clinical sites hold $n_1, \dots, n_M$ independent right-censored patient records $(T_{mj}, \Delta_{mj}, X_{mj})$ ($N = \sum_{m=1}^M n_m$, covariates $X_{mj} \in \mathbb{R}^p$ with bounded support) following a Cox proportional hazards model with shared regression parameter $\beta^* \in \mathbb{R}^p$ and common (or site-stratified) baseline hazard $\lambda_{0m}(t)$, so the hazard at site $m$ is $\lambda_m(t \mid x) = \lambda_{0m}(t) \exp(x^\top \beta^*)$. Unlike separable M-estimators, the pooled Cox partial log-likelihood $\ell_N(\beta)$ couples all sites inside the nonlinear risk-set denominator $\sum_{m=1}^M \sum_{j : T_{mj} \ge t} \exp(X_{mj}^\top \beta)$.

In **ODAC**, sites execute two non-iterative summary-statistic rounds without sharing patient-level covariates or individual record linkages (sharing only the set of distinct pooled event times $t$ and aggregate risk-set moments at those times):

1. **Pilot aggregation:** each site fits its local Cox estimate $\hat{\beta}_m$ and inverse variance matrix $\hat{V}_m^{-1}$, producing the inverse-variance-weighted meta-analysis pilot $\bar{\beta} = (\sum_{m=1}^M \hat{V}_m^{-1})^{-1} \sum_{m=1}^M \hat{V}_m^{-1} \hat{\beta}_m$.
2. **Surrogate partial likelihood:** at each distinct pooled event time $t$, each site evaluates and transmits the $O(p^2)$ aggregate risk-set moments $S_m^{(r)}(t; \bar{\beta}) = \sum_{j : T_{mj} \ge t} X_{mj}^{\otimes r} \exp(X_{mj}^\top \bar{\beta})$ ($r \in \{0, 1, 2\}$), allowing the lead site 1 to compute the exact pooled first and second derivatives $\nabla \ell_N(\bar{\beta})$ and $\nabla^2 \ell_N(\bar{\beta})$ and maximize the second-order surrogate partial log-likelihood

$$
\tilde{\ell}(\beta) = \ell_1(\beta) + \bigl\langle \nabla \ell_N(\bar{\beta}) - \nabla \ell_1(\bar{\beta}),\, \beta \bigr\rangle + \frac{1}{2} (\beta - \bar{\beta})^\top \bigl(\nabla^2 \ell_N(\bar{\beta}) - \nabla^2 \ell_1(\bar{\beta})\bigr) (\beta - \bar{\beta}).
$$

Under standard Andersen–Gill regularity conditions and positive site fractions $n_m / N \to c_m > 0$ (or $n_1 \gg N^{1/2}$ for the first-order variant and $n_1 \gg N^{1/3}$ for the second-order variant), the ODAC maximizer $\tilde{\beta}$ satisfies $\sqrt{N}(\tilde{\beta} - \hat{\beta}_{\mathrm{pooled}}) = o_P(1)$ and attains the pooled partial-likelihood asymptotic covariance $\mathcal{I}(\beta^*)^{-1}$.

## Depends on

- [Communication-efficient surrogate likelihood (CSL) for multi-site M-estimation](one-shot-and-surrogate-likelihood-multi-site-estimation.md)
- [Cox partial likelihood](../../../nonparametric-survival/cox-proportional-hazards-model/partial-likelihood.md)
- [Cox score function](../../../nonparametric-survival/cox-proportional-hazards-model/cox-score.md)

## Proof depends on

- [Communication-efficient surrogate likelihood (CSL) for multi-site M-estimation](one-shot-and-surrogate-likelihood-multi-site-estimation.md)
- [Cox partial likelihood](../../../nonparametric-survival/cox-proportional-hazards-model/partial-likelihood.md)
- [Cox score function](../../../nonparametric-survival/cox-proportional-hazards-model/cox-score.md)

## Expansion

Break down into three self-contained statistical components following Duan et al. (2020) and Jordan, Lee, and Yang (2019):

1. **Exact decomposability of pooled Cox score and Hessian:** verify that the pooled partial-likelihood gradient $\nabla \ell_N(\bar{\beta})$ and observed information $-\nabla^2 \ell_N(\bar{\beta})$ are exact algebraic functions of the site-level risk-set aggregates $S_m^{(0)}(t; \bar{\beta}), S_m^{(1)}(t; \bar{\beta}), S_m^{(2)}(t; \bar{\beta})$ across $m = 1, \dots, M$ at the pooled distinct event times $t$.
2. **Third-order remainder bound for the surrogate partial likelihood:** apply Taylor expansion around $\bar{\beta}$ and Andersen–Gill uniform laws of large numbers for empirical risk-set processes to bound $\|\nabla \tilde{\ell}(\hat{\beta}_{\mathrm{pooled}})\|_2 = O_P(n_1^{-1/2} \|\bar{\beta} - \beta^*\|_2^2 + \|\bar{\beta} - \beta^*\|_2^3)$.
3. **Asymptotic equivalence under common and site-stratified baseline hazards:** derive $\sqrt{N}(\tilde{\beta} - \hat{\beta}_{\mathrm{pooled}}) \xrightarrow{\mathbb{P}} 0$ whenever $\|\bar{\beta} - \beta^*\|_2 = O_P(N^{-1/2})$ (or $O_P(n_1^{-1/2})$ with $n_1 \gg N^{1/3}$), and compare pooled versus site-stratified baseline hazards under multi-center heterogeneity.

## Sources

- R. Duan, C. Luo, M. J. Schuemie, J. Tong, C. J. Liang, H. H. Chang, M. R. Boland, J. Bian, H. Xu, J. H. Holmes, C. B. Forrest, S. C. Morton, J. A. Berlin, J. H. Moore, K. B. Mahoney, and Y. Chen, *Learning from local to global: An efficient distributed algorithm for modeling time-to-event data*, Journal of the American Medical Informatics Association 27 (2020), 1028–1036, [DOI:10.1093/jamia/ocaa044](https://doi.org/10.1093/jamia/ocaa044), Methods and Supplementary Theoretical Analysis.
- M. I. Jordan, J. D. Lee, and Y. Yang, *Communication-efficient distributed statistical inference*, Journal of the American Statistical Association 114 (2019), 668–681, [DOI:10.1080/01621459.2018.1429274](https://doi.org/10.1080/01621459.2018.1429274), Section 3.
