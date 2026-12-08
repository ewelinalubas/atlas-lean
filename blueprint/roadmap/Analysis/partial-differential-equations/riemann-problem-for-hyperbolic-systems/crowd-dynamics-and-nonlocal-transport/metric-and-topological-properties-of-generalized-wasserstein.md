# Metric completeness, triangle inequality, and flat-norm duality of W_p^{a,b}

The Piccoli–Rossi generalized Wasserstein distance $W_p^{a,b}$ is a complete metric on $\mathcal{M}_p^+(\mathbb{R}^d)$ for every $p \ge 1$ and $a, b > 0$, and at $p = 1$, $a = b = 1$ it coincides with the flat (bounded-Lipschitz) norm over test functions with $\|\varphi\|_\infty \le 1$ and $\|\varphi\|_{\mathrm{Lip}} \le 1$.

Let $d \ge 1$, $p \in [1, \infty)$, and $a, b > 0$. On the space $\mathcal{M}_p^+(\mathbb{R}^d)$ of finite nonnegative Borel measures with finite $p$-th moment:

1. (**Metric structure and completeness.**) $W_p^{a,b}$ is a finite distance on $\mathcal{M}_p^+(\mathbb{R}^d)$ satisfying symmetry, positivity ($W_p^{a,b}(\mu, \nu) = 0 \iff \mu = \nu$), and the triangle inequality; moreover, $(\mathcal{M}_p^+(\mathbb{R}^d), W_p^{a,b})$ is a complete metric space, and on measures supported inside a fixed compact set $K \subset \mathbb{R}^d$ it metrizes weak-$*$ convergence (Piccoli–Rossi 2014, Section 2; Piccoli–Rossi 2016, Section 2).
2. (**Flat-norm duality for $W_1^{1,1}$ (Piccoli–Rossi 2016, Section 3).**) For $p = 1$ and unit weights $a = b = 1$, $W_1^{1,1}$ coincides identically with the dual flat (bounded-Lipschitz) metric on $\mathcal{M}_1^+(\mathbb{R}^d)$:

$$
W_1^{1,1}(\mu, \nu) = \sup\left\{ \int_{\mathbb{R}^d} \varphi\, d(\mu - \nu) : \varphi \in C_b(\mathbb{R}^d),\; \|\varphi\|_{L^\infty(\mathbb{R}^d)} \le 1,\; \|\varphi\|_{\mathrm{Lip}} \le 1 \right\}.
$$

3. (**Mass and transport bounds.**) For all $\mu, \nu \in \mathcal{M}_1^+(\mathbb{R}^d)$ and $a, b > 0$, $a\, \bigl||\mu| - |\nu|\bigr| \le W_1^{a,b}(\mu, \nu) \le a\, |\mu - \nu|_{\mathrm{TV}}$, and when $|\mu| = |\nu|$ one has $W_1^{a,b}(\mu, \nu) \le b\, W_1(\mu, \nu)$, with equality whenever $\operatorname{diam}(\operatorname{supp}(\mu) \cup \operatorname{supp}(\nu)) \le 2a / b$.

## Depends on

- [Piccoli–Rossi generalized Wasserstein distance for measures with unequal mass](generalized-wasserstein-distance-piccoli-rossi.md)
- [Triangle inequality for the Wasserstein distance](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein-triangle.md)
- [Kantorovich–Rubinstein formula](../../../../MeasureTheory/optimal-transport/wasserstein-distances/kantorovich-rubinstein-formula/wasserstein-one-eq-i-sup-lipschitz.md)
- [Wasserstein distance controlled by total variation](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance-and-total-variation/wasserstein-one-le-mul-total-variation-d.md)

## Proof depends on

- [Piccoli–Rossi generalized Wasserstein distance for measures with unequal mass](generalized-wasserstein-distance-piccoli-rossi.md)
- [Triangle inequality for the Wasserstein distance](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein-triangle.md)
- [Kantorovich–Rubinstein formula](../../../../MeasureTheory/optimal-transport/wasserstein-distances/kantorovich-rubinstein-formula/wasserstein-one-eq-i-sup-lipschitz.md)
- [Wasserstein distance controlled by total variation](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance-and-total-variation/wasserstein-one-le-mul-total-variation-d.md)

## Sources

- [B. Piccoli and F. Rossi, Generalized Wasserstein distance and its application to transport equations with source, *Arch. Ration. Mech. Anal.* 211 (2014), 335–358](https://doi.org/10.1007/s00205-013-0669-x), Section 2.
- [B. Piccoli and F. Rossi, On properties of the generalized Wasserstein distance, *Arch. Ration. Mech. Anal.* 222 (2016), 1339–1365](https://doi.org/10.1007/s00205-016-1026-7), Sections 2–3.
