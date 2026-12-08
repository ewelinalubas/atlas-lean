# Deletion stability bounds replacement stability

If an algorithm `$A$`, with full-sample fit `$A : Z^{n+1} \to H$` and shorter-sample fit `$B : Z^n \to H$` for `$n \in \mathbb N$`, has uniform (deletion) stability `$\beta \in \mathbb R$` with respect to a loss `$\ell : H \times Z \to \mathbb R$`, then for every ordered sample `$S \in Z^{n+1}$` of size `$m=n+1$`, every valid coordinate `$i \in \{0,\ldots,n\}$`, every replacement point `$z' \in Z$` and every test point `$z \in Z$`,
`$\lvert \ell(A_S, z) - \ell(A_{S^{i}}, z) \rvert \le 2\beta$`, where `$S^{i}$` is `$S$` with its `$i$`-th point replaced by `$z'$`.

Here `$Z$` and `$H$` are arbitrary types. Uniform deletion stability means that `$\lvert \ell(A_S,z)-\ell(B_{S\setminus i},z)\rvert\le\beta$` for every such sample, coordinate and test point. When `$n=0$`, deleting the single observation leaves the empty tuple.

## Expansion

Statement prerequisites:

- [Uniform stability implies high-probability generalization](uniform-stability-implies-high-probability-generalization.md)

## Sources

- O. Bousquet and A. Elisseeff, *Stability and generalization*, JMLR 2 (2002). Background reference.
