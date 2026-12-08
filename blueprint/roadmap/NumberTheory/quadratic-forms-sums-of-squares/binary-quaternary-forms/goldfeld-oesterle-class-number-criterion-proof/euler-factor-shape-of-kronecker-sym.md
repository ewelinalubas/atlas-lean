# Local Euler factors at inert and ramified primes

Let `D` be a fundamental discriminant
and `χ_D(n) = (D/n)` the Kronecker symbol. Let `G(s) = ∑ g_n n^{-s}` converge absolutely for
`Re s > 3/2` and equal there the Euler product of Oesterlé's factors
`G_p(s) = (1 + α_p p^{-s})(1 + β_p p^{-s}) / ((1 + α'_p p^{-s})(1 + β'_p p^{-s}))` (`eulerFactor`).
Assume `|α_p|, |β_p|, |α'_p|, |β'_p| ≤ √p` (Oesterlé's condition (C2)) and
`|g_n n^{-1/2}| ≤ ∑_{kl = n} b_k b_l` (Oesterlé's condition (C1)). Let `p` be a prime at whose
powers `b` is proportional to `ν_D = |μ| ⋆ χ_D` (`AbsMoebiusKronecker.nu`):
`b(p^i) = b_1 ν_D(p^i)` for every `i`; this hypothesis is not proved here for the reduced-form
coefficients. Then for `Re s > 1/2`:
* if `p` is inert in `K = ℚ(√D)` (`χ_D(p) = -1`), then `G_p(s) = 1`;
* if `p` is ramified in `K` (`χ_D(p) = 0`), then there are `u` and `v`, each one of `α_p`, `β_p` or
  `0` (so `|u|, |v| ≤ √p`), with `G_p(s) = (1 + u p^{-s})(1 + v p^{-s})` for every `s` with
  `Re s > 1/2`.

## Sources

- J. Oesterlé, *Nombres de classes des corps quadratiques imaginaires*, Séminaire Bourbaki exposé 631, Astérisque 121–122 (1985), 309–323, §3, conditions (C1) and (C2) (p. 314), as used in §3.5 (pp. 318–319).
