# Exponential depth hierarchy inside bounded-depth Frege

For every fixed constant depth $d \ge 1$, depth-$(d+1)$ Frege is superpolynomially (indeed exponentially) stronger than depth-$d$ Frege: there exist families of depth-$d$ tautologies with quasipolynomial $\exp(O((\log n)^2))$ depth-$(d+1)$ proofs that require $\exp(n^{\Omega(1)})$ size at depth $d$.

For each integer $d \ge 1$, let $\mathcal{F}_d$ denote the Frege proof system restricted to formulas of unbounded-fan-in depth at most $d$ (over $\{\neg, \bigvee, \bigwedge\}$).

**Theorem (Krajíček; Impagliazzo–Krajíček).** For every fixed integer $d \ge 1$:

1. *Krajíček's depth-$(d+1)$ vs. depth-$d$ separation (1994):* There exists an explicit family of depth-$d$ tautologies $\{\tau_{d,n}\}_{n \ge 1}$ (constructed from depth-$d$ weak pigeonhole / Sipser-type encodings of bounded-depth circuit separation) such that:
   - $\tau_{d,n}$ admits depth-$(d+1)$ Frege proofs of quasipolynomial size $\exp(O((\log n)^2))$; whereas
   - every depth-$d$ Frege proof of $\tau_{d,n}$ requires exponential size $\exp(n^{\Omega(1)})$ (in particular, $\mathcal{F}_d$ cannot p-simulate $\mathcal{F}_{d+1}$).
2. *Uniform superpolynomial depth separation (Impagliazzo–Krajíček 2002):* Impagliazzo and Krajíček further established a uniform superpolynomial $n^{(\log n)^{\varepsilon}}$ separation between depth-$(d-1)$ and depth-$d$ Frege for low-depth tautologies (with polynomial-size depth-$d$ proofs).

**Proof sketch.** Krajíček constructs depth-$d$ tautologies asserting a weak-PHP / counting-like failure on depth-$d$ alternating circuits so that a single extra alternation layer (depth $d+1$) compresses the inductive witness into size $\exp(O((\log n)^2))$ (using $O(\log n)$-step binary splitting over depth-$d$ formulas), while Håstad's switching lemma (applied $d$ times) collapses any subexponential depth-$d$ proof into a small decision tree that admits a falsifying partial assignment.

## Depends on

- [Bounded-depth Frege proofs](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/bounded-depth-frege-proofs.md)
- [PHP switching lemma and k-evaluations for bounded-depth Frege](php-switching-lemma-and-k-evaluations.md)

## Proof depends on

- [PHP switching lemma and k-evaluations for bounded-depth Frege](php-switching-lemma-and-k-evaluations.md)

## Sources

- J. Krajíček, "Lower bounds to the size of constant-depth propositional proofs", *Journal of Symbolic Logic* 59(1):73–86, 1994, [doi:10.2307/2275250](https://doi.org/10.2307/2275250) (Theorem 4.1: depth-$(d+1)$ Frege proofs of size $\exp(O((\log n)^2))$ vs. $\exp(n^{\Omega(1)})$ lower bound at depth $d$).
- R. Impagliazzo and J. Krajíček, "A note on conservativity relations among bounded arithmetic theories", *Mathematical Logic Quarterly* 48(3):375–377, 2002 (uniform superpolynomial separation between consecutive constant-depth Frege levels).
