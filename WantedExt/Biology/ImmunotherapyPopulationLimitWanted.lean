/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/
module

public import Batteries.Util.ProofWanted
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Probability.Distributions.Poisson.Basic
public import Mathlib.Probability.HasLaw
public import Mathlib.Probability.Independence.Process.HasIndepIncrements.Basic
public import Mathlib.Topology.Instances.ENNReal.Lemmas
public import Mathlib.Tactic.DeriveFintype

@[expose] public section

namespace WantedExt.Biology.ImmunotherapyPopulationLimitWanted

open MeasureTheory ProbabilityTheory Set Filter
open scoped NNReal ENNReal Topology BigOperators

/-- Cancer genotype–phenotype pairs, T-cell types, and cytokine types. -/
inductive Species (G P Z W : Type*)
  | cancer : G → P → Species G P Z W
  | tcell : Z → Species G P Z W
  | cytokine : W → Species G P Z W
  deriving DecidableEq, Fintype

/-- Nonnegative model coefficients, mutation probabilities and offspring laws,
and integer numbers of cytokines released by individual events. -/
structure Parameters (G P Z W : Type*) [Fintype G] [Fintype P] where
  cancerBirth : P → ℝ≥0
  birthCompetition : P → P → ℝ≥0
  cancerDeath : P → ℝ≥0
  deathCompetition : P → P → ℝ≥0
  killing : Z → P → ℝ≥0
  switchRate : G → P → P → ℝ≥0
  inducedSwitch : G → W → P → P → ℝ≥0
  mutationProb : G → ℝ≥0
  mutationProb_le_one : ∀ g, mutationProb g ≤ 1
  offspring : (G × P) → (G × P) → ℝ≥0
  offspring_sum : ∀ a, ∑ b, offspring a b = 1
  tcellBirth : Z → ℝ≥0
  tcellDeath : Z → ℝ≥0
  stimulation : Z → P → ℝ≥0
  cytokineDeath : W → ℝ≥0
  killRelease : W → Z → P → ℕ
  stimulationRelease : W → Z → P → ℕ

/-- Event channels; killing and stimulation include their cytokine releases. -/
inductive Event (G P Z W : Type*)
  | clonalBirth : G → P → Event G P Z W
  | mutantBirth : (G × P) → (G × P) → Event G P Z W
  | cancerDeath : G → P → Event G P Z W
  | switch : G → P → P → Event G P Z W
  | kill : G → P → Z → Event G P Z W
  | tcellBirth : Z → Event G P Z W
  | tcellDeath : Z → Event G P Z W
  | stimulation : G → P → Z → Event G P Z W
  | cytokineDeath : W → Event G P Z W
  deriving DecidableEq, Fintype

/-- Competition-reduced reproduction, before taking its positive or negative part. -/
noncomputable def netBirth {G P Z W : Type*} [Fintype G] [Fintype P]
    (a : Parameters G P Z W) (x : Species G P Z W → ℝ) (p : P) : ℝ :=
  a.cancerBirth p - ∑ q : G × P, a.birthCompetition p q.2 * x (.cancer q.1 q.2)

noncomputable def switching {G P Z W : Type*} [Fintype G] [Fintype P] [Fintype W]
    (a : Parameters G P Z W) (x : Species G P Z W → ℝ) (g : G) (p q : P) : ℝ :=
  a.switchRate g p q + ∑ w, a.inducedSwitch g w p q * x (.cytokine w)

/-- Macroscopic event rates. At counts `n` and capacity `K > 0`, the jump rate
is `K * rate a (fun i => n i / K) e`. -/
noncomputable def rate {G P Z W : Type*} [Fintype G] [Fintype P] [Fintype W]
    (a : Parameters G P Z W) (x : Species G P Z W → ℝ) : Event G P Z W → ℝ
  | .clonalBirth g p => x (.cancer g p) * (1 - a.mutationProb g) * max (netBirth a x p) 0
  | .mutantBirth q r =>
      x (.cancer q.1 q.2) * a.mutationProb q.1 * a.offspring q r * max (netBirth a x q.2) 0
  | .cancerDeath g p => x (.cancer g p) *
      (a.cancerDeath p + (∑ q : G × P, a.deathCompetition p q.2 * x (.cancer q.1 q.2)) +
        max (-netBirth a x p) 0)
  | .switch g p q => x (.cancer g p) * switching a x g p q
  | .kill g p z => x (.cancer g p) * a.killing z p * x (.tcell z)
  | .tcellBirth z => x (.tcell z) * a.tcellBirth z
  | .tcellDeath z => x (.tcell z) * a.tcellDeath z
  | .stimulation g p z => x (.tcell z) * a.stimulation z p * x (.cancer g p)
  | .cytokineDeath w => x (.cytokine w) * a.cytokineDeath w

