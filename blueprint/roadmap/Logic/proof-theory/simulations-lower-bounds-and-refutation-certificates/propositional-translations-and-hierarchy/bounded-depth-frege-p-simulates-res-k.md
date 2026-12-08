# AC^0-Frege p-simulates k-DNF resolution Res(k) for every fixed k

For every fixed integer $k \ge 1$, constant-depth Frege ($\mathrm{AC}^0$-Frege) polynomially simulates $k$-DNF resolution $\mathrm{Res}(k)$, and $\mathrm{AC}^0$-Frege is strictly stronger than every fixed-level $\mathrm{Res}(k)$.

For each integer $k \ge 1$, let $\mathrm{Res}(k)$ denote Krajíček's $k$-DNF resolution refutation system (whose lines are disjunctions of conjunctions of at most $k$ literals, with $\mathrm{Res}(1)$ equal to ordinary resolution).

**Theorem (Krajíček; Segerlind–Buss–Impagliazzo).**

1. *p-Simulation:* For every fixed $k \ge 1$, every $\mathrm{Res}(k)$ refutation $\pi$ of a CNF formula $F$ translates in deterministic polynomial time into a constant-depth Frege refutation $\pi'$ of $F$ of depth $O(1)$ (specifically depth $2$ in unbounded-fan-in DNF form) and size $O(k \cdot |\pi|)$.
2. *Strictness:* Because $\mathrm{Res}(k+1)$ is exponentially separated from $\mathrm{Res}(k)$ for every fixed $k \ge 1$ while $\mathrm{AC}^0$-Frege p-simulates $\mathrm{Res}(k+1)$ (and indeed every finite depth $d$), $\mathrm{AC}^0$-Frege is exponentially stronger than $\mathrm{Res}(k)$ for every fixed $k \ge 1$ (and in particular exponentially stronger than resolution $\mathrm{Res}(1)$).

**Proof sketch.** Each $k$-DNF line is already a depth-$2$ formula (a disjunction of bounded-fan-in-$k$ conjunctions). The $\mathrm{Res}(k)$ cut rule, $\wedge$-introduction rule, and weakening rule each expand into $O(k)$ standard constant-depth LK/Frege inferences, giving a linear-size depth-$2$ Frege simulation. Combining (1) with the exponential separation between $\mathrm{Res}(k)$ and $\mathrm{Res}(k+1)$ yields strictness.

## Depends on

- [k-DNF resolution Res(k)](../../bounded-depth-frege-and-resk/k-dnf-resolution-and-random-cnf/k-dnf-resolution.md)
- [Bounded-depth Frege proofs](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/bounded-depth-frege-proofs.md)
- [AC^0-Frege p-simulates general resolution](ac0-frege-p-simulates-resolution.md)
- [Res(k) lower bounds for random CNF](../../bounded-depth-frege-and-resk/k-dnf-resolution-and-random-cnf/res-k-lower-bounds-for-random-cnf.md)

## Proof depends on

- [k-DNF resolution Res(k)](../../bounded-depth-frege-and-resk/k-dnf-resolution-and-random-cnf/k-dnf-resolution.md)
- [Res(k) lower bounds for random CNF](../../bounded-depth-frege-and-resk/k-dnf-resolution-and-random-cnf/res-k-lower-bounds-for-random-cnf.md)

## Sources

- J. Krajíček, "On the weak pigeonhole principle", *Fundamenta Mathematicae* 170(1–2):123–140, 2001, [doi:10.4064/fm170-1-8](https://doi.org/10.4064/fm170-1-8) (Section 2: definition of $\mathrm{Res}(k)$ as a depth-$2$ fragment of bounded-depth Frege).
- N. Segerlind, S. R. Buss, and R. Impagliazzo, "A switching lemma for small restrictions and lower bounds for $k$-DNF resolution", *SIAM Journal on Computing* 33(5):1171–1200, 2004, [doi:10.1137/S0097539703428555](https://doi.org/10.1137/S0097539703428555) (Sections 1 and 5: $\mathrm{Res}(k)$ vs. $\mathrm{Res}(k+1)$ and bounded-depth Frege).
