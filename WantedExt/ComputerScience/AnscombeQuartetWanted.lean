/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import Mathlib.Data.Fin.VecNotation
public import MathlibExt.Probability.Statistics.LinearModel.FittedProjection

/-! # Anscombe's quartet: nearly equal summaries, different geometry -/

@[expose] public section

namespace WantedExt.ComputerScience.AnscombeQuartet

noncomputable section

open scoped BigOperators

def commonX : Fin 11 → ℝ := ![10, 8, 13, 9, 11, 14, 6, 4, 12, 7, 5]

def x : Fin 4 → Fin 11 → ℝ :=
  ![commonX, commonX, commonX, ![8, 8, 8, 8, 8, 8, 8, 19, 8, 8, 8]]

def y : Fin 4 → Fin 11 → ℝ :=
  ![![8.04, 6.95, 7.58, 8.81, 8.33, 9.96, 7.24, 4.26, 10.84, 4.82, 5.68],
    ![9.14, 8.14, 8.74, 8.77, 9.26, 8.10, 6.13, 3.10, 9.13, 7.26, 4.74],
    ![7.46, 6.77, 12.74, 7.11, 7.81, 8.84, 6.08, 5.39, 8.15, 6.42, 5.73],
    ![6.58, 5.76, 7.71, 8.84, 8.47, 7.04, 5.25, 12.50, 5.56, 7.91, 6.89]]

def mean (z : Fin 11 → ℝ) : ℝ := (∑ i, z i) / 11

def centeredSum (u v : Fin 11 → ℝ) : ℝ :=
  ∑ i, (u i - mean u) * (v i - mean v)

/-- Unbiased sample variance, with denominator `11 - 1 = 10`. -/
def sampleVariance (z : Fin 11 → ℝ) : ℝ := centeredSum z z / 10

def slope (k : Fin 4) : ℝ := centeredSum (x k) (y k) / centeredSum (x k) (x k)

def intercept (k : Fin 4) : ℝ := mean (y k) - slope k * mean (x k)

def correlation (k : Fin 4) : ℝ :=
  centeredSum (x k) (y k) / Real.sqrt (centeredSum (x k) (x k) * centeredSum (y k) (y k))

def design (k : Fin 4) : Matrix (Fin 11) (Fin 2) ℝ := fun i => ![1, x k i]

def response (k : Fin 4) : EuclideanSpace ℝ (Fin 11) := WithLp.toLp 2 (y k)

def coefficients (k : Fin 4) : EuclideanSpace ℝ (Fin 2) :=
  WithLp.toLp 2 ![intercept k, slope k]

/-- The supplied least-squares prerequisite identifies minimizers with projected fitted values. -/
theorem coefficients_minimize_iff_projection (k : Fin 4) :
    (∀ γ, ‖response k - (design k).toEuclideanLin (coefficients k)‖ ≤
      ‖response k - (design k).toEuclideanLin γ‖) ↔
    (design k).toEuclideanLin (coefficients k) =
      (design k).toEuclideanLin.range.starProjection (response k) :=
  (MathlibExt.Probability.Statistics.LinearModel.least_squares_fitted_projection
    (design k) (response k)).1 (coefficients k)

def summaryBounds (k : Fin 4) : Prop :=
  mean (x k) = 9 ∧ sampleVariance (x k) = 11 ∧
  |mean (y k) - 7.5| ≤ 1 / 1000 ∧
  4.12 ≤ sampleVariance (y k) ∧ sampleVariance (y k) ≤ 4.13 ∧
  |Real.sqrt (sampleVariance (y k)) - 2.03| ≤ 1 / 500 ∧
  |slope k - 0.5| ≤ 3 / 10000 ∧ |intercept k - 3| ≤ 3 / 1000 ∧
  |correlation k - 0.816| ≤ 3 / 5000 ∧ |correlation k ^ 2 - 0.67| ≤ 1 / 250

def linearResidual (i : Fin 11) : ℝ := y 0 i - (3 + 0.5 * x 0 i)

