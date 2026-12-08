/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import Mathlib.Analysis.Calculus.Gradient.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Topology.MetricSpace.HausdorffDistance

@[expose] public section

open scoped BigOperators

namespace Cslib.MachineLearning.PolyakLojasiewicz

/-- The global minimizer set `X* = {x | ∀ y, f x ≤ f y}` of `f`. -/
def globalMinimizers (d : ℕ) (f : EuclideanSpace ℝ (Fin d) → ℝ) :
    Set (EuclideanSpace ℝ (Fin d)) :=
  {x | ∀ y, f x ≤ f y}

/-- **Global Polyak–Łojasiewicz (PL) condition.** A differentiable function
`f : ℝ^d → ℝ` with nonempty global minimizer set `X*` satisfies the `μ`-PL
inequality for `μ > 0` if `μ * (f x - f*) ≤ 1 / 2 * ‖gradient f x‖ ^ 2` for
every `x`, where `f* = ⨅ y, f y` is the optimal value. No convexity is required. -/
def SatisfiesPolyakLojasiewicz (d : ℕ) (f : EuclideanSpace ℝ (Fin d) → ℝ)
    (μ : ℝ) : Prop :=
  Differentiable ℝ f ∧ 0 < μ ∧ (globalMinimizers d f).Nonempty ∧
    ∀ x, μ * (f x - ⨅ y, f y) ≤ 1 / 2 * ‖gradient f x‖ ^ 2

/-- **Local `μ`-PL condition on `U`.** Given a nonempty `U ⊆ ℝ^d` with
`inf_{x ∈ U} f x = f*`, `f` satisfies the `μ`-PL inequality on `U` if
`μ * (f x - f*) ≤ 1 / 2 * ‖gradient f x‖ ^ 2` for every `x ∈ U`. No convexity
is required. The `U.Nonempty` hypothesis excludes the degenerate empty-`U`
case: Mathlib's real `sInf ∅ = 0` could otherwise coincide with `f*`, while
the mathematical infimum over the empty set is `+∞`. -/
def SatisfiesPolyakLojasiewiczOn (d : ℕ) (f : EuclideanSpace ℝ (Fin d) → ℝ)
    (μ : ℝ) (U : Set (EuclideanSpace ℝ (Fin d))) : Prop :=
  Differentiable ℝ f ∧ 0 < μ ∧ (globalMinimizers d f).Nonempty ∧
    U.Nonempty ∧ sInf (f '' U) = ⨅ y, f y ∧
    ∀ x ∈ U, μ * (f x - ⨅ y, f y) ≤ 1 / 2 * ‖gradient f x‖ ^ 2

/-- **`μ`-quadratic growth (QG).** `f` satisfies `μ`-quadratic growth if
`μ / 2 * dist(x, X*) ^ 2 ≤ f x - f*` for every `x`, where the distance is
`Metric.infDist`, the infimum of `dist x x* = ‖x - x*‖` over `x* ∈ X*`.
No convexity is required. -/
def HasQuadraticGrowth (d : ℕ) (f : EuclideanSpace ℝ (Fin d) → ℝ)
    (μ : ℝ) : Prop :=
  Differentiable ℝ f ∧ 0 < μ ∧ (globalMinimizers d f).Nonempty ∧
    ∀ x, μ / 2 * (Metric.infDist x (globalMinimizers d f)) ^ 2 ≤
      f x - ⨅ y, f y

/-- **Polyak–Łojasiewicz and quadratic-growth conditions.** The missing data are
the global `μ`-PL predicate, the local `μ`-PL-on-`U` predicate, and the
`μ`-quadratic-growth predicate on functions `f : ℝ^d → ℝ`, characterized by the
three equivalences below. Each includes the page's setup: `f` differentiable,
`μ > 0`, and a nonempty global minimizer set `X*` with optimal value
`f* = ⨅ y, f y`; the local predicate further requires `U` nonempty with
`inf_{x ∈ U} f x = f*`. No convexity is required.

Sources: B. T. Polyak, *Gradient methods for the minimisation of functionals*,
USSR Computational Mathematics and Mathematical Physics 3(4) (1963), 864–878,
Section 2, https://doi.org/10.1016/0041-5553(63)90382-3; H. Karimi, J. Nutini,
and M. Schmidt, *Linear convergence of gradient and proximal-gradient methods
under the Polyak–Łojasiewicz condition*, ECML PKDD 2016, LNCS 9851, 795–811,
Section 2 and Appendix A, https://doi.org/10.1007/978-3-319-46128-1_50. -/
def_wanted polyakLojasiewiczConditions (d : ℕ) :
    { predicates :
        ((EuclideanSpace ℝ (Fin d) → ℝ) → ℝ → Prop) ×
        ((EuclideanSpace ℝ (Fin d) → ℝ) → ℝ →
          Set (EuclideanSpace ℝ (Fin d)) → Prop) ×
        ((EuclideanSpace ℝ (Fin d) → ℝ) → ℝ → Prop) //
      ∀ (f : EuclideanSpace ℝ (Fin d) → ℝ) (μ : ℝ)
        (U : Set (EuclideanSpace ℝ (Fin d))),
        (predicates.1 f μ ↔ SatisfiesPolyakLojasiewicz d f μ) ∧
        (predicates.2.1 f μ U ↔ SatisfiesPolyakLojasiewiczOn d f μ U) ∧
        (predicates.2.2 f μ ↔ HasQuadraticGrowth d f μ) }

end Cslib.MachineLearning.PolyakLojasiewicz
