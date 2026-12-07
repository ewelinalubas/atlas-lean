/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/
module

public import Batteries.Util.ProofWanted
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.MeasureTheory.Measure.Tilted
public import Mathlib.Probability.CDF
public import Mathlib.Probability.Moments.Basic

/-! # Conditional first passage times under exponential inactivation -/

@[expose] public section

namespace WantedExt.Biology.ConditionalFirstPassageTimeWanted

open MeasureTheory ProbabilityTheory Set

/-- The uninactivated first-passage law with density `f` on positive times. -/
noncomputable def firstPassageLaw (f : ℝ → ℝ) : Measure ℝ :=
  (volume.restrict (Ioi 0)).withDensity (fun t ↦ ENNReal.ofReal (f t))

/-- Probability of reaching the target before independent exponential inactivation. -/
noncomputable def arrivalProbability (f : ℝ → ℝ) (rate : ℝ) : ℝ :=
  mgf id (firstPassageLaw f) (-rate)

/-- The arrival-time law conditioned on arrival before inactivation. -/
noncomputable def conditionalArrivalLaw (f : ℝ → ℝ) (rate : ℝ) : Measure ℝ :=
  (firstPassageLaw f).tilted (fun t ↦ -rate * t)

/-- Mean arrival time conditioned on reaching the target before inactivation. -/
noncomputable def conditionalMean (f : ℝ → ℝ) (rate : ℝ) : ℝ :=
  ∫ t, t ∂conditionalArrivalLaw f rate

/-- Exponential inactivation strictly decreases the probability of successful arrival and,
at each positive time, strictly increases the conditional arrival CDF. Its conditional mean
is the negative logarithmic derivative of the arrival probability and strictly decreases;
its unique conditional median also strictly decreases.

We state the result for a measurable first-passage density that is positive at every
positive time, integrates to one, and has finite first moment. These explicit hypotheses
ensure normalization and exclude degenerate arrival laws and thresholds outside the
arrival support. The density makes strict and non-strict arrival events have equal
probability. The logarithmic derivative is taken within the nonnegative rates, giving the
right derivative at zero. The median is the unique time at which the conditional CDF is
one half. The mean and median clauses are the corollary of the same inactivation comparison.

Source: J. Ma, M. Do, M. A. Le Gros, C. S. Peskin, C. A. Larabell, Y. Mori, and
S. A. Isaacson, "Strong intracellular signal inactivation produces sharper and more robust
signaling from cell membrane to nucleus", PLoS Computational Biology 16(11) (2020),
e1008356, Results "Signal inactivation", Equations 7–12, Theorem 1 and Corollary 1,
S1 Text, Section SI1, https://doi.org/10.1371/journal.pcbi.1008356. -/
public theorem_wanted conditionalFirstPassageTime_decreases_with_inactivation
    (f : ℝ → ℝ) (hf : Measurable f)
    (hpos : ∀ t : ℝ, 0 < t → 0 < f t)
    (hint : IntegrableOn f (Ioi 0))
    (hmass : (∫ t in Ioi 0, f t) = 1)
    (hmean : IntegrableOn (fun t ↦ t * f t) (Ioi 0)) :
    (∀ rate ∈ Ici (0 : ℝ),
      0 < arrivalProbability f rate ∧
      IsProbabilityMeasure (conditionalArrivalLaw f rate) ∧
      arrivalProbability f rate = (∫ t in Ioi 0, Real.exp (-rate * t) * f t) ∧
      ∀ t : ℝ, 0 < t →
        cdf (conditionalArrivalLaw f rate) t =
          (∫ s in Ioo 0 t, Real.exp (-rate * s) * f s) / arrivalProbability f rate) ∧
    StrictAntiOn (arrivalProbability f) (Ici 0) ∧
    (∀ t : ℝ, 0 < t →
      StrictMonoOn (fun rate ↦ cdf (conditionalArrivalLaw f rate) t) (Ici 0)) ∧
    (∀ rate ∈ Ici (0 : ℝ),
      Integrable id (conditionalArrivalLaw f rate) ∧
      HasDerivWithinAt (fun r ↦ Real.log (arrivalProbability f r))
        (-conditionalMean f rate) (Ici 0) rate) ∧
    StrictAntiOn (conditionalMean f) (Ici 0) ∧
    ∃ median : ℝ → ℝ,
      (∀ rate ∈ Ici (0 : ℝ),
        0 < median rate ∧
        ∀ t : ℝ, cdf (conditionalArrivalLaw f rate) t = (1 / 2 : ℝ) ↔ t = median rate) ∧
      StrictAntiOn median (Ici 0)

end WantedExt.Biology.ConditionalFirstPassageTimeWanted
