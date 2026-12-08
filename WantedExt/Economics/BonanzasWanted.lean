/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.MeasureTheory.Integral.Prod
public import Mathlib.Probability.IdentDistrib
public import Mathlib.Probability.Moments.Basic
public import MathlibExt.Probability.Process.PoissonProcess

@[expose] public section

open MeasureTheory ProbabilityTheory
open scoped BigOperators NNReal

namespace Economics.Bonanzas

/-- Consumption with the projects in `S`; gain indices start at one. -/
noncomputable def consumption {Ω : Type*} {m : ℕ} (g : ℝ)
    (Q : Fin m → ℝ≥0 → Ω → ℕ) (φ : Fin m → ℕ → Ω → ℝ)
    (S : Finset (Fin m)) (t : ℝ) (ω : Ω) : ℝ :=
  Real.exp (g * t + ∑ j ∈ S, ∑ i ∈ Finset.range (Q j (Real.toNNReal t) ω),
    φ j (i + 1) ω)

/-- Discounted isoelastic utility after permanently retaining fraction `a` of consumption. -/
noncomputable def discountedUtility {Ω : Type*} {m : ℕ} (g δ η : ℝ)
    (Q : Fin m → ℝ≥0 → Ω → ℕ) (φ : Fin m → ℕ → Ω → ℝ)
    (S : Finset (Fin m)) (a t : ℝ) (ω : Ω) : ℝ :=
  Real.exp (-δ * t) * Real.rpow (a * consumption g Q φ S t ω) (1 - η) / (1 - η)

/-- Expected lifetime discounted utility, integrating over nonnegative time. -/
noncomputable def welfare {Ω : Type*} [MeasurableSpace Ω] {m : ℕ}
    (P : Measure Ω) (g δ η : ℝ) (Q : Fin m → ℝ≥0 → Ω → ℕ)
    (φ : Fin m → ℕ → Ω → ℝ) (S : Finset (Fin m)) (a : ℝ) : ℝ :=
  ∫ ω, (∫ t in Set.Ici (0 : ℝ), discountedUtility g δ η Q φ S a t ω) ∂P

/-- The project-set cumulant rate evaluated at `1 - η`. For `η > 1` and nonnegative gains,
its exponential moments are finite even when the gains have infinite expectation. -/
noncomputable def cumulant {Ω : Type*} [MeasurableSpace Ω] {m : ℕ}
    (P : Measure Ω) (g η : ℝ) (rate : Fin m → ℝ≥0) (φ : Fin m → ℕ → Ω → ℝ)
    (S : Finset (Fin m)) : ℝ :=
  g * (1 - η) + ∑ j ∈ S, (rate j : ℝ) *
    (mgf (φ j 1) P (1 - η) - 1)

/-- Bonanzas have additive utility-based benefits and multiplicative costs. Welfare is finite,
and the unique permanent sacrifice leaving welfare at its no-project level determines the
willingness to pay. Paying all project costs gives the displayed welfare formula, and maximizing
welfare is equivalent to maximizing the benefit-to-cost ratio, including the empty project set.

Gains are nonnegative almost surely and identically distributed within each project. At each
fixed time the counts and all gains are jointly independent; counts are embedded in `ℝ` by an
injective cast. No integrability of the gains or additional path regularity is assumed.

Source: I. W. R. Martin and R. S. Pindyck, “Averting catastrophes: the strange economics of
Scylla and Charybdis”, American Economic Review 105(10):2947–2985 (2015), Section IV.C
(Bonanzas), https://doi.org/10.1257/aer.20140806. -/
theorem_wanted benefits_add_costs_multiply {Ω : Type*} [MeasurableSpace Ω] {m : ℕ}
    (P : Measure Ω) [IsProbabilityMeasure P] (g δ η : ℝ)
    (hη : 1 < η) (hD : 0 < δ + g * (η - 1))
    (rate : Fin m → ℝ≥0) (Q : Fin m → ℝ≥0 → Ω → ℕ)
    (φ : Fin m → ℕ → Ω → ℝ)
    (hQ : ∀ j, IsPoissonProcess (Q j) (rate j) P)
    (hφ : ∀ j i, ∀ᵐ ω ∂P, 0 ≤ φ j (i + 1) ω)
    (hident : ∀ j i, IdentDistrib (φ j (i + 1)) (φ j 1) P P)
    (hind : ∀ t : ℝ≥0, iIndepFun (fun k : Fin m ⊕ (Fin m × ℕ) ↦
      (match k with
      | Sum.inl j => fun ω ↦ (Q j t ω : ℝ)
      | Sum.inr (j, i) => φ j (i + 1) : Ω → ℝ)) P)
    (τ : Fin m → ℝ) (hτ : ∀ j, τ j ∈ Set.Ico (0 : ℝ) 1) :
    let D := δ + g * (η - 1)
    let κ := cumulant P g η rate φ
    let W := welfare P g δ η Q φ
    δ - κ ∅ = D ∧
    ∃ w : Finset (Fin m) → ℝ,
      (∀ S,
        Integrable (fun p : Ω × ℝ ↦ discountedUtility g δ η Q φ S 1 p.2 p.1)
          (P.prod (volume.restrict (Set.Ici (0 : ℝ)))) ∧
        W S 1 = 1 / ((1 - η) * (δ - κ S)) ∧
        D ≤ δ - κ S ∧
        w S ∈ Set.Ico (0 : ℝ) 1 ∧
        W S (1 - w S) = W ∅ 1 ∧
        Real.rpow (1 - w S) (1 - η) = (δ - κ S) / D ∧
        (∀ u ∈ Set.Ico (0 : ℝ) 1, W S (1 - u) = W ∅ 1 ↔ u = w S)) ∧
      (let B := fun j : Fin m ↦ Real.rpow (1 - w {j}) (1 - η) - 1
       let K := fun j : Fin m ↦ Real.rpow (1 - τ j) (1 - η) - 1
       let a := fun S : Finset (Fin m) ↦ ∏ j ∈ S, (1 - τ j)
       let V := fun S : Finset (Fin m) ↦
         (1 + ∑ j ∈ S, B j) / ∏ j ∈ S, (1 + K j)
       (∀ S, Real.rpow (1 - w S) (1 - η) - 1 = ∑ j ∈ S, B j) ∧
       (∀ S,
         Integrable (fun p : Ω × ℝ ↦ discountedUtility g δ η Q φ S (a S) p.2 p.1)
           (P.prod (volume.restrict (Set.Ici (0 : ℝ)))) ∧
         W S (a S) = (∏ j ∈ S, (1 + K j)) /
           ((1 - η) * D * (1 + ∑ j ∈ S, B j))) ∧
       (∀ S, 0 < V S) ∧
       (∀ S, (∀ T, W T (a T) ≤ W S (a S)) ↔ (∀ T, V T ≤ V S)) ∧
       V ∅ = 1)

end Economics.Bonanzas
