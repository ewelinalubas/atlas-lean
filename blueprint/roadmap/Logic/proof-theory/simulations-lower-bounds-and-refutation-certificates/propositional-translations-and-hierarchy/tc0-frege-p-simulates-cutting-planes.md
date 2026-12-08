# TC^0-Frege and Frege p-simulate Cutting Planes

Both $\mathrm{TC}^0$-Frege (constant-depth threshold logic) and unrestricted Frege polynomially simulate Cutting Planes with arbitrary binary-encoded integer coefficients, placing Cutting Planes at or below $\mathrm{TC}^0$-Frege and Frege in the p-simulation order.

Let $\mathrm{CP}$ denote the Cutting Planes proof system (with integer linear inequalities $\sum_i a_i x_i \ge b$ where coefficients $a_i, b \in \mathbb{Z}$ are encoded in binary, and rules of positive integer linear combination and Chvátal–Gomory division with rounding).

**Theorem (Goerdt; Buss–Clote).**

1. *Frege p-simulates Cutting Planes (Goerdt 1991):* Every Cutting Planes refutation $\pi$ of a CNF formula $F$ (with binary-encoded integer coefficients) translates in polynomial time into an unrestricted Frege refutation of $F$ of size polynomial in $|\pi|$ (where $|\pi|$ is the bit-length of $\pi$).
2. *$\mathrm{TC}^0$-Frege p-simulates Cutting Planes (Buss–Clote 1996):* Moreover, the translation can be carried out in constant-depth threshold logic ($\mathrm{TC}^0$-Frege, equivalently bounded-depth $\mathrm{PTK}$): every Cutting Planes refutation $\pi$ translates in polynomial time into a constant-depth $\mathrm{TC}^0$-Frege refutation of size polynomial in $|\pi|$.

**Proof sketch.** Each integer linear inequality $\sum_{i=1}^n a_i x_i \ge b$ is represented by a constant-depth threshold formula (or $O(\log |\pi|)$-depth Frege formula via carry-save addition) computing the binary sum of the signed terms $a_i x_i$ and comparing with $b$. Because iterated binary integer addition, scalar multiplication, and integer division by a positive integer $c$ are all computable in uniform $\mathrm{TC}^0$ with associative/monotone algebraic laws provable in polynomial-size constant-depth $\mathrm{TC}^0$-Frege (equivalently inside $VTC^0$), each addition and division-rounding rule of $\mathrm{CP}$ translates into a polynomial-size constant-depth $\mathrm{TC}^0$-Frege derivation.

## Depends on

- [TC^0-Frege (threshold logic)](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/tc0-frege-systems.md)
- [Frege proof systems](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/frege-system.md)
- [Cutting planes equals facelike stabbing planes](../../resolution-tradeoffs-lifting-and-qbf/lifting-and-branch-and-cut/cutting-planes-equal-facelike-stabbing-planes.md)
- [Cook–Reckhow propositional proof systems](../../../propositional-logic/propositional-proof-complexity/cookreckhow-propositional-proof-systems.md)
- [Polynomial-time translation of proofs](../../../propositional-logic/propositional-proof-complexity/polynomial-time-translation-of-proofs.md)

## Proof depends on

- [TC^0-Frege (threshold logic)](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/tc0-frege-systems.md)
- [Frege proof systems](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/frege-system.md)

## Sources

- A. Goerdt, "Cutting plane versus Frege proof systems", in *CSL 1990*, LNCS 533, Springer, 1991, pp. 174–194, [doi:10.1007/3-540-54487-9_59](https://doi.org/10.1007/3-540-54487-9_59) (Theorem: Frege p-simulates Cutting Planes with binary integer coefficients).
- S. R. Buss and P. Clote, "Cutting planes, connectivity, and threshold logic", *Archive for Mathematical Logic* 35(1):33–62, 1996, [doi:10.1007/BF01845704](https://doi.org/10.1007/BF01845704) (Section 5: constant-depth $\mathrm{TC}^0$-Frege p-simulates Cutting Planes).
- S. Cook and P. Nguyen, *Logical Foundations of Proof Complexity*, Cambridge University Press, 2010, [doi:10.1017/CBO9780511676277](https://doi.org/10.1017/CBO9780511676277) (Chapter X, Section X.4: $\mathrm{PTK}$ / $\mathrm{TC}^0$-Frege and $VTC^0$).
