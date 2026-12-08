# The classical propositional p-simulation hierarchy

Standard propositional proof systems form a partially ordered p-simulation hierarchy with strict exponential separations: $\mathrm{Tree\text{-}Res} <_p \mathrm{Res} <_p \{\mathrm{CP},\ \mathrm{PCR}(\mathbb{F}_2),\ \mathrm{AC}^0\text{-Frege}\}$, with $\mathrm{CP} \le_p \mathrm{TC}^0\text{-Frege}$ and $\mathrm{AC}^0\text{-Frege} <_p \mathrm{TC}^0\text{-Frege} \le_p \mathrm{Frege} \le_p \mathrm{EF}$.

Write $P \le_p Q$ when proof system $Q$ polynomially simulates $P$, and $P <_p Q$ when $Q$ p-simulates $P$ while $P$ does not p-simulate $Q$ (witnessed by an explicit superpolynomial or exponential proof-size separation).

**Theorem (Classical propositional proof-complexity hierarchy).** The following p-simulations and strict separations hold among the principal Cook–Reckhow propositional proof systems:

1. $\mathrm{Tree\text{-}Res} <_p \mathrm{Res}$ (exponential separation via pebbling / Ben-Sasson–Impagliazzo–Wigderson formulas).
2. $\mathrm{Res} <_p \mathrm{CP}$ (strict via $\mathrm{PHP}^{n+1}_n$: polynomial in $\mathrm{CP}$, exponential in $\mathrm{Res}$), and $\mathrm{Res} \le_p \mathrm{PCR}(\mathbb{F})$ for every field $\mathbb{F}$, strictly so over $\mathbb{F}_2$ ($\mathrm{Res} <_p \mathrm{PCR}(\mathbb{F}_2)$, witnessed by Tseitin contradictions on constant-degree expanders); moreover, $\mathrm{CP}$ and $\mathrm{PCR}(\mathbb{F})$ are incomparable over every field $\mathbb{F}$.
3. $\mathrm{Res} <_p \mathrm{AC}^0\text{-Frege}$ (strict via $\mathrm{Res}(2)$ separations, since $\mathrm{AC}^0$-Frege p-simulates $\mathrm{Res}(k)$ for every fixed $k \ge 1$), and $\mathrm{AC}^0\text{-Frege} <_p \mathrm{TC}^0\text{-Frege}$ (strict via $\mathrm{PHP}^{n+1}_n$).
4. $\mathrm{CP} \le_p \mathrm{TC}^0\text{-Frege} \le_p \mathrm{Frege} \le_p \mathrm{EF}$ (with $\mathrm{AC}^0\text{-Frege} <_p \mathrm{Frege}$ strictly via $\mathrm{PHP}^{n+1}_n$ and Tseitin contradictions).

Whether any of $\mathrm{TC}^0\text{-Frege} \le_p \mathrm{Frege}$ or $\mathrm{Frege} \le_p \mathrm{EF}$ is strict remains open.

**Proof sketch.** Assemble each link directly from the individual simulation and separation theorems: tree-vs-DAG resolution (Ben-Sasson–Impagliazzo–Wigderson), resolution-to-$\mathrm{CP}$/$\mathrm{PCR}$/$\mathrm{AC}^0$-Frege simulations, $\mathrm{CP}$ vs. $\mathrm{PCR}(\mathbb{F})$ incomparability (Razborov; Göös–Kamath–Robere–Sokolov), $\mathrm{CP} \le_p \mathrm{TC}^0\text{-Frege}$ (Buss–Clote), $\mathrm{AC}^0$-Frege vs. $\mathrm{TC}^0$-Frege / Frege via $\mathrm{PHP}^{n+1}_n$ (Pitassi–Beame–Impagliazzo; Krajíček–Pudlák–Woods; Buss), and $\mathrm{Frege} \le_p \mathrm{EF}$ (Cook–Reckhow).

## Depends on

- [Tree vs DAG Resolution Exponential Separation](../../resolution-separations-and-supercritical-tradeoffs/biw-tree-vs-dag.md)
- [AC^0-Frege p-simulates general resolution](ac0-frege-p-simulates-resolution.md)
- [AC^0-Frege p-simulates k-DNF resolution Res(k) for every fixed k](bounded-depth-frege-p-simulates-res-k.md)
- [TC^0-Frege and Frege p-simulate Cutting Planes](tc0-frege-p-simulates-cutting-planes.md)
- [Frege p-simulates and exponentially separates from AC^0-Frege](frege-p-simulates-ac0-frege.md)
- [Extended Frege p-simulates Frege](extended-frege-p-simulates-frege.md)
- [Incomparability of Cutting Planes and Polynomial Calculus with Resolution](pcr-and-cp-incomparability.md)

## Proof depends on

- [Tree vs DAG Resolution Exponential Separation](../../resolution-separations-and-supercritical-tradeoffs/biw-tree-vs-dag.md)
- [Polynomial-size TC^0-Frege proofs of the pigeonhole principle](tc0-frege-polynomial-proofs-of-pigeonhole.md)
- [Frege p-simulates and exponentially separates from AC^0-Frege](frege-p-simulates-ac0-frege.md)
- [Incomparability of Cutting Planes and Polynomial Calculus with Resolution](pcr-and-cp-incomparability.md)

## Sources

- J. Krajíček, *Proof Complexity*, Cambridge University Press, 2019, [doi:10.1017/9781108242066](https://doi.org/10.1017/9781108242066) (Part I–III: comparative hierarchy of propositional proof systems).
- S. R. Buss and J. Nordström, "Proof complexity and SAT solving", in *Handbook of Satisfiability* (2nd ed.), IOS Press, 2021, pp. 233–350, [doi:10.3233/FAIA200990](https://doi.org/10.3233/FAIA200990) (Section 7.2: overview of the propositional p-simulation hierarchy).