/-- Unscaled changes in population counts, including simultaneous cytokine release. -/
noncomputable def jump {G P Z W : Type*} [Fintype G] [Fintype P]
    [DecidableEq G] [DecidableEq P] [DecidableEq Z] [DecidableEq W]
    (a : Parameters G P Z W) : Event G P Z W → Species G P Z W → ℝ
  | .clonalBirth g p => Pi.single (.cancer g p) 1
  | .mutantBirth _ r => Pi.single (.cancer r.1 r.2) 1
  | .cancerDeath g p => -Pi.single (.cancer g p) 1
  | .switch g p q =>
      Pi.single (.cancer g q) 1 -
        Pi.single (.cancer g p) 1
  | .kill g p z => fun i =>
      -(Pi.single (.cancer g p) 1 : Species G P Z W → ℝ) i +
        (match i with
        | .cytokine w => (a.killRelease w z p : ℝ)
        | _ => 0)
  | .tcellBirth z => Pi.single (.tcell z) 1
  | .tcellDeath z => -Pi.single (.tcell z) 1
  | .stimulation _ p z => fun i =>
      (Pi.single (.tcell z) 1 : Species G P Z W → ℝ) i +
        (match i with
        | .cytokine w => (a.stimulationRelease w z p : ℝ)
        | _ => 0)
  | .cytokineDeath w => -Pi.single (.cytokine w) 1

/-- The birth–death–switching–killing balance: sum of each event's rate times its jump.
The positive-part factor in mutant births remains present in this mean drift. -/
noncomputable def drift {G P Z W : Type*}
    [Fintype G] [Fintype P] [Fintype Z] [Fintype W]
    [DecidableEq G] [DecidableEq P] [DecidableEq Z] [DecidableEq W]
    (a : Parameters G P Z W) (x : Species G P Z W → ℝ) (i : Species G P Z W) : ℝ :=
  ∑ e, rate a x e * jump a e i

/-- Counts divided by carrying capacity; the value at capacity zero is totalized. -/
noncomputable def rescaled {G P Z W : Type*} (K : ℕ)
    (n : Species G P Z W → ℕ) : Species G P Z W → ℝ :=
  fun i => (n i : ℝ) / K

/-- A nonexplosive count path in the random time-change representation. -/
structure IsPopulationPath {G P Z W : Type*}
    [Fintype G] [Fintype P] [Fintype Z] [Fintype W]
    [DecidableEq G] [DecidableEq P] [DecidableEq Z] [DecidableEq W]
    (a : Parameters G P Z W) (K : ℕ) (Y : Event G P Z W → ℝ≥0 → ℕ)
    (X : ℝ → Species G P Z W → ℕ) : Prop where
  measurable_coord : ∀ i, Measurable fun t => X t i
  rightContinuous_coord : ∀ i t, 0 ≤ t →
    ContinuousWithinAt (fun s => X s i) (Ici t) t
  integrable_rate : ∀ e T, 0 ≤ T →
    IntervalIntegrable (fun s => (K : ℝ) * rate a (rescaled K (X s)) e) volume 0 T
  timeChange : ∀ t, 0 ≤ t → ∀ i,
    (X t i : ℝ) = X 0 i + ∑ e,
      (Y e (Real.toNNReal (∫ s in (0 : ℝ)..t,
        (K : ℝ) * rate a (rescaled K (X s)) e)) : ℝ) * jump a e i

