# Mass conservation and free-energy dissipation in Keller–Segel

Smooth strictly positive rapidly decaying solutions of the two-dimensional parabolic–elliptic Patlak–Keller–Segel system, under the analytic conditions below, conserve total mass $M = \int u\, dx$ and monotonically decrease the Lyapunov free-energy functional, which at positive times equals $\mathcal{F}[u] = \int u \ln u\, dx - \frac{\chi}{2} \int u v\, dx$, at rate $-\int u |\nabla(\ln u - \chi v)|^2\, dx \le 0$.

**Setting.** Let $(u, v)$ be a smooth, strictly positive solution of the whole-plane 2D parabolic–elliptic PKS system on $\mathbb{R}^2 \times [0, T)$ with $T > 0$, $\chi > 0$ and initial mass $M = \int_{\mathbb{R}^2} u_0(x)\, dx > 0$. Both $u$ and $v$ are jointly $C^\infty$ on this domain, in the sense of smoothness within the domain. Rapid decay means that every density slice $u(\cdot,t)$ is a Schwartz function, including at $t=0$; no rapid-decay condition is imposed on the potential.

The initial condition is $u(\cdot,0)=u_0$, attained also in $L^1$ as $t\to0^+$. At each $0<t<T$, the density slice is integrable, the spatial slices of $u$ and $v$ are $C^2$, and $u$ is differentiable in time. For every spatial point $x$, the function $y\mapsto \ln|x-y|u(y,t)$ is integrable, and
$$v(x,t)=-\frac{1}{2\pi}\int_{\mathbb{R}^2}\ln|x-y|u(y,t)\,dy.$$
The equations $-\Delta v=u$ and $\partial_tu=\Delta u-\chi\nabla\cdot(u\nabla v)$ hold pointwise for $0<t<T$. Gradients, divergence, and the Laplacian use the Euclidean coordinates on the plane.

Define the **Keller–Segel free energy**
$$\mathcal{F}[u(t)] = \int_{\mathbb{R}^2} u(x, t) \ln u(x, t)\, dx + \frac{\chi}{4\pi} \int_{\mathbb{R}^2}\left(\int_{\mathbb{R}^2} u(x, t)\,\ln|x-y|\,u(y, t)\,dy\right)dx.$$
Here $|x-y|$ is the Euclidean norm, all integrals use Lebesgue measure, and the double integral is taken as an iterated integral, first in $y$ and then in $x$.

For every $t\in[0,T)$, the entropy integrand $u(x,t)\ln u(x,t)$ is integrable on $\mathbb{R}^2$, and the interaction integrand $u(x,t)\ln|x-y|u(y,t)$ is integrable on $\mathbb{R}^2\times\mathbb{R}^2$ with product Lebesgue measure. Write $\mu(x,t)=\ln u(x,t)-\chi v(x,t)$. For every $t\in(0,T)$, the dissipation integrand $u|\nabla\mu|^2$ and the vector fields $u\nabla\mu$ and $\mu u\nabla\mu$ are integrable on $\mathbb{R}^2$.

For each $t\in(0,T)$ there exist $\varepsilon>0$, an integrable function $b:\mathbb{R}^2\to\mathbb{R}$, and an integrable function $c:\mathbb{R}^2\times\mathbb{R}^2\to\mathbb{R}$ such that, whenever $s\in(0,T)$ and $|s-t|<\varepsilon$, for every $x,y$,
$$|\partial_su(x,s)|+|(\ln u(x,s)+1)\partial_su(x,s)|\le b(x),$$
$$|\partial_su(x,s)\ln|x-y|u(y,s)|+
|u(x,s)\ln|x-y|\partial_su(y,s)|\le c(x,y).$$
Assume additionally the initial-energy trace $\mathcal{F}[u(t)]\to\mathcal{F}[u_0]$ as $t\to0^+$.

**Theorem (Mass conservation and free-energy dissipation).** For every $t \in (0, T)$:

1. **Mass conservation:** $\frac{d}{dt} \int_{\mathbb{R}^2} u(x, t)\, dx = 0$, so $\int_{\mathbb{R}^2} u(x, t)\, dx = M$.
2. **Free-energy dissipation identity:** Rewriting the equation in Wasserstein gradient-flow form $\partial_t u = \nabla \cdot \bigl(u \nabla(\ln u - \chi v)\bigr)$, integration by parts yields
$$\frac{d}{dt} \mathcal{F}[u(t)] = -\int_{\mathbb{R}^2} u(x, t)\, \bigl|\nabla\bigl(\ln u(x, t) - \chi v(x, t)\bigr)\bigr|^2\, dx \le 0.$$
At these positive times,
$$\mathcal{F}[u(t)]=\int_{\mathbb{R}^2}u(x,t)\ln u(x,t)\,dx-\frac{\chi}{2}\int_{\mathbb{R}^2}u(x,t)v(x,t)\,dx.$$
Both derivative assertions state genuine derivatives.

The free energy is nonincreasing on $[0,T)$: $\mathcal{F}[u(t)]\le\mathcal{F}[u(s)]$ whenever $0\le s\le t<T$. Hence $\mathcal{F}[u(t)] \le \mathcal{F}[u_0]$ for all $t \in [0, T)$.

## Expansion

Statement prerequisites:

- [Two-dimensional parabolic–elliptic Patlak–Keller–Segel system](two-dimensional-parabolic-elliptic-keller-segel-system.md)

Proof prerequisites:

- [Two-dimensional parabolic–elliptic Patlak–Keller–Segel system](two-dimensional-parabolic-elliptic-keller-segel-system.md)

## Sources

- J. Dolbeault and B. Perthame, "Optimal critical mass in the two dimensional Keller–Segel model in $\mathbb{R}^2$", *Comptes Rendus Mathématique* 339(9) (2004), 611–616 (free-energy functional and dissipation). <https://doi.org/10.1016/j.crma.2004.08.011>
- A. Blanchet, J. Dolbeault, and B. Perthame, "Two-dimensional Keller–Segel model: Optimal critical mass and qualitative properties of the solutions", *Electronic Journal of Differential Equations* 2006(44) (2006), 1–33, Sec. 2 (free-energy dissipation identity). <https://ejde.math.txstate.edu/Volumes/2006/44/blanchet.pdf>
