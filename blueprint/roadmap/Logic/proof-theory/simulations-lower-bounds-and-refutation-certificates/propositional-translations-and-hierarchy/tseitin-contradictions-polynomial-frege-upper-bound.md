# Polynomial-size Frege and AC^0[2]-Frege proofs of Tseitin contradictions

For every bounded-degree graph $G$ with odd vertex-charge sum, the propositional Tseitin contradiction $\mathrm{Tseitin}(G, f)$ admits polynomial-size proofs in $\mathrm{AC}^0[2]$-Frege (constant-depth Frege with parity gates) and in unrestricted Frege.

Let $G = (V, E)$ be a finite undirected graph of maximum degree $\Delta = O(1)$ with $|V| = n$, and let $f : V \to \mathbb{F}_2$ be an odd-charge labeling ($\sum_{v \in V} f(v) \equiv 1 \pmod 2$). The *Tseitin contradiction* $\mathrm{Tseitin}(G, f)$ is the unsatisfiable $\Delta$-CNF formula over edge variables $\{x_e : e \in E\}$ asserting $\bigoplus_{e \ni v} x_e = f(v)$ for every vertex $v \in V$.

**Theorem (Urquhart; Buss; Krajíček).**

1. *Polynomial-size $\mathrm{AC}^0[2]$-Frege refutation:* Using unbounded-fan-in parity connectives $\oplus$, $\mathrm{Tseitin}(G, f)$ admits a constant-depth $\mathrm{AC}^0[2]$-Frege refutation of size polynomial in $n$: sum the $n$ vertex parity axioms $\bigoplus_{e \ni v} x_e = f(v)$ sequentially using associativity, commutativity, and self-cancellation $x_e \oplus x_e = 0$ (since every edge $e = \{u, v\}$ appears in exactly two vertex equations) to derive $0 = \bigoplus_{v \in V} f(v) = 1$.
2. *Polynomial-size Frege refutation:* Replacing each parity formula $\bigoplus_{i=1}^m \varphi_i$ by a balanced binary tree of XOR connectives (of depth $\lceil \log_2 m \rceil$ and linear size) yields a polynomial-size unrestricted Frege refutation of $\mathrm{Tseitin}(G, f)$ of formula depth $O(\log n)$ (and size $O(n^2 \log n)$ or polynomial in $n$ for constant $\Delta$).

**Proof sketch.** Number the vertices $v_1, \dots, v_n$ and maintain the running sum $S_k := \bigoplus_{j=1}^k \bigl(\bigoplus_{e \ni v_j} x_e\bigr) = \bigoplus_{j=1}^k f(v_j)$ reduced modulo $x_e \oplus x_e = 0$ to the parity of cut edges crossing between $\{v_1, \dots, v_k\}$ and $\{v_{k+1}, \dots, v_n\}$. At step $k + 1$, cancelling the at most $\Delta$ edges joining $v_{k+1}$ to $\{v_1, \dots, v_k\}$ takes polynomial size in $\mathrm{AC}^0[2]$-Frege and in balanced-tree Frege; at $k = n$ the cut is empty, yielding $0 = 1$.

## Depends on

- [Frege proof systems](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/frege-system.md)
- [AC^0[p]-Frege (modular counting Frege)](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/ac0p-frege-systems.md)

## Proof depends on

- [Frege proof systems](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/frege-system.md)
- [AC^0[p]-Frege (modular counting Frege)](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/ac0p-frege-systems.md)

## Sources

- A. Urquhart, "Hard examples for resolution", *Journal of the ACM* 34(1):209–219, 1987, [doi:10.1145/7531.8928](https://doi.org/10.1145/7531.8928) (Section 5: polynomial-size Frege proofs of Tseitin contradictions).
- J. Krajíček, *Proof Complexity*, Cambridge University Press, 2019, [doi:10.1017/9781108242066](https://doi.org/10.1017/9781108242066) (Chapter 10: $\mathrm{AC}^0[2]$-Frege and Frege proofs of Tseitin formulas).
