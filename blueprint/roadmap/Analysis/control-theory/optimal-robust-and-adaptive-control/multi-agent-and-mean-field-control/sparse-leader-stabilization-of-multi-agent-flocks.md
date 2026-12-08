# Uniform-in-N finite-time sparse stabilization to the flocking basin

When the total $\ell^1$ control budget scales proportionally with agent count as $\frac{1}{N} \sum_{i=1}^N \|u_i(t)\|_2 \le M$, the componentwise sparse feedback drives the mean-square velocity fluctuation $\sqrt{B(v(t))}$ to zero in a finite time bounded independently of $N$.

Consider the controlled $N$-agent Cucker–Smale system with mean-field-normalized $\ell^1$ control constraint $\frac{1}{N} \sum_{i=1}^N \|u_i(t)\|_2 \le M$ ($M > 0$, i.e., total $\ell^1$ budget $N M$) and initial mean-square velocity fluctuation $B_0 = \frac{1}{N} \sum_{i=1}^N \|v_i(0) - \bar{v}(0)\|_2^2 > 0$. Under the componentwise sparse feedback acting on an extremal velocity agent $i^* \in \arg\max_i \|v_i - \bar{v}\|_2$ with magnitude $\|u_{i^*}\|_2 = N M$:

1. (**$N$-independent decay inequality.**) Because $\max_i \|v_i - \bar{v}\|_2 \ge \sqrt{B(v)}$ and the uncontrolled Cucker–Smale alignment term is dissipative ($\sum_i \langle v_i - \bar{v}, \mathcal{H}_i \rangle \le 0$), the velocity fluctuation satisfies $\frac{d}{dt} \sqrt{B(v(t))} \le -M$ along Filippov (and small-step sampled-data) trajectories while $B(v(t)) > 0$.
2. (**Uniform-in-$N$ stabilization time and $L^2$ spatial dispersion bound.**) Consequently, for every $N \ge 2$, the system reaches exact velocity consensus $B(v(t)) = 0$ in finite time $T_* \le \sqrt{B_0} / M$, and the mean-square spatial fluctuation $\sqrt{A(x(t))} := \bigl(\frac{1}{N} \sum_{i=1}^N \|x_i(t) - \bar{x}(t)\|_2^2\bigr)^{1/2}$ stays uniformly bounded by $\sqrt{A(x(0))} + B_0 / (2 M)$, independently of $N$.

Because single-agent actuation concentrates an $O(N)$ force magnitude $N M$ on one particle (which diverges pointwise as $N \to \infty$), passing rigorously to the continuum limit requires replacing single-particle actuation by bounded-amplitude $L^1(\mu_t)$-penalized controls in the mean-field sparse optimal control formulation (Fornasier–Piccoli–Rossi 2014).

## Depends on

- [Caponigro–Fornasier–Piccoli–Trélat componentwise sparse feedback stabilization of flocks](componentwise-sparse-feedback-flocking-stabilization.md)

## Proof depends on

- [Caponigro–Fornasier–Piccoli–Trélat componentwise sparse feedback stabilization of flocks](componentwise-sparse-feedback-flocking-stabilization.md)

## Sources

- [M. Caponigro, M. Fornasier, B. Piccoli, and E. Trélat, Sparse stabilization and control of alignment models, *Math. Models Methods Appl. Sci.* 25 (2015), 521–564](https://doi.org/10.1142/S0218202515400059), Sections 3–4.
- [M. Fornasier, B. Piccoli, and F. Rossi, Mean-field sparse optimal control, *Philos. Trans. R. Soc. A* 372 (2014), 20130400](https://doi.org/10.1098/rsta.2013.0400), Section 2.
