/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import MathlibExt.Probability.FiniteProbability
public import MathlibExt.Probability.MedianOfMeans

/-!
# Univariate median-of-means estimator

The median-of-means estimator partitions `n` real samples into `k` disjoint blocks of size
`m = ⌊n / k⌋`, averages each block, and outputs the sample median of the `k` block means,
with no knowledge of the variance. The leftover `n - k * m` samples are discarded.

* `blockSize`: the block size `m = ⌊n / k⌋`.
* `blockMean`: the `j`-th block mean, the canonical sample mean over block `j`.
* `medianOfMeans`: the univariate median-of-means estimator.
-/

@[expose] public section

namespace MathlibExt.Probability.MedianOfMeans

/-- **Block size.** The number `m = ⌊n / k⌋` of samples per block (`Nat` division), for `n`
observations in `k` blocks. Under the estimator's hypotheses (`1 ≤ k ≤ n`) we have `m ≥ 1`. -/
def blockSize (n k : ℕ) : ℕ := n / k

/-- **Block mean.** The empirical mean of block `j : Fin k`: the canonical sample mean
`FiniteProbability.sampleMean` of the `m = blockSize n k` values `X (j * m + t)` for
`t : Fin m`, where `X 0, …, X (n - 1)` are the `n` observations (0-indexed). This is the
page's `X̄_j = (1 / m) ∑_{i ∈ B_j} X_i` with `B_j = {(j - 1) * m + 1, …, j * m}` (1-indexed);
indices at or above `k * m` are never read, so the leftover `n - k * m` samples are
discarded. -/
noncomputable def blockMean (n k : ℕ) (X : ℕ → ℝ) (j : Fin k) : ℝ :=
  FiniteProbability.sampleMean
    (fun t : Fin (blockSize n k) => X (j.val * blockSize n k + t.val))

/-- **Univariate median-of-means estimator.** For `n ≥ 1` observations `X 0, …, X (n - 1)`
and `1 ≤ k ≤ n` blocks of size `m = ⌊n / k⌋ ≥ 1`, the estimator
`μ̂_MoM(X_1, …, X_n; k) = med(X̄_1, …, X̄_k)` is the sample median (`sampleMedian`, i.e.
`med(y_1, …, y_k) = inf{y_j : k < 2 * #{i : y_i ≤ y_j}}`) of the `k` block means, computed
with no knowledge of the variance.

Sources: A. S. Nemirovski and D. B. Yudin, *Problem Complexity and Method Efficiency in
Optimization*, Wiley-Interscience (1983), Chapter 6; M. R. Jerrum, L. G. Valiant and
V. V. Vazirani, *Random generation of combinatorial structures from a uniform distribution*,
Theoretical Computer Science 43 (1986), 169–188, Lemma 6.1,
https://doi.org/10.1016/0304-3975(86)90174-X; G. Lugosi and S. Mendelson, *Mean estimation
and regression under heavy-tailed distributions: a survey*, Foundations of Computational
Mathematics 19(5) (2019), 1145–1190, Section 2.1,
https://doi.org/10.1007/s10208-019-09427-x. -/
public def_wanted medianOfMeans (n k : ℕ) (X : ℕ → ℝ) (hn : 1 ≤ n) (hk : 1 ≤ k)
    (hkn : k ≤ n) (hm : 1 ≤ blockSize n k) :
    { μ : ℝ // μ = sampleMedian (fun j : Fin k => blockMean n k X j) }

end MathlibExt.Probability.MedianOfMeans