/-- A global nonnegative solution, with right derivatives at time zero. -/
def IsSolution {G P Z W : Type*}
    [Fintype G] [Fintype P] [Fintype Z] [Fintype W]
    [DecidableEq G] [DecidableEq P] [DecidableEq Z] [DecidableEq W]
    (a : Parameters G P Z W) (v₀ : Species G P Z W → ℝ)
    (n : ℝ → Species G P Z W → ℝ) : Prop :=
  n 0 = v₀ ∧ (∀ t, 0 ≤ t → ∀ i, 0 ≤ n t i) ∧
    ∀ t, 0 ≤ t → ∀ i,
      HasDerivWithinAt (fun s => n s i) (drift a (n t) i) (Ici 0) t

/-- **Large-population limit of the individual-based immunotherapy model.**
For finite type spaces, nonnegative coefficients, normalized mutation laws and fixed
integer cytokine releases, almost-sure convergence of initial counts divided by capacity
implies almost-sure uniform convergence on every compact nonnegative time interval to
the unique global nonnegative solution of the mean-drift system with that initial state.

The model is specified by independent unit-rate Poisson clocks and its time-change
equation. All capacities are realized on one probability space; independence across
capacities is not required. Initial states are independent of their driving clocks.
Measurable, right-continuous nonexplosive paths and locally integrable rates make the
representation precise. Uniqueness concerns nonnegative times. The extended nonnegative
supremum avoids any boundedness convention for real suprema.

The cancer balance includes positive-part clonal births and mutational influx, negative
reproduction as extra death, competitive and natural death, T-cell killing, and
genotype-preserving constitutive and cytokine-induced switching. T cells have birth,
death and cancer-stimulated growth; cytokines decay and are released during killing
and stimulation. The positive parts make the full drift piecewise polynomial.

Source: M. Baar, L. Coquille, H. Mayer, M. Hölzel, M. Rogava, T. Tüting and A. Bovier,
"A stochastic model for immunotherapy of cancer", Scientific Reports 6 (2016), 24169,
https://doi.org/10.1038/srep24169; arXiv:1505.00452, model definition and Proposition 1,
https://doi.org/10.48550/arXiv.1505.00452. -/
theorem_wanted immunotherapy_population_limit {G P Z W Ω : Type*}
    [Fintype G] [Fintype P] [Fintype Z] [Fintype W]
    [DecidableEq G] [DecidableEq P] [DecidableEq Z] [DecidableEq W]
    [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (a : Parameters G P Z W)
    (Y : ℕ → Event G P Z W → ℝ≥0 → Ω → ℕ)
    (X : ℕ → Ω → ℝ → Species G P Z W → ℕ)
    (v₀ : Species G P Z W → ℝ) (hv₀ : ∀ i, 0 ≤ v₀ i)
    (hpoisson : ∀ K e,
      (∀ᵐ ω ∂μ, Y K e 0 ω = 0 ∧ Monotone (fun t => Y K e t ω) ∧
        ∀ t, ContinuousWithinAt (fun s => Y K e s ω) (Ici t) t) ∧
      HasIndepIncrements (Y K e) μ ∧
      ∀ s t : ℝ≥0, s ≤ t →
        HasLaw (fun ω => Y K e t ω - Y K e s ω) (poissonMeasure (t - s)) μ)
    (hindep : ∀ K, iIndepFun (fun e ω => fun t => Y K e t ω) μ)
    (hinit_indep : ∀ K, IndepFun (fun ω => X K ω 0)
      (fun ω => fun e t => Y K e t ω) μ)
    (hmeasurable : ∀ K t, Measurable (fun ω => X K ω t))
    (hmodel : ∀ K, 0 < K → ∀ᵐ ω ∂μ,
      IsPopulationPath a K (fun e t => Y K e t ω) (X K ω))
    (hinitial : ∀ᵐ ω ∂μ,
      Tendsto (fun K => rescaled K (X K ω 0)) atTop (𝓝 v₀)) :
    ∃ n : ℝ → Species G P Z W → ℝ,
      IsSolution a v₀ n ∧
      (∀ n' : ℝ → Species G P Z W → ℝ, IsSolution a v₀ n' →
        ∀ t, 0 ≤ t → n' t = n t) ∧
      ∀ T : ℝ, 0 < T → ∀ᵐ ω ∂μ,
        Tendsto (fun K => ⨆ t ∈ Icc 0 T,
          ENNReal.ofReal ‖rescaled K (X K ω t) - n t‖) atTop (𝓝 0)

end WantedExt.Biology.ImmunotherapyPopulationLimitWanted
