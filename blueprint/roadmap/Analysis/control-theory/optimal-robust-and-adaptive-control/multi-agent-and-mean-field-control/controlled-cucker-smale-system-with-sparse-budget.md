# Controlled Cucker–Smale multi-agent system with sparse ℓ¹ control budget

Adding external acceleration controls $u_1(t), \dots, u_N(t)$ subject to a total $\ell^1$ budget constraint $\sum_{i=1}^N \|u_i(t)\|_2 \le M$ models sparse centralized intervention on a Cucker–Smale flock where only a few agents may be actuated at each instant.

Let $N \ge 2$, $d \ge 1$, $\lambda > 0$, $M > 0$, and let $\psi : [0, \infty) \to (0, \infty)$ be a bounded nonincreasing locally Lipschitz communication weight. The **controlled $N$-agent Cucker–Smale system** on $(\mathbb{R}^d)^N \times (\mathbb{R}^d)^N$ is defined by

$$
\dot{x}_i(t) = v_i(t), \qquad \dot{v}_i(t) = \frac{\lambda}{N} \sum_{j=1}^N \psi\bigl(\|x_j(t) - x_i(t)\|_2\bigr)\, \bigl(v_j(t) - v_i(t)\bigr) + u_i(t) \qquad (1 \le i \le N),
$$

where the measurable control $u = (u_1, \dots, u_N) : [0, T] \to (\mathbb{R}^d)^N$ lies in the **$\ell^1$-norm (sparse) control constraint set**

$$
\mathcal{U}_M = \left\{ u \in (\mathbb{R}^d)^N : \sum_{i=1}^N \|u_i\|_2 \le M \right\}
$$

(or, in mean-field scaling as $N \to \infty$, the normalized constraint $\frac{1}{N} \sum_{i=1}^N \|u_i\|_2 \le M$). Because the extreme points of the $\ell^1$ ball $\mathcal{U}_M$ have at most one nonzero component $u_{i^*}$ (with $\|u_{i^*}\|_2 = M$), linear optimization of a feedback direction over $\mathcal{U}_M$ selects **componentwise sparse controls** acting on a single extremal agent at any given instant.

## Depends on

- [Cucker–Smale flocking model](../../../../Dynamics/smooth-dynamics/synchronization-and-collective-motion/cucker-smale-flocking-model.md)

## Proof depends on

- [Cucker–Smale flocking model](../../../../Dynamics/smooth-dynamics/synchronization-and-collective-motion/cucker-smale-flocking-model.md)

## Sources

- [M. Caponigro, M. Fornasier, B. Piccoli, and E. Trélat, Sparse stabilization and control of alignment models, *Math. Models Methods Appl. Sci.* 25 (2015), 521–564](https://doi.org/10.1142/S0218202515400059), Section 2, eqs. (2.1)–(2.3).
