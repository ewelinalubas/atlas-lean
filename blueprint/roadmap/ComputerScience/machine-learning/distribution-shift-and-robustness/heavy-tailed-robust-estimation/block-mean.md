# Block mean

The empirical mean of block `j : Fin k`: the canonical sample mean
`FiniteProbability.sampleMean` of the `m = blockSize n k` values `X (j * m + t)` for
`t : Fin m`, where `X 0, …, X (n - 1)` are the `n` observations (0-indexed). This is the
page's `X̄_j = (1 / m) ∑_{i ∈ B_j} X_i` with `B_j = {(j - 1) * m + 1, …, j * m}` (1-indexed);
indices at or above `k * m` are never read, so the leftover `n - k * m` samples are
discarded.
