# Global well-posedness and L¹ stability of the Colombo–Garavello–Lécureux-Mercier crowd model

Under smooth speed law $v$ with $v(R) = 0$, regular desired velocity $\nu$, and $C_c^3$ sensing kernel $\eta$, the Colombo–Garavello–Lécureux-Mercier nonlocal crowd model admits a unique global Kružkov entropy solution preserving $0 \le \rho \le R$ and depending continuously on initial data in $L^1$.

Consider the Colombo–Garavello–Lécureux-Mercier crowd model on $\mathbb{R}^d \times (0, T)$ ($d \ge 2$) under the regularity assumptions:

1. $v \in C^2([0, R]; [0, \infty))$ satisfies $v(R) = 0$ and the scalar flux $\rho \mapsto \rho\, v(\rho)$ is $C^2$;
2. $\nu \in (C^2 \cap W^{1,\infty})(\mathbb{R}^d; \mathbb{R}^d)$ satisfies $\operatorname{div} \nu \in (L^1 \cap L^\infty)(\mathbb{R}^d)$ and $\nabla \operatorname{div} \nu \in L^1(\mathbb{R}^d)$;
3. the nonlocal operator $\mathcal{I}$ maps $L^1(\mathbb{R}^d; [0, R])$ into $(C^2 \cap W^{2,\infty})(\mathbb{R}^d; \mathbb{R}^d)$ with Lipschitz bounds in $W^{1,\infty}$ and $W^{1,1}$ controlled by $\|\rho_1 - \rho_2\|_{L^1}$ (satisfied by $\mathcal{I}(\rho) = -\varepsilon \nabla(\rho * \eta) / \sqrt{1 + \|\nabla(\rho * \eta)\|_2^2}$ with $\eta \in C_c^3(\mathbb{R}^d; [0, \infty))$).

Then for every initial density $\rho_0 \in (L^1 \cap L^\infty \cap \mathrm{BV})(\mathbb{R}^d; [0, R])$ and every $T > 0$ (Colombo–Garavello–Lécureux-Mercier 2012, Theorem 2.2):

1. (**Global existence and uniqueness.**) There exists a unique global entropy solution $\rho \in C^0([0, T]; L^1(\mathbb{R}^d)) \cap L^\infty((0, T); \mathrm{BV}(\mathbb{R}^d))$ taking values in $[0, R]$ almost everywhere.
2. (**Mass conservation and $L^1$ stability.**) Total pedestrian mass is preserved ($\int_{\mathbb{R}^d} \rho(x, t)\,dx = \int_{\mathbb{R}^d} \rho_0(x)\,dx$), and any two solutions $\rho, \tilde{\rho}$ corresponding to initial data $\rho_0, \tilde{\rho}_0$ satisfy $\|\rho(\cdot, t) - \tilde{\rho}(\cdot, t)\|_{L^1(\mathbb{R}^d)} \le C\, \|\rho_0 - \tilde{\rho}_0\|_{L^1(\mathbb{R}^d)}$ for all $t \in [0, T]$, where $C$ depends on $T$, the flux and kernel norms, and the $L^1$/$\mathrm{BV}$ bounds of the initial data.

The proof solves the local space-dependent conservation law for a frozen nonlocal field $w = \nu + \mathcal{I}(\tilde{\rho})$ using Kružkov's stability estimates for flux perturbations and closes a Banach fixed-point contraction on a short time step, then iterates globally via the uniform $[0, R]$ bound (using $v(R) = 0$ and $\rho = 0$ as invariant barriers).

## Depends on

- [Colombo–Garavello–Lécureux-Mercier nonlocal macroscopic crowd model](colombo-garavello-lecureux-mercier-nonlocal-crowd-model.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Proof depends on

- [Colombo–Garavello–Lécureux-Mercier nonlocal macroscopic crowd model](colombo-garavello-lecureux-mercier-nonlocal-crowd-model.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Sources

- [R. M. Colombo, M. Garavello, and M. Lécureux-Mercier, A class of nonlocal models for pedestrian traffic, *Math. Models Methods Appl. Sci.* 22 (2012), 1150023](https://doi.org/10.1142/S0218202511500230), Section 2, Theorem 2.2 and Section 4.
- [R. M. Colombo and E. Rossi, Nonlocal conservation laws in bounded domains, *SIAM J. Math. Anal.* 50 (2018), 4041–4065](https://doi.org/10.1137/18M1171783), Theorem 2.5.
