# Label Cover (projection games)

A _Label Cover_ instance consists of a bipartite multigraph with finite left vertex set `$U$`, finite right vertex set `$W$` and nonempty finite edge set `$E$`, finite nonempty label sets `$\beta$` (left) and `$\gamma$` (right), and for each edge `$e = (u, w)$` a projection `$\pi_e : \beta \to \gamma$`. Distinct edges may have identical endpoints and different projections. A labelling `$\ell : U \to \beta$`, `$r : W \to \gamma$` satisfies `$e$` when `$\pi_e(\ell(u)) = r(w)$`. The value of the instance is the maximum over labellings of the fraction of satisfied edges. This fraction is the number of satisfied edges divided by `$|E|$`, counting parallel edges separately. For `$0 < s < c \le 1$`, `$\mathrm{GapLabelCover}_{\beta, \gamma}(c, s)$` is the promise problem of distinguishing value at least `$c$` from value at most `$s$`. Label Cover is the projection case of a two-prover game in which the referee picks a uniform edge. For a sampled edge `$e = (u, w)$`, its point-mass question law gives `$u$` to the left prover and `$w$` to the right prover, and its verifier checks `$\pi_e(\ell(u)) = r(w)$`. One common pair of local answer functions is used across all sampled edges. The score is the acceptance probability of this experiment, equivalently the uniform average of the edge games' success probabilities, and the value maximizes this average over labellings.

## Expansion

Statement prerequisites:

- [Two-prover one-round game and its value](two-prover-one-round-game.md)
- [2CSP instances](../dinur-s-gap-amplification/cspinstance.md)

## Sources

- S. Arora and B. Barak, "Computational Complexity: A Modern Approach", Cambridge University Press, 2009.
- J. Håstad, "Some Optimal Inapproximability Results", Journal of the ACM 48(4), 2001.
