# Frege p-simulates and exponentially separates from AC^0-Frege

Unrestricted Frege p-simulates both $\mathrm{AC}^0$-Frege and $\mathrm{TC}^0$-Frege, and is exponentially stronger than $\mathrm{AC}^0$-Frege as witnessed by the propositional pigeonhole principle $\mathrm{PHP}^{n+1}_n$.

Let $\mathcal{F}$ denote a standard (unrestricted-depth) Frege proof system over a complete finite binary connective basis, and let $\mathrm{AC}^0$-Frege denote bounded-depth Frege over $\{\neg, \bigvee, \bigwedge\}$.

**Theorem (Buss; Ajtai; Pitassi–Beame–Impagliazzo; Krajíček–Pudlák–Woods).**

1. *p-Simulation:* Unrestricted Frege p-simulates $\mathrm{AC}^0$-Frege (expanding each unbounded-fan-in gate $\bigvee_{i=1}^m \varphi_i$ or $\bigwedge_{i=1}^m \varphi_i$ into a balanced binary tree of depth $\lceil \log_2 m \rceil$ with linear size overhead) and also p-simulates $\mathrm{TC}^0$-Frege (replacing threshold gates by $O(\log m)$-depth binary carry-save counting formulas).
2. *Exponential separation from $\mathrm{AC}^0$-Frege:* Unrestricted Frege is exponentially stronger than $\mathrm{AC}^0$-Frege: the propositional pigeonhole principle $\mathrm{PHP}^{n+1}_n$ admits polynomial-size Frege proofs (Buss 1987), whereas every depth-$d$ Frege proof of $\mathrm{PHP}^{n+1}_n$ requires size $\exp(n^{\Omega(5^{-d})})$ (Pitassi–Beame–Impagliazzo 1993; Krajíček–Pudlák–Woods 1995).

**Proof sketch.** Part (1) replaces unbounded-fan-in connectives by balanced binary trees (or $\mathrm{NC}^1$ counting formulas for threshold gates) and simulates each inference rule in polynomial size. Part (2) combines Buss's polynomial-size Frege proofs of $\mathrm{PHP}^{n+1}_n$ with the exponential bounded-depth Frege lower bound for $\mathrm{PHP}^{n+1}_n$.

## Depends on

- [Frege proof systems](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/frege-system.md)
- [Bounded-depth Frege proofs](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/bounded-depth-frege-proofs.md)
- [TC^0-Frege (threshold logic)](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/tc0-frege-systems.md)
- [Polynomial-size Frege proofs of the pigeonhole principle](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/polynomial-size-frege-proofs-of-the-pigeonhole-principle.md)

## Proof depends on

- [Polynomial-size Frege proofs of the pigeonhole principle](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/polynomial-size-frege-proofs-of-the-pigeonhole-principle.md)
- [PHP switching lemma and k-evaluations for bounded-depth Frege](php-switching-lemma-and-k-evaluations.md)

## Sources

- S. R. Buss, "Polynomial size proofs of the propositional pigeonhole principle", *Journal of Symbolic Logic* 52(4):916–927, 1987, [doi:10.2307/2273826](https://doi.org/10.2307/2273826) (polynomial-size Frege proofs of $\mathrm{PHP}^{n+1}_n$).
- T. Pitassi, P. Beame, and R. Impagliazzo, "Exponential lower bounds for the pigeonhole principle", *Computational Complexity* 3(2):97–140, 1993, [doi:10.1007/BF01200117](https://doi.org/10.1007/BF01200117) (exponential lower bound for bounded-depth Frege on $\mathrm{PHP}^{n+1}_n$).
- J. Krajíček, P. Pudlák, and A. Woods, "An exponential lower bound to the size of bounded depth Frege proofs of the pigeonhole principle", *Random Structures and Algorithms* 7(1):15–39, 1995, [doi:10.1002/rsa.3240070103](https://doi.org/10.1002/rsa.3240070103) (exponential separation of Frege from bounded-depth Frege).
- S. Cook and P. Nguyen, *Logical Foundations of Proof Complexity*, Cambridge University Press, 2010, [doi:10.1017/CBO9780511676277](https://doi.org/10.1017/CBO9780511676277) (Chapter X, Section X.3–X.4: Frege p-simulates $\mathrm{TC}^0$-Frege).
