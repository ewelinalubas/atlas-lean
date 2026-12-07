# Demand and supply functions for a concave fundamental diagram

For a unimodal concave fundamental diagram $f$ on $[0, \rho_{\max}]$ with unique capacity point $\rho_c$, the demand function $D(\rho)$ and supply function $S(\rho)$ give the maximal achievable outflow and inflow at a boundary and reproduce Godunov's numerical flux as $\min(D(\rho_L), S(\rho_R))$.

Let $\rho_{\max} > 0$ and let $f \in C^1([0, \rho_{\max}])$ be strictly concave with $f(0) = f(\rho_{\max}) = 0$ and unique maximizer $\rho_c \in (0, \rho_{\max})$ attaining capacity $f_{\max} = f(\rho_c) > 0$. We define the **demand (sending) function** $D : [0, \rho_{\max}] \to [0, f_{\max}]$ and the **supply (receiving) function** $S : [0, \rho_{\max}] \to [0, f_{\max}]$ by

$$
D(\rho) = \begin{cases} f(\rho), & 0 \le \rho \le \rho_c, \\ f_{\max}, & \rho_c < \rho \le \rho_{\max}, \end{cases}
\qquad
S(\rho) = \begin{cases} f_{\max}, & 0 \le \rho \le \rho_c, \\ f(\rho), & \rho_c < \rho \le \rho_{\max}. \end{cases}
$$

Then $D$ is continuous, nondecreasing, and strictly increasing on $[0, \rho_c]$, while $S$ is continuous, nonincreasing, and strictly decreasing on $[\rho_c, \rho_{\max}]$. Moreover, for any pair $(\rho_L, \rho_R) \in [0, \rho_{\max}]^2$, Godunov's interface flux $F^G(\rho_L, \rho_R)$ for the concave conservation law $\partial_t \rho + \partial_x f(\rho) = 0$ coincides identically with the demand–supply minimum:

$$
F^G(\rho_L, \rho_R) = \min\bigl(D(\rho_L),\; S(\rho_R)\bigr).
$$

For each $\rho_0 \in [0, \rho_{\max}]$, let $\tau(\rho_0) \in [0, \rho_{\max}]$ denote the unique opposite-branch state with $f(\tau(\rho_0)) = f(\rho_0)$ (with $\tau(\rho_c) = \rho_c$). Following Coclite–Garavello–Piccoli (2005, Lemma 2.1), the set of **admissible incoming boundary traces** connected to $\rho_0$ by strictly negative-speed waves (or no wave) is $\{\rho_0\} \cup (\tau(\rho_0), \rho_{\max}]$ if $\rho_0 < \rho_c$ and $[\rho_c, \rho_{\max}]$ if $\rho_0 \ge \rho_c$, which maps bijectively under $f$ onto $[0, D(\rho_0)]$ (excluding the stationary zero-speed conjugate shock $\tau(\rho_0)$). Symmetrically, the set of **admissible outgoing boundary traces** is $[0, \rho_c]$ if $\rho_0 \le \rho_c$ and $[0, \tau(\rho_0)) \cup \{\rho_0\}$ if $\rho_0 > \rho_c$, mapping bijectively under $f$ onto $[0, S(\rho_0)]$.

## Depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](../macroscopic-traffic-flow-pdes/lwr-traffic-flow-conservation-law.md)
- [Godunov's finite-volume method and numerical flux](../../../numerical-analysis/conservative-finite-volume-schemes/godunov-numerical-flux.md)
- [Variational min-max formula and monotonicity of Godunov's numerical flux](../../../numerical-analysis/conservative-finite-volume-schemes/godunov-flux-variational-formula-and-monotonicity.md)

## Proof depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](../macroscopic-traffic-flow-pdes/lwr-traffic-flow-conservation-law.md)
- [Godunov's finite-volume method and numerical flux](../../../numerical-analysis/conservative-finite-volume-schemes/godunov-numerical-flux.md)
- [Variational min-max formula and monotonicity of Godunov's numerical flux](../../../numerical-analysis/conservative-finite-volume-schemes/godunov-flux-variational-formula-and-monotonicity.md)

## Sources

- [C. F. Daganzo, The cell transmission model, part II: Network traffic, *Transp. Res. Part B* 29 (1995), 79–93](https://doi.org/10.1016/0191-2615(94)00022-R), Section 2.
- [G. M. Coclite, M. Garavello, and B. Piccoli, Traffic flow on a road network, *SIAM J. Math. Anal.* 36 (2005), 1862–1886](https://doi.org/10.1137/S0036141004402683), Section 2, Lemma 2.1.
- [A. Bressan, S. Čanić, M. Garavello, M. Herty, and B. Piccoli, Flows on networks: recent results and perspectives, *EMS Surv. Math. Sci.* 1 (2014), 47–111](https://doi.org/10.4171/EMSS/2), Section 2.2.
