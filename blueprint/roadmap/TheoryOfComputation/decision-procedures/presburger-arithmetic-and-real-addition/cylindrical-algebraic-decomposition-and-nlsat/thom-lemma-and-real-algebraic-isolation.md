# Thom's lemma and real algebraic root encoding

For any univariate polynomial $f \in \mathbb{R}[x]$ of degree $d \ge 1$, every realizable sign assignment to $f$ and all its derivatives $f', \dots, f^{(d)}$ cuts out either a single point or an open interval in $\mathbb{R}$, uniquely encoding every real root of $f$.

Let $f \in \mathbb{R}[x]$ be a nonconstant real univariate polynomial of degree $d \ge 1$, and let $\mathrm{Der}(f) = (f, f', f'', \dots, f^{(d)})$ be its sequence of derivatives. A *sign condition* on $\mathrm{Der}(f)$ is a tuple $\sigma = (\sigma_0, \sigma_1, \dots, \sigma_d) \in \{-1, 0, +1\}^{d+1}$; its realization set is

$$
R(f, \sigma) := \bigl\{x \in \mathbb{R} : \mathrm{sgn}(f^{(k)}(x)) = \sigma_k \text{ for all } 0 \le k \le d\bigr\}.
$$

**Lemma (Thom's Lemma).**

1. For every sign condition $\sigma \in \{-1, 0, +1\}^{d+1}$, the set $R(f, \sigma)$ is either empty, a single point, or an open interval in $\mathbb{R}$.
2. In particular, if $\sigma_0 = 0$, then $R(f, \sigma)$ contains at most one real root of $f$; hence distinct real roots of $f$ have distinct derivative sign sequences (*Thom encodings*), and the real order between two roots is determined directly from their Thom encodings.

**Proof.** Induction on $d = \deg(f)$. For $d = 1$, $f'$ is a nonzero constant so $f$ is strictly monotone and the claim is immediate. For $d \ge 2$, let $\sigma' = (\sigma_1, \dots, \sigma_d)$ be the tail sign condition on $\mathrm{Der}(f')$. By the inductive hypothesis, $I := R(f', \sigma')$ is empty, a singleton, or an open interval. If $I$ is empty or a singleton, so is $R(f, \sigma) \subseteq I$. If $I$ is an open interval, then $f'$ has constant sign $\sigma_1$ on $I$: if $\sigma_1 = 0$, $f$ is constant on $I$ so $R(f, \sigma)$ is either $\emptyset$ or $I$; if $\sigma_1 \ne 0$, $f$ is strictly monotone on $I$, so $f(x) = 0$ has at most one solution in $I$ and each inequality $f(x) > 0$ or $f(x) < 0$ cuts out an open subinterval of $I$.

## Depends on

- [Semialgebraic set](../../../../Logic/model-theory/wilkie-s-conjecture/is-semialgebraic.md)

## Proof depends on

- [Semialgebraic set](../../../../Logic/model-theory/wilkie-s-conjecture/is-semialgebraic.md)

## Sources

- M. Coste and M.-F. Roy, "Thom's lemma, the coding of real algebraic numbers and the computation of the topology of semi-algebraic sets", *Journal of Symbolic Computation* 5(1–2):121–129, 1988, [doi:10.1016/S0747-7171(88)80008-7](https://doi.org/10.1016/S0747-7171(88)80008-7) (Proposition 1.1 and Section 2: Thom's lemma and real algebraic encodings).
- S. Basu, R. Pollack, and M.-F. Roy, *Algorithms in Real Algebraic Geometry* (2nd ed.), Springer, 2006, [doi:10.1007/3-540-33099-2](https://doi.org/10.1007/3-540-33099-2) (Chapter 2, Proposition 2.27: Thom's lemma).
