# Imbert–Monneau flux-limited viscosity solutions and comparison principle on junctions

For coercive quasiconvex Hamilton–Jacobi equations on a star-shaped junction, every physically admissible junction condition is parametrized by a single scalar flux limiter $A \ge A_0$, which determines a unique flux-limited viscosity solution via a comparison principle.

Let $J = \bigcup_{i=1}^N J_i$ be a junction of $N \ge 2$ half-lines $J_i = [0, \infty)$ glued at the common vertex $x = 0$. On each branch $J_i$, let $H_i \in C^0(\mathbb{R})$ be coercive ($\lim_{|p| \to \infty} H_i(p) = +\infty$) and quasiconvex with unique minimum point $p_i^0$ (so $H_i$ is nonincreasing on $(-\infty, p_i^0]$ and nondecreasing on $[p_i^0, +\infty)$). Define its nonincreasing part $H_i^-(p) = H_i(\min(p, p_i^0))$ and nondecreasing part $H_i^+(p) = H_i(\max(p, p_i^0))$, so that $H_i(p) = \max\bigl(H_i^-(p),\, H_i^+(p)\bigr)$, and set the minimal admissible flux limiter

$$
A_0 = \max_{1 \le i \le N} H_i(p_i^0) = \max_{1 \le i \le N} \min_{p \in \mathbb{R}} H_i(p).
$$

For any chosen **flux limiter** $A \in [A_0, +\infty)$, define the junction Hamiltonian $F_A(p_1, \dots, p_N) = \max\bigl(A,\; \max_{1 \le i \le N} H_i^-(p_i)\bigr)$. A continuous function $u : J \times [0, T) \to \mathbb{R}$ is an **$A$-flux-limited viscosity solution** of $\partial_t u + H_i(\partial_x u) = 0$ on $J_i \times (0, T)$ if it satisfies the standard viscosity sub- and supersolution conditions in the interior of every branch and satisfies $\partial_t \varphi(0, t) + F_A(\partial_{x_1} \varphi(0, t), \dots, \partial_{x_N} \varphi(0, t)) \le 0$ (respectively $\ge 0$) for every branchwise $C^1$ test function $\varphi$ touching $u$ from above (respectively below) at $(0, t)$.

**Comparison and uniqueness (Imbert–Monneau 2017).** For every $A \ge A_0$ and every uniformly continuous initial datum $u_0$ on $J$, if $u$ is a subsolution and $v$ is a supersolution of the $A$-flux-limited junction problem with sublinear growth at infinity and $u(\cdot, 0) \le v(\cdot, 0)$ on $J$, then $u \le v$ on $J \times [0, T)$. Consequently, there exists a unique $A$-flux-limited viscosity solution.

## Depends on

- [Moskowitz cumulative-count Hamilton–Jacobi formulation of LWR traffic](moskowitz-cumulative-count-hamilton-jacobi-formulation.md)
- [Comparison principle for first-order equations](../../viscosity-solutions-of-hamilton-jacobi-equations/comparison-principle-structure-conditions.md)
- [Road network and weak entropy solution at a junction](road-network-and-weak-entropy-solution-at-junction.md)

## Proof depends on

- [Moskowitz cumulative-count Hamilton–Jacobi formulation of LWR traffic](moskowitz-cumulative-count-hamilton-jacobi-formulation.md)
- [Comparison principle for first-order equations](../../viscosity-solutions-of-hamilton-jacobi-equations/comparison-principle-structure-conditions.md)
- [Road network and weak entropy solution at a junction](road-network-and-weak-entropy-solution-at-junction.md)

## Sources

- [C. Imbert and R. Monneau, Flux-limited solutions for quasi-convex Hamilton–Jacobi equations on networks, *Ann. Sci. Éc. Norm. Supér.* (4) 50 (2017), 357–448](https://doi.org/10.24033/asens.2323), Sections 1–2, Theorems 1.1 and 1.5.
