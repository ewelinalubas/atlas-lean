# Wave-front tracking existence and BV estimates on road networks

For a road network equipped with the Garavello–Piccoli flux-maximizing Riemann solver at every junction, wave-front tracking approximations retain uniformly bounded flux total variation and converge to a global weak entropy solution for BV initial data.

Let $\mathcal{G} = (\mathcal{I}, \mathcal{J})$ be a finite road network with strictly concave $C^2$ fluxes $f_k$ on $[0, \rho_{\max, k}]$, where each junction $J \in \mathcal{J}$ satisfies either $n \le m$ with the Rule A/B flux-maximizing Riemann solver under generic distribution matrix $A_J$ (Coclite–Garavello–Piccoli 2005) or $n > m$ with a priority flux-maximizing solver (Garavello–Piccoli 2009; Bressan et al. 2014). Given initial data $\rho_0 \in \prod_k \mathrm{BV}(I_k; [0, \rho_{\max, k}])$:

1. (**Global existence via wave-front tracking.**) Piecewise-constant wave-front tracking approximations $\rho^\nu$, obtained by discretizing rarefactions into fans of step size $2^{-\nu}$ and resolving interior and junction wave interactions via $\mathcal{RS}_J$, remain well defined for all $t \ge 0$ with uniformly bounded total variation of the flux $\mathrm{TV}(f(\rho^\nu(\cdot, t))) \le C_T$. By Helly's selection theorem, a subsequence converges in $L^1_{\mathrm{loc}}$ to a global weak entropy solution on $\mathcal{G} \times [0, \infty)$ (Coclite–Garavello–Piccoli 2005, Theorem 5.1 for $n \le m$; Garavello–Piccoli 2009, Section 3 for general junctions).
2. (**Boundedness of flux variation versus stability.**) While flux total variation remains bounded across junction interactions, $L^1$ Lipschitz continuous dependence on initial data requires additional structural assumptions on the Riemann solver and junction degrees, and can fail at general 2-to-2 junctions (Garavello–Piccoli 2009; Bressan et al. 2014).

## Depends on

- [Existence and uniqueness of the Garavello–Piccoli flux-maximizing Riemann solver](garavello-piccoli-flux-maximization-solver.md)
- [Closed-form FIFO flux-maximization solver at a 1-to-m diverging junction](diverging-junction-fifo-flux-maximization.md)
- [Priority flux-maximizing Riemann solver at a merging junction](merging-junction-priority-riemann-solver.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Proof depends on

- [Existence and uniqueness of the Garavello–Piccoli flux-maximizing Riemann solver](garavello-piccoli-flux-maximization-solver.md)
- [Closed-form FIFO flux-maximization solver at a 1-to-m diverging junction](diverging-junction-fifo-flux-maximization.md)
- [Priority flux-maximizing Riemann solver at a merging junction](merging-junction-priority-riemann-solver.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Expansion

A full expansion should split this node into: (1) construction of piecewise-constant wave-front tracking approximations with rarefaction splitting and absence of finite-time accumulation of wave interactions; (2) uniform control of the number of regime-changing ("big") shocks and of the total variation of flux $\mathrm{TV}(f(\rho^\nu(\cdot, t)))$ across every junction interaction type; (3) passage from flux BV bounds to density BV bounds away from $\rho_c$ and Helly compactness in $L^1_{\mathrm{loc}}$; and (4) tangent-vector / shift-differentiability estimates establishing $L^1$ Lipschitz continuous dependence at 1-to-$m$ and $n$-to-1 junctions versus the counterexample to $L^1$ contraction at 2-to-2 junctions.

## Sources

- [G. M. Coclite, M. Garavello, and B. Piccoli, Traffic flow on a road network, *SIAM J. Math. Anal.* 36 (2005), 1862–1886](https://doi.org/10.1137/S0036141004402683), Sections 4–5, Theorem 5.1.
- [M. Garavello and B. Piccoli, Conservation laws on complex networks, *Ann. Inst. H. Poincaré C Anal. Non Linéaire* 26 (2009), 1925–1951](https://doi.org/10.1016/j.anihpc.2009.04.001), Sections 3–4.
- [A. Bressan, S. Čanić, M. Garavello, M. Herty, and B. Piccoli, Flows on networks: recent results and perspectives, *EMS Surv. Math. Sci.* 1 (2014), 47–111](https://doi.org/10.4171/EMSS/2), Section 2.3.
