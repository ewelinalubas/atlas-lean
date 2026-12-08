# Coincidence and divergence of Granger non-causality and structural causality

Granger causality matches lagged structural parents in a causally sufficient $\mathrm{SVAR}(p)$ with no instantaneous effects ($B_0 = 0$), but diverges sharply from structural causality under instantaneous effects ($B_0 \ne 0$) or latent confounding.

Let $(X_t)_{t \in \mathbb{Z}}$ follow a stable $\mathrm{SVAR}(p)$ model $(I_d - B_0) X_t = \sum_{\ell=1}^p B_\ell X_{t-\ell} + \varepsilon_t$ with i.i.d. zero-mean innovations $(\varepsilon_t)$ having mutually independent coordinates and positive finite variances.

1. **Coincidence under causal sufficiency and $B_0 = 0$.** Suppose all $d$ series are observed and $B_0 = 0$. Then the reduced-form matrices coincide with the structural matrices ($\Phi_\ell = B_\ell$ for $\ell = 1, \dots, p$), and for distinct $i, j \in V$, $X^{(j)}$ does not distributionally (equivalently, linearly) Granger-cause $X^{(i)}$ if and only if $(j, t - \ell) \to (i, t)$ is absent from $\mathcal{G}_{\mathrm{full}}$ for every $\ell \in \{1, \dots, p\}$.

2. **Divergence under instantaneous effects ($B_0 \ne 0$).** Consider the bivariate stable $\mathrm{SVAR}(1)$ with $X_t^{(1)} = a X_{t-1}^{(1)} + \varepsilon_t^{(1)}$ ($0 < |a| < 1$) and $X_t^{(2)} = b X_t^{(1)} + \varepsilon_t^{(2)}$ ($b \ne 0$), where the structural causal graph has only the instantaneous edge $X_t^{(1)} \to X_t^{(2)}$ and no lagged edge from $X^{(1)}$ to $X^{(2)}$. Its reduced form is

$$
X_t^{(1)} = a X_{t-1}^{(1)} + \varepsilon_t^{(1)}, \qquad X_t^{(2)} = (b a) X_{t-1}^{(1)} + b \varepsilon_t^{(1)} + \varepsilon_t^{(2)},
$$

so $(\Phi_1)_{21} = b a \ne 0$ produces a nonzero lagged Granger-causal edge $X^{(1)} \to_{\mathrm{G}} X^{(2)}$ despite $(B_1)_{21} = 0$; conversely, setting $(B_1)_{21} = -b a$ gives $(\Phi_1)_{21} = 0$, concealing a true lagged and instantaneous structural effect behind Granger non-causality.

3. **Divergence under latent confounding.** If an unobserved stationary $\mathrm{AR}(1)$ confounder $L_t = \rho L_{t-1} + \eta_t$ ($0 < |\rho| < 1$) causes $X_t^{(1)} = L_t + \varepsilon_t^{(1)}$ and $X_t^{(2)} = L_{t-1} + \varepsilon_t^{(2)}$ with no structural path between $X^{(1)}$ and $X^{(2)}$, then $X_{t-1}^{(1)}$ carries predictive information about $L_{t-1}$ and hence $X_t^{(2)}$ beyond $\mathcal{F}_{t-1}^{\{2\}}$, producing spurious Granger causality $X^{(1)} \to_{\mathrm{G}} X^{(2)}$.

## Depends on

- [Structural vector autoregressive and SVARMA time-series DAG models](structural-var-and-svarma-dag-model.md)
- [Coefficient characterization of Granger non-causality in stationary VAR(p) models](granger-non-causality-var-coefficient-characterization.md)

## Proof depends on

- [Structural vector autoregressive and SVARMA time-series DAG models](structural-var-and-svarma-dag-model.md)
- [Coefficient characterization of Granger non-causality in stationary VAR(p) models](granger-non-causality-var-coefficient-characterization.md)

## Sources

- M. Eichler, *Causal inference in time series analysis*, in C. Berzuini, P. Dawid, and L. Bernardinelli (eds.), *Causality: Statistical Perspectives and Applications*, Wiley (2012), [DOI:10.1002/9781119945710.ch22](https://doi.org/10.1002/9781119945710.ch22), Chapter 22, Sections 22.2–22.3.
- J. Peters, D. Janzing, and B. Schölkopf, *Elements of Causal Inference: Foundations and Learning Algorithms*, MIT Press (2017), [MIT Press](https://mitpress.mit.edu/9780262037310/elements-of-causal-inference/), Chapter 10, Section 10.3.3.
