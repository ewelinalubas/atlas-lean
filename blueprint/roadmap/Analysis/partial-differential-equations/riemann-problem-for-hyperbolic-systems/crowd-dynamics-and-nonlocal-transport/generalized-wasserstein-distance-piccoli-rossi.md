# Piccoli–Rossi generalized Wasserstein distance for measures with unequal mass

The Piccoli–Rossi generalized Wasserstein distance $W_p^{a,b}$ extends optimal transport to finite nonnegative Borel measures with unequal total masses by infimizing the combined cost of $L^1$ mass mismatch and $W_p$ transport between equal-mass intermediate measures.

Let $d \ge 1$, $p \in [1, \infty)$, and let $a, b > 0$ be positive weighting parameters. Let $\mathcal{M}_p^+(\mathbb{R}^d)$ denote the cone of finite nonnegative Borel measures $\mu$ on $\mathbb{R}^d$ with finite total mass $|\mu| = \mu(\mathbb{R}^d) < \infty$ and finite $p$-th moment $\int_{\mathbb{R}^d} \|x\|_2^p\, d\mu(x) < \infty$. For two measures $\tilde{\mu}, \tilde{\nu} \in \mathcal{M}_p^+(\mathbb{R}^d)$ with equal total mass $|\tilde{\mu}| = |\tilde{\nu}| = m > 0$, let $W_p(\tilde{\mu}, \tilde{\nu}) = m^{1/p} W_p(\tilde{\mu}/m, \tilde{\nu}/m)$ denote the unnormalized $p$-Wasserstein distance (and $W_p(0, 0) = 0$).

Following Piccoli–Rossi (2016, Section 2), the **$p$-generalized Wasserstein distance** $W_p^{a,b}(\mu, \nu)$ between any $\mu, \nu \in \mathcal{M}_p^+(\mathbb{R}^d)$ is defined by

$$
W_p^{a,b}(\mu, \nu) = \left( \inf_{\substack{\tilde{\mu},\, \tilde{\nu} \in \mathcal{M}_p^+(\mathbb{R}^d) \\ |\tilde{\mu}| = |\tilde{\nu}|}} \Bigl( a^p\bigl(|\mu - \tilde{\mu}|_{\mathrm{TV}} + |\nu - \tilde{\nu}|_{\mathrm{TV}}\bigr)^p + b^p\, W_p(\tilde{\mu}, \tilde{\nu})^p \Bigr) \right)^{1/p},
$$

where $|\mu - \tilde{\mu}|_{\mathrm{TV}}$ denotes the total-variation norm of the signed difference $\mu - \tilde{\mu}$. (Piccoli–Rossi 2014 introduced the topologically equivalent 1-sum form $\inf (a(|\mu - \tilde{\mu}|_{\mathrm{TV}} + |\nu - \tilde{\nu}|_{\mathrm{TV}}) + b W_p(\tilde{\mu}, \tilde{\nu}))$, which coincides identically with $W_p^{a,b}$ when $p = 1$.) Equivalently (Piccoli–Rossi 2014, Section 2; Piccoli–Rossi 2016, Section 2), the infimum is unchanged and attained when restricted to **submeasures** satisfying $\tilde{\mu} \le \mu$ and $\tilde{\nu} \le \nu$, in which case $|\mu - \tilde{\mu}|_{\mathrm{TV}} = |\mu| - |\tilde{\mu}|$ represents the mass discarded or created at unit cost $a$.

## Depends on

- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Proof depends on

- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Sources

- [B. Piccoli and F. Rossi, On properties of the generalized Wasserstein distance, *Arch. Ration. Mech. Anal.* 222 (2016), 1339–1365](https://doi.org/10.1007/s00205-016-1026-7), Section 2.
- [B. Piccoli and F. Rossi, Generalized Wasserstein distance and its application to transport equations with source, *Arch. Ration. Mech. Anal.* 211 (2014), 335–358](https://doi.org/10.1007/s00205-013-0669-x), Section 2.
