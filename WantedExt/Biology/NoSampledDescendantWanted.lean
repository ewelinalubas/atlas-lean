/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/
module

public import Batteries.Util.ProofWanted
public import Mathlib.MeasureTheory.Constructions.UnitInterval
public import Mathlib.Probability.ProductMeasure
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.Real.Sqrt

/-! # No sampled descendants in the sampled-ancestor birth–death process -/

@[expose] public section

namespace WantedExt.Biology.NoSampledDescendantWanted

open MeasureTheory Filter Topology Set
open scoped unitInterval

/-- Independent uniform coordinates for each vertex of a binary tree rooted at `0`:
an event clock, an event type, and a present-day sampling mark. -/
abbrev SamplingNoise := (ℕ × Fin 3) → unitInterval

/-- Product probability measure supplying independent clocks, event types and sampling marks. -/
noncomputable def samplingNoiseLaw : Measure SamplingNoise :=
  Measure.infinitePi (fun _ : ℕ × Fin 3 => (volume : Measure unitInterval))

/-- Detect a sample within a generation cutoff, starting with vertex `a` at time `t` before
the present. Its lifetime is exponential with rate `birthRate + μ + ψ`; its first event is birth,
death or sampling with probabilities proportional to `birthRate`, `μ` and `ψ`. Birth creates two
independent daughters. A lineage reaching the present is sampled with probability `ρ`.
Unresolved vertices at cutoff zero contain no detected sample. Stopping at the first sample
on a branch preserves the event that at least one sample exists, regardless of removal.
Logarithms and division are totalized on null endpoint noise and outside admissible parameters. -/
noncomputable def hasSampleAtDepth (u : SamplingNoise) (birthRate μ ψ ρ : ℝ) :
    ℕ → ℕ → ℝ → Bool
  | 0, _, _ => false
  | d + 1, a, t =>
      let rate := birthRate + μ + ψ
      let lifetime := -Real.log (u (a, 0) : ℝ) / rate
      if t < lifetime then
        if (u (a, 2) : ℝ) < ρ then true else false
      else if (u (a, 1) : ℝ) < birthRate / rate then
        hasSampleAtDepth u birthRate μ ψ ρ d (2 * a + 1) (t - lifetime) ||
          hasSampleAtDepth u birthRate μ ψ ρ d (2 * a + 2) (t - lifetime)
      else if (u (a, 1) : ℝ) < (birthRate + μ) / rate then false
      else true

/-- Probability that one lineage alive `t` units before the present has no sampled descendants:
no finite generation cutoff detects a through-time or present-day sample. -/
noncomputable def noSampledDescendantProb (birthRate μ ψ ρ t : ℝ) : ℝ :=
  (samplingNoiseLaw {u | ∀ d : ℕ, hasSampleAtDepth u birthRate μ ψ ρ d 0 t = false}).toReal

/-- Probability that a through-time sampled individual at time `t` is a sampled ancestor.
The independent root mark decides removal with probability `r`; the subtree rooted at `1`
is its fresh continuation after sampling and must contain a further sample. The focal
sample itself is excluded from this subtree. -/
noncomputable def sampledAncestorProb (birthRate μ ψ r ρ t : ℝ) : ℝ :=
  (samplingNoiseLaw {u | r ≤ (u (0, 2) : ℝ) ∧
    ∃ d : ℕ, hasSampleAtDepth u birthRate μ ψ ρ d 1 t = true}).toReal

/-- For the sampled-ancestor birth–death process, the no-sampled-descendant probability solves
the backward Riccati equation with initial value `1 - ρ`. Its positive-discriminant solution
has the displayed exponential form; with positive sampling it tends to the smaller quadratic
root. With no sampling it is identically one, and in the critical case it has the displayed
rational form. A sampled individual is a sampled ancestor with probability `(1 - r)(1 - p₀(t))`.

Time runs backwards from the present. The construction starts with one lineage at the specified
time, with independent birth rate `birthRate > 0`, death rate `μ ≥ 0`, through-time sampling rate
`ψ ≥ 0`, removal probability `r ∈ [0,1]`, and present-day sampling probability `ρ ∈ [0,1]`.
Only the existence of a sample is tracked, so removal does not enter `p₀`. The sampled-ancestor
event uses an independent non-removal mark and continuation. The derivative at zero is taken
within `[0,∞)`. The fossilized case is `r = 0, ρ > 0`; the transmission case is `ρ = 0`.

Sources: A. Gavryushkina, D. Welch, T. Stadler and A. J. Drummond,
"Bayesian inference of sampled ancestor trees for epidemiology and fossil calibration" (2014),
Methods, "The sampled ancestor birth-death model", https://doi.org/10.1371/journal.pcbi.1003919;
T. Stadler, "Sampling-through-time in birth-death trees", Journal of Theoretical Biology 267
(2010), 396–404, https://doi.org/10.1016/j.jtbi.2010.09.010. -/
public theorem_wanted noSampledDescendant_probability (birthRate μ ψ r ρ : ℝ)
    (hbirthRate : 0 < birthRate) (hμ : 0 ≤ μ) (hψ : 0 ≤ ψ) (hr : r ∈ Icc 0 1) (hρ : ρ ∈ Icc 0 1) :
    let p₀ := noSampledDescendantProb birthRate μ ψ ρ
    let c₁ := Real.sqrt ((birthRate - μ - ψ) ^ 2 + 4 * birthRate * ψ)
    let c₂ := -(birthRate - μ - 2 * birthRate * ρ - ψ) / c₁
    let q := (birthRate + μ + ψ - c₁) / (2 * birthRate)
    (∀ t : ℝ, 0 ≤ t → p₀ t ∈ Icc 0 1) ∧
      p₀ 0 = 1 - ρ ∧
      (∀ t : ℝ, 0 ≤ t → HasDerivWithinAt p₀
        (μ - (birthRate + μ + ψ) * p₀ t + birthRate * (p₀ t) ^ 2) (Ici 0) t) ∧
      (0 < c₁ ↔ 0 < ψ ∨ birthRate ≠ μ) ∧
      (0 < c₁ → ∀ t : ℝ, 0 ≤ t →
        0 < Real.exp (-c₁ * t) * (1 - c₂) + (1 + c₂) ∧
        p₀ t = 1 / (2 * birthRate) * (birthRate + μ + ψ + c₁ *
          ((Real.exp (-c₁ * t) * (1 - c₂) - (1 + c₂)) /
            (Real.exp (-c₁ * t) * (1 - c₂) + (1 + c₂))))) ∧
      (0 < c₁ → 0 < ψ + ρ →
        Tendsto p₀ atTop (𝓝 q) ∧
        birthRate * q ^ 2 - (birthRate + μ + ψ) * q + μ = 0 ∧
        ∀ z : ℝ, birthRate * z ^ 2 - (birthRate + μ + ψ) * z + μ = 0 → q ≤ z) ∧
      (ψ = 0 → ρ = 0 → ∀ t : ℝ, 0 ≤ t → p₀ t = 1) ∧
      (ψ = 0 → birthRate = μ → ∀ t : ℝ, 0 ≤ t →
        p₀ t = 1 - ρ / (1 + birthRate * ρ * t)) ∧
      (∀ t : ℝ, 0 ≤ t → sampledAncestorProb birthRate μ ψ r ρ t = (1 - r) * (1 - p₀ t))

end WantedExt.Biology.NoSampledDescendantWanted
