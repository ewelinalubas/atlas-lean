# Superpolynomial Frege, TC^0-Frege, and Extended Frege lower-bound frontier

Open frontier: proving any superpolynomial proof-size lower bound for $\mathrm{AC}^0[p]$-Frege, $\mathrm{TC}^0$-Frege, Frege, or Extended Frege, or separating Frege from Extended Frege.

This frontier umbrella collects the major open lower-bound and separation problems at the top of the classical propositional proof-complexity hierarchy:

1. **Lower bounds for $\mathrm{AC}^0[p]$-Frege, $\mathrm{TC}^0$-Frege, Frege, and $EF$:** No superpolynomial proof-size lower bound is currently known for any explicit family of tautologies in $\mathrm{AC}^0[p]$-Frege (for prime $p$), $\mathrm{TC}^0$-Frege, unrestricted Frege, or Extended Frege.
2. **Frege versus Extended Frege ($\mathcal{F} \stackrel{?}{<_p} EF$):** It is open whether Extended Frege is strictly stronger than Frege; by Krajíček–Pudlák (1989), Frege p-simulates $EF$ if and only if Frege proves the propositional reflection tautologies $\mathrm{RFN}(EF)_n$ in polynomial size (and in particular, provability of $\mathrm{RFN}(EF)$ in $VNC^1$ would suffice for Frege to p-simulate $EF$; Cook–Nguyen, Chapter X).
3. **Feasible interpolation and cryptographic barriers:** Under standard cryptographic assumptions (such as the hardness of factoring or RSA), neither $\mathrm{TC}^0$-Frege, Frege, nor Extended Frege admits feasible interpolation (Bonet–Pitassi–Raz 2000; Krajíček–Pudlák 1998), blocking feasible-interpolation lower-bound techniques above Cutting Planes.

## Expansion

Expand this frontier umbrella into concrete settled sub-theorems as they are added:

1. Conditional failure of feasible interpolation for $\mathrm{TC}^0$-Frege, Frege, and $EF$ under cryptographic assumptions (Krajíček–Pudlák 1998, *Information and Computation* 140(1); Bonet–Pitassi–Raz 2000, *SIAM J. Comput.* 29(6)).
2. Reflection-principle characterization: Frege p-simulates $EF$ if and only if Frege proves the propositional reflection tautologies $\mathrm{RFN}(EF)_n$ in polynomial size (Krajíček–Pudlák 1989, *JSL* 54(3)), with $VNC^1 \vdash \mathrm{RFN}(EF)$ sufficient (Cook–Nguyen 2010, Chapter X, Sections X.2–X.3).
3. Candidate hard tautologies for Frege and $EF$: Alekhnovich–Ben-Sasson–Razborov–Wigderson (2004, *SIAM J. Comput.* 34(1)) pseudorandom generator tautologies and Krajíček's proof-complexity generators.

## Depends on

- [The classical propositional p-simulation hierarchy](propositional-p-simulation-hierarchy.md)
- [Extended Frege p-simulates Frege](extended-frege-p-simulates-frege.md)
- [Reflection principle of a propositional proof system](../../extended-frege-and-bounded-arithmetic/optimal-proof-systems-and-incompleteness/reflection-principle-of-a-proof-system.md)

## Proof depends on

- [The classical propositional p-simulation hierarchy](propositional-p-simulation-hierarchy.md)

## Sources

- M. L. Bonet, T. Pitassi, and R. Raz, "On interpolation and automatization for Frege systems", *SIAM Journal on Computing* 29(6):1939–1967, 2000, [doi:10.1137/S0097539798353230](https://doi.org/10.1137/S0097539798353230) (failure of feasible interpolation for $\mathrm{TC}^0$-Frege and Frege under Blum-integer factoring hardness).
- M. Alekhnovich, E. Ben-Sasson, A. A. Razborov, and A. Wigderson, "Pseudorandom generators in propositional proof complexity", *SIAM Journal on Computing* 34(1):67–88, 2004, [doi:10.1137/S0097539701389944](https://doi.org/10.1137/S0097539701389944) (candidate hard tautologies for strong proof systems).
- S. Cook and P. Nguyen, *Logical Foundations of Proof Complexity*, Cambridge University Press, 2010, [doi:10.1017/CBO9780511676277](https://doi.org/10.1017/CBO9780511676277) (Chapter X, Sections X.2–X.3: reflection principles for Frege and $EF$).
