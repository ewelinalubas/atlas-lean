# Heterogeneity-independent convergence of SCAFFOLD under partial participation

Without any bounded gradient-dissimilarity assumption on site heterogeneity, warm-started SCAFFOLD ($c_m^{(0)} = \nabla F_m(w^{(0)})$) eliminates client drift and reaches accuracy $\epsilon$ in $\tilde{O}(\sigma^2/(\mu K S \epsilon) + L/\mu + M/S)$ strongly convex rounds and $O(\sigma^2 D^2/(K S \epsilon^2) + (L D^2 + (M/S)F_0)/\epsilon)$ convex rounds.

Let $F(w) = \frac{1}{M} \sum_{m=1}^M F_m(w)$ where every site objective $F_m : \mathbb{R}^d \to \mathbb{R}$ is convex and $L$-smooth with stochastic gradient variance at most $\sigma^2 \ge 0$ and **arbitrary** inter-site heterogeneity (no bound $G$ or $B$ is assumed on $\nabla F_m - \nabla F$). Let $w^* \in \arg\min_{w} F(w)$, $D^2 = \|w^{(0)} - w^*\|_2^2$, and $F_0 = F(w^{(0)}) - F(w^*)$. Assume control variates are initialized at $w^{(0)}$ via $c_m^{(0)} = \nabla F_m(w^{(0)})$ (or warm-started in an initial pass using Option I, ensuring by co-coercivity of convex $L$-smooth functions that the initial control-lag potential $C_0 = \frac{1}{M} \sum_{m=1}^M \|c_m^{(0)} - \nabla F_m(w^*)\|_2^2 \le 2 L F_0$ has zero dependence on $\zeta_*^2$; initializing $c_m^{(0)} = 0$ instead adds an exponentially decaying term proportional to $\zeta_*^2 / L^2$ in the initial constant).

Running SCAFFOLD for $R \ge 1$ rounds with $K \ge 1$ local steps, uniform without-replacement participation of $S \in \{1, \dots, M\}$ sites per round, $\eta_g = \sqrt{S}$, and appropriately bounded local step size $\eta_l$ yields an averaged iterate $\bar{w}^{(R)}$ satisfying (Karimireddy et al. 2020, Theorem III):

1. **Strongly convex ($0 < \mu \le L$):**

$$
\mathbb{E}\bigl[F(\bar{w}^{(R)}) - F(w^*)\bigr] = \tilde{O}\!\left(\frac{\sigma^2}{\mu S K R} + \left(\frac{M}{S}\,\mu D^2 + F_0\right) \exp\!\left(-c \min\!\left(\frac{S}{M},\, \frac{\mu}{L}\right) R\right)\right),
$$

requiring $R = \tilde{O}(\frac{\sigma^2}{\mu K S \epsilon} + \frac{L}{\mu} + \frac{M}{S})$ rounds to reach accuracy $\epsilon > 0$.

2. **General convex ($\mu = 0$):**

$$
\mathbb{E}\bigl[F(\bar{w}^{(R)}) - F(w^*)\bigr] = O\!\left(\frac{\sigma D}{\sqrt{S K R}} + \frac{L D^2 + (M / S)\, F_0}{R}\right),
$$

with round complexity $O(\frac{\sigma^2 D^2}{K S \epsilon^2} + \frac{L D^2 + (M/S) F_0}{\epsilon})$ (and for smooth non-convex objectives, Theorem III gives $R = O(\frac{L \sigma^2 F_0}{K S \epsilon^2} + \frac{(M/S)^{2/3} L F_0}{\epsilon})$ to reach $\mathbb{E}\|\nabla F(\bar{w})\|_2^2 \le \epsilon$), all completely independent of inter-site heterogeneity $G$.

## Depends on

- [SCAFFOLD control-variate federated optimization algorithm](scaffold-control-variate-algorithm.md)
- [Client drift and stationary bias lower bound for FedAvg under heterogeneity](fedavg-client-drift-lower-bound.md)

## Proof depends on

- [SCAFFOLD control-variate federated optimization algorithm](scaffold-control-variate-algorithm.md)

## Expansion

Break down into three self-contained optimization lemmas following Karimireddy et al. (2020), Section 5 and Appendix D (Theorem III):

1. **Control-variate lag Lyapunov functional:** define the control-lag potential $C_r = \frac{1}{M} \sum_{m=1}^M \mathbb{E}\|c_m^{(r)} - \nabla F_m(w^*)\|_2^2$ and prove its one-round contraction $C_{r+1} \le (1 - \frac{S}{2M}) C_r + O(\frac{S}{M}(L^2 \mathcal{E}_r + L (F(w^{(r)}) - F(w^*)) + \sigma^2 / K))$, showing $C_0 \le 2 L F_0$ when $c_m^{(0)} = \nabla F_m(w^{(0)})$.
2. **Drift bound with control variates:** prove that the $K$-step local drift $\mathcal{E}_r = \frac{1}{M K} \sum_{m, k} \mathbb{E}\|y_m^{(r, k)} - w^{(r)}\|_2^2$ is bounded solely in terms of $C_r$, $\sigma^2$, and $F(w^{(r)}) - F(w^*)$, with all raw heterogeneity $\nabla F_m(w^*)$ terms cancelled by $c_m^{(r)} - c^{(r)}$.
3. **Coupled Lyapunov recursion:** combine $\mathbb{E}\|w^{(r+1)} - w^*\|_2^2$ with an appropriately scaled multiple of $C_r$ to obtain the exact strongly convex, general convex, and non-convex round complexities of Theorem III.

## Sources

- S. P. Karimireddy, S. Kale, M. Mohri, S. Reddi, S. Stich, and A. T. Suresh, *SCAFFOLD: Stochastic controlled averaging for federated learning*, Proceedings of the 37th International Conference on Machine Learning (ICML 2020), PMLR 119 (2020), 5132–5143, [PMLR](https://proceedings.mlr.press/v119/karimireddy20a.html), Section 5, Theorem III and Appendix D.
