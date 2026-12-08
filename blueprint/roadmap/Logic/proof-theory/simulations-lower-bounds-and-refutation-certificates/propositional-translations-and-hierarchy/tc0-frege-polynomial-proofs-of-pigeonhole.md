# Polynomial-size TC^0-Frege proofs of the pigeonhole principle

Constant-depth threshold logic ($\mathrm{TC}^0$-Frege) proves the propositional pigeonhole principle $\mathrm{PHP}^{n+1}_n$ in polynomial size, exponentially separating $\mathrm{TC}^0$-Frege from $\mathrm{AC}^0$-Frege.

Let $\mathrm{PHP}^{n+1}_n$ be the propositional pigeonhole principle tautology on $(n+1) n$ variables $p_{i,j}$ ($1 \le i \le n+1$, $1 \le j \le n$).

**Theorem (Maciel–Pitassi; Buss–Clote; Cook–Nguyen).**

1. *Polynomial-size upper bound:* There exists a constant depth $d_0 \ge 1$ such that for all $n \ge 1$, $\mathrm{PHP}^{n+1}_n$ has a depth-$d_0$ $\mathrm{TC}^0$-Frege proof of size polynomial in $n$ (explicitly constructible in polynomial time).
2. *Exponential separation:* Combining (1) with the $\exp(n^{\Omega(5^{-d})})$ bounded-depth Frege lower bound proves that $\mathrm{TC}^0$-Frege is exponentially stronger than $\mathrm{AC}^0$-Frege.

**Proof sketch.** Either translate the short Counting/Cutting-Planes refutation of $\mathrm{PHP}^{n+1}_n$ (summing the $n+1$ pigeon inequalities $\sum_j p_{i,j} \ge 1$ and the $n$ hole inequalities $\sum_i p_{i,j} \le 1$ to obtain $n + 1 \le n$) via the Buss–Clote $\mathrm{TC}^0$-Frege simulation of Cutting Planes, or translate the $VTC^0$ proof of $\mathrm{PHP}$ directly using the Cook–Nguyen propositional translation into bounded-depth $\mathrm{PTK}$ ($\mathrm{TC}^0$-Frege).

## Depends on

- [TC^0-Frege (threshold logic)](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/tc0-frege-systems.md)
- [TC^0-Frege and Frege p-simulate Cutting Planes](tc0-frege-p-simulates-cutting-planes.md)
- [PHP switching lemma and k-evaluations for bounded-depth Frege](php-switching-lemma-and-k-evaluations.md)

## Proof depends on

- [TC^0-Frege and Frege p-simulate Cutting Planes](tc0-frege-p-simulates-cutting-planes.md)
- [PHP switching lemma and k-evaluations for bounded-depth Frege](php-switching-lemma-and-k-evaluations.md)

## Sources

- S. R. Buss and P. Clote, "Cutting planes, connectivity, and threshold logic", *Archive for Mathematical Logic* 35(1):33–62, 1996, [doi:10.1007/BF01845704](https://doi.org/10.1007/BF01845704) (Section 5: polynomial-size $\mathrm{TC}^0$-Frege proofs of $\mathrm{PHP}^{n+1}_n$ via Cutting Planes simulation).
- A. Maciel and T. Pitassi, "Towards lower bounds for bounded-depth Frege proofs with modular connectives", in *Proof Complexity and Feasible Arithmetics*, DIMACS 39, AMS, 1998, pp. 195–227, [doi:10.1090/dimacs/039/13](https://doi.org/10.1090/dimacs/039/13) (Section 2: threshold-Frege proofs of counting principles and $\mathrm{PHP}$).
- S. Cook and P. Nguyen, *Logical Foundations of Proof Complexity*, Cambridge University Press, 2010, [doi:10.1017/CBO9780511676277](https://doi.org/10.1017/CBO9780511676277) (Chapter IX, Section IX.3.5 and Chapter X, Section X.4: $\mathrm{PHP}$ in $VTC^0$ and bounded-depth $\mathrm{PTK}$).
