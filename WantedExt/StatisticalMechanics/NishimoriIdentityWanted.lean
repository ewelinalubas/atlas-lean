/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import Mathlib.Analysis.InnerProductSpace.Defs
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.MeasureTheory.Constructions.Pi
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.MeasureTheory.Function.LpSeminorm.Defs
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
public import Mathlib.Probability.Kernel.Composition.MeasureCompProd
public import Mathlib.Probability.Kernel.CondDistrib
public import MathlibExt.MeasureTheory.Function.ConditionalExpectation.BestPredictor
public import MathlibExt.Probability.RegularConditionalDistribution

/-! # Nishimori identity for Bayes-optimal planted inference -/

@[expose] public section

open MeasureTheory ProbabilityTheory
open scoped ProbabilityTheory RealInnerProductSpace

namespace WantedExt.StatisticalMechanics

/-- **Nishimori identity for Bayes-optimal planted inference.** In a well-specified Bayesian
model, the planted ground truth is conditionally exchangeable with independent posterior
replicas, forcing exact replica-to-signal overlap symmetry.

Let `X` and `Y` be standard Borel spaces, `μX` a prior probability measure on `X`, and `κY` a
Markov kernel from `X` to `Y`, so `(X*, Y) ~ μX ⊗ₘ κY`. Let `κX` be a regular conditional
distribution (the exact Bayes posterior) of `X*` given `Y`, in the sense of
`ProbabilityTheory.IsRegularConditionalDistribution`. Conditionally on `Y`, posterior replicas
are drawn i.i.d. from `κX Y`, independently of `X*` given `Y`; replica expectations `⟨·⟩` are
integrals against finite products `MeasureTheory.Measure.pi` of the posterior, and `X^{k+1}`
is encoded as `X × (Fin k → X)`.

1. For every `k ≥ 1` and every measurable test function `g : Y × X^{k+1} → ℝ`, the planted
expectation `E[⟨g(Y, X*, X¹, …, Xᵏ)⟩]` equals the replica expectation
`E[⟨g(Y, X^{k+1}, X¹, …, Xᵏ)⟩]`, both as Bochner integrals when `g` is bounded and as lower
Lebesgue integrals when `g` is nonnegative.
2. For any square-integrable feature map `φ : X → ℝᵈ` with posterior mean
`φ̂(Y) := E[φ(X*) | Y] = ⟨φ(X¹)⟩` (here the posterior Bochner integral), the `k = 1` case gives
`E[⟨φ(X*), φ(X¹)⟩] = E[⟨φ(X¹), φ(X²)⟩] = E[‖φ̂(Y)‖²]` and
`MMSE(φ(X*) | Y) := E[‖φ(X*) - φ̂(Y)‖²] = E[‖φ(X*)‖²] - E[⟨φ(X¹), φ(X²)⟩]`.

Sources for part 1: H. Nishimori, _Statistical Physics of Spin Glasses and Information
Processing: An Introduction_, Oxford University Press, 2001, Chapter 4,
https://doi.org/10.1093/acprof:oso/9780198509417.001.0001; M. Lelarge and L. Miolane,
"Fundamental limits of symmetric low-rank matrix estimation", _Probability Theory and Related
Fields_ 173 (2019), 859–929, Proposition 16, https://doi.org/10.1007/s00440-018-0845-x.
Part 2 is derived here from part 1 with `k = 1`. -/
theorem_wanted nishimori_identity
    {X Y : Type*} [MeasurableSpace X] [StandardBorelSpace X]
    [MeasurableSpace Y] [StandardBorelSpace Y]
    (μX : Measure X) [IsProbabilityMeasure μX]
    (κY : Kernel X Y) [IsMarkovKernel κY]
    (κX : Kernel Y X)
    (hκX : ProbabilityTheory.IsRegularConditionalDistribution κX Prod.fst Prod.snd
      (μX ⊗ₘ κY)) :
    (∀ (k : ℕ), 1 ≤ k →
      ∀ (g : Y × X × (Fin k → X) → ℝ), Measurable g →
        (((∃ C, ∀ y, |g y| ≤ C) →
          (∫ p, (∫ r, g (p.2, p.1, r)
            ∂(MeasureTheory.Measure.pi fun _ : Fin k => κX p.2)) ∂(μX ⊗ₘ κY))
          = ∫ p, (∫ r, g (p.2, r 0, fun i => r i.succ)
            ∂(MeasureTheory.Measure.pi fun _ : Fin (k + 1) => κX p.2)) ∂(μX ⊗ₘ κY))
        ∧ ((∀ y, 0 ≤ g y) →
          (∫⁻ p, (∫⁻ r, ENNReal.ofReal (g (p.2, p.1, r))
            ∂(MeasureTheory.Measure.pi fun _ : Fin k => κX p.2)) ∂(μX ⊗ₘ κY))
          = ∫⁻ p, (∫⁻ r, ENNReal.ofReal (g (p.2, r 0, fun i => r i.succ))
            ∂(MeasureTheory.Measure.pi fun _ : Fin (k + 1) => κX p.2)) ∂(μX ⊗ₘ κY))))
    ∧ ∀ (d : ℕ) (φ : X → EuclideanSpace ℝ (Fin d)), MemLp φ 2 μX →
      (∫ p, (∫ x, ⟪φ p.1, φ x⟫ ∂(κX p.2)) ∂(μX ⊗ₘ κY))
        = ∫ p, (∫ x₁, ∫ x₂, ⟪φ x₁, φ x₂⟫ ∂(κX p.2) ∂(κX p.2)) ∂(μX ⊗ₘ κY)
      ∧ (∫ p, (∫ x₁, ∫ x₂, ⟪φ x₁, φ x₂⟫ ∂(κX p.2) ∂(κX p.2)) ∂(μX ⊗ₘ κY))
        = ∫ p, ‖∫ x, φ x ∂(κX p.2)‖ ^ 2 ∂(μX ⊗ₘ κY)
      ∧ (∫ p, ‖φ p.1 - ∫ x, φ x ∂(κX p.2)‖ ^ 2 ∂(μX ⊗ₘ κY))
        = (∫ x, ‖φ x‖ ^ 2 ∂μX)
          - ∫ p, (∫ x₁, ∫ x₂, ⟪φ x₁, φ x₂⟫ ∂(κX p.2) ∂(κX p.2)) ∂(μX ⊗ₘ κY)

end WantedExt.StatisticalMechanics