def noisyLinearCloud : Prop :=
  (∀ i, |linearResidual i| ≤ 2) ∧
  (∃ i j, i ≠ j ∧ 1 ≤ linearResidual i ∧ 1 ≤ linearResidual j) ∧
  (∃ i j, i ≠ j ∧ linearResidual i ≤ -1 ∧ linearResidual j ≤ -1) ∧
  ¬ ∃ a b c : ℝ, ∀ i, |y 0 i - (a * x 0 i ^ 2 + b * x 0 i + c)| ≤ 1 / 2

def roundedConcaveParabola : Prop :=
  (-0.1267 : ℝ) < 0 ∧
  ∀ i, |y 1 i - (-0.1267 * x 1 i ^ 2 + 2.7808 * x 1 i - 5.9955)| ≤ 13 / 5000

def lineWithOutlier : Prop :=
  (∀ i : Fin 11, i ≠ 2 → |y 2 i - (4 + 0.345 * x 2 i)| ≤ 3 / 200) ∧
  x 2 2 = 13 ∧ y 2 2 = 12.74 ∧ |y 2 2 - (4 + 0.345 * x 2 2)| = 851 / 200

/-- Diagonal leverage for a simple regression with an intercept. -/
def leverage (k : Fin 4) (i : Fin 11) : ℝ :=
  1 / 11 + (x k i - mean (x k)) ^ 2 / centeredSum (x k) (x k)

def verticalCloudWithLeverage : Prop :=
  (∀ i : Fin 11, i ≠ 7 → x 3 i = 8 ∧ leverage 3 i = 1 / 10) ∧
  x 3 7 = 19 ∧ y 3 7 = 12.50 ∧ leverage 3 7 = 1

/-- Anscombe's four fixed eleven-point samples satisfy common numerical summary bounds while
their point clouds differ pairwise and exhibit four distinct geometric patterns. Indices
`0, 1, 2, 3` denote sets I–IV; observation indices are also zero-based. Decimal literals are
exact real numbers. Means divide by eleven, sample variances by ten, and correlation uses
the unnormalized centered sums. The stated OLS coefficients give projected fitted values;
`coefficients_minimize_iff_projection` reuses the proved least-squares prerequisite.

The bounds in `summaryBounds` make the sources' rounded summaries precise, without asserting
exact equality of the response statistics. The geometric predicates are explicit quantitative
surrogates chosen for the tabulated data, not coefficients or tolerances quoted by the sources:
I has residuals from `3 + 0.5x` bounded by two, at least two residuals of each sign with magnitude
at least one, and no quadratic uniformly within one half. II is within `0.0026` of the concave
quadratic `-0.1267x² + 2.7808x - 5.9955`. III is within `0.015` of `4 + 0.345x` except for
`(13, 12.74)`, whose residual magnitude is `4.255`. IV has ten points at `x = 8`, each with
leverage `0.1`, and `(19, 12.50)` with leverage one.

Sources: F. J. Anscombe, "Graphs in statistical analysis", *The American Statistician*
27(1):17–21 (1973), [doi:10.1080/00031305.1973.10478966][anscombe];
R Core Team, [`datasets::anscombe`, R 4.2.3][rdata]; L. D'Agostino McGowan,
[*quartets*, version 0.1.1][quartets], `anscombe_quartet`; L. J. Revell et al.,
"Graphs in phylogenetic comparative analysis: Anscombe's quartet revisited", *Methods in
Ecology and Evolution* 9(10):2145–2154 (2018), Introduction and Figure 1,
[doi:10.1111/2041-210X.13067][revell].

[anscombe]: https://doi.org/10.1080/00031305.1973.10478966
[rdata]: https://svn.r-project.org/R/tags/R-4-2-3/src/library/datasets/data/anscombe.R
[quartets]: https://cran.r-project.org/web/packages/quartets/quartets.pdf
[revell]: https://doi.org/10.1111/2041-210X.13067 -/
theorem_wanted anscombeQuartet :
  (∀ k : Fin 4, summaryBounds k ∧
    (design k).toEuclideanLin (coefficients k) =
      (design k).toEuclideanLin.range.starProjection (response k)) ∧
  (∀ k l : Fin 4, k ≠ l →
    Set.range (fun i => (x k i, y k i)) ≠ Set.range (fun i => (x l i, y l i))) ∧
  noisyLinearCloud ∧ roundedConcaveParabola ∧ lineWithOutlier ∧ verticalCloudWithLeverage

end

end WantedExt.ComputerScience.AnscombeQuartet
