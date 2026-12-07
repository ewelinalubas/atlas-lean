# Classical semicircle eigenvalue locations

For an integer $N \ge 1$, the classical eigenvalue locations $\gamma_1 < \gamma_2 < \dots < \gamma_N$ in $(-2, 2)$ are defined as the midpoint quantiles of the Wigner semicircle density $\rho_{\mathrm{sc}}(x) = \frac{1}{2\pi}\sqrt{(4 - x^2)_+}$.

Fix an integer $N \ge 1$ and let $\rho_{\mathrm{sc}}(x) = \frac{1}{2\pi}\sqrt{(4 - x^2)_+}$ be the semicircle probability density supported on $[-2, 2]$. Because the cumulative distribution function $F_{\mathrm{sc}}(t) := \int_{-2}^t \rho_{\mathrm{sc}}(x)\, dx$ is strictly increasing and continuous from $[-2, 2]$ onto $[0, 1]$, each $k \in \{1, \dots, N\}$ determines a unique **classical eigenvalue location** (or **classical quantile**) $\gamma_k = \gamma_{k,N} \in (-2, 2)$ by

$$
\int_{-2}^{\gamma_k} \rho_{\mathrm{sc}}(x)\, dx = \frac{k - \tfrac{1}{2}}{N}, \qquad 1 \le k \le N.
$$

This midpoint convention (used in Bourgade–Lopatto–Zeitouni, equation (1.6)) preserves reflection symmetry $\gamma_{N+1-k} = -\gamma_k$ and keeps all $\gamma_k$ strictly inside $(-2, 2)$. The endpoint variant $\int_{-2}^{\tilde{\gamma}_k} \rho_{\mathrm{sc}}(x)\, dx = k/N$ used in Erdős–Yau–Yin (equation (2.9)) differs from $\gamma_k$ by at most $O(N^{-2/3} \hat{k}^{-1/3})$, which is smaller than the $N^{\varepsilon}$ rigidity tolerance. Near the spectral edges, $\rho_{\mathrm{sc}}(x) \sim \pi^{-1}\sqrt{2 - |x|}$ yields the scaling

$$
2 - |\gamma_k| \asymp \left(\frac{\hat{k}}{N}\right)^{2/3}, \qquad \gamma_{k+1} - \gamma_k \asymp N^{-2/3} \hat{k}^{-1/3},
$$

where $\hat{k} := \min(k, N + 1 - k)$ denotes the index distance to the nearer edge.

## Depends on

- [Semicircle distribution defined by its density](../semicircle-real.md)
- [Semicircle density](../semicircle-pdfreal.md)

## Proof depends on

- [Semicircle distribution defined by its density](../semicircle-real.md)
- [Semicircle density](../semicircle-pdfreal.md)

## Sources

- P. Bourgade, P. Lopatto, and O. Zeitouni, *Optimal rigidity and maximum of the characteristic polynomial of Wigner matrices*, Geom. Funct. Anal. 35 (2025), no. 1, 161–253, [DOI](https://doi.org/10.1007/s00039-025-00701-5), Section 1.2, equation (1.6) (midpoint convention $(k - 1/2)/N$).
- L. Erdős, H.-T. Yau, and J. Yin, *Rigidity of eigenvalues of generalized Wigner matrices*, Adv. Math. 229 (2012), no. 3, 1435–1515, [DOI](https://doi.org/10.1016/j.aim.2011.12.010), Section 2.2, equation (2.9) (variant with $k/N$).
