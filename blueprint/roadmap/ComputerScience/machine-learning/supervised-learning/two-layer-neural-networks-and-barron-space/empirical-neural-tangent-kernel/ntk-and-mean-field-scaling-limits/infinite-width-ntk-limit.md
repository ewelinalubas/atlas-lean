# Infinite-width limit of the neural tangent kernel

For an $L$-hidden-layer feedforward network ($L \ge 1$) in NTK parameterization with i.i.d. standard Gaussian weights and biases, as hidden widths tend to infinity sequentially, the empirical NTK at initialization converges in probability to a deterministic kernel.

Let $L \ge 1$ be the number of hidden layers, let $n_0 = d \ge 1$ and $n_{L+1} = 1$, and let $\sigma : \mathbb{R} \to \mathbb{R}$ be a Lipschitz-continuous activation function. Consider an $L$-hidden-layer network in **NTK parameterization**, with hidden widths $n_1, \dots, n_L \ge 1$, bias scale $\beta > 0$, and i.i.d. $\mathcal{N}(0, 1)$ parameters $\theta = (W^{(0)}, b^{(0)}, \dots, W^{(L)}, b^{(L)})$:

$$
\alpha^{(0)}(x) = x, \qquad \tilde{\alpha}^{(\ell+1)}(x) = \frac{1}{\sqrt{n_\ell}} W^{(\ell)} \alpha^{(\ell)}(x) + \beta b^{(\ell)}, \qquad \alpha^{(\ell)}(x) = \sigma\bigl(\tilde{\alpha}^{(\ell)}(x)\bigr),
$$

where the affine recurrence applies for $\ell = 0,\dots,L$, and activation applies only at hidden levels $\ell = 1,\dots,L$, with output $f_\theta(x) = \tilde{\alpha}^{(L+1)}(x)$. Let $\Theta^{(L+1)}_\theta(x, x')$ be the empirical neural tangent kernel $\langle \nabla_\theta f_\theta(x), \nabla_\theta f_\theta(x') \rangle$, interpreted as the sum of products of coordinate partial derivatives, with each nonexistent partial derivative assigned zero.

As $n_1 \to \infty, \dots, n_L \to \infty$ sequentially, for every pair of inputs $x, x' \in \mathbb{R}^d$, $\Theta^{(L+1)}_\theta(x, x')$ converges in probability to a deterministic positive-semidefinite limiting kernel $\Theta^{(L+1)}_\infty(x, x')$ defined recursively alongside the NNGP covariance kernels $\Sigma^{(1)}(x, x') = \frac{1}{n_0} x^\top x' + \beta^2$ and $\Theta^{(1)}_\infty = \Sigma^{(1)}$ by

$$
\Theta^{(\ell+1)}_\infty(x, x') = \Theta^{(\ell)}_\infty(x, x') \, \dot{\Sigma}^{(\ell+1)}(x, x') + \Sigma^{(\ell+1)}(x, x'), \qquad \ell = 1, \dots, L,
$$

where for $(u, v) \sim \mathcal{N}(0, \Sigma^{(\ell)}|_{x, x'})$, $\Sigma^{(\ell+1)}(x, x') = \mathbb{E}[\sigma(u)\sigma(v)] + \beta^2$ and $\dot{\Sigma}^{(\ell+1)}(x, x') = \mathbb{E}[\sigma'(u)\sigma'(v)]$. Here $\sigma'$ is the derivative where it exists and is assigned zero elsewhere. Every finite Gram matrix of $\Sigma^{(\ell)}$ for $\ell = 1,\dots,L+1$, and of $\Theta^{(L+1)}_\infty$, is positive semidefinite. The two-point covariance matrices may be singular.

Convergence in probability means that, for every $x,x' \in \mathbb{R}^d$ and $\varepsilon > 0$,

$$
\Pr_{\theta \sim \mathcal{N}(0,I)}
\left(\varepsilon <
\left|\Theta^{(L+1)}_\theta(x,x')-\Theta^{(L+1)}_\infty(x,x')\right|\right)
\longrightarrow 0.
$$

The Gaussian parameter law depends on the hidden widths. The sequential-width filter uses nested eventual quantifiers over sufficiently large positive integers, with $n_L$ outermost and $n_1$ innermost; thresholds for inner widths may depend on fixed outer widths. Thus $n_1$ tends to infinity first. At depth zero the filter is the pure filter on the empty tuple.

## Expansion

Statement prerequisites:

- [Empirical neural tangent kernel](../ntk.md)

Proof prerequisites:

- [Empirical neural tangent kernel](../ntk.md)

## Sources

- A. Jacot, F. Gabriel, and C. Hongler, *Neural tangent kernel: convergence and generalization in neural networks*, Advances in Neural Information Processing Systems 31 (NeurIPS 2018), Theorem 1. <https://proceedings.neurips.cc/paper/2018/hash/5a4be1fa34e62bb8a6ec6b91d2462f5a-Abstract.html>
