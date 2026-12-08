/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

import CSLibExt.ComputerScience.ReedSolomonCosetFolding
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.ComputeDegree

/-!
# Tests for Reed–Solomon folding over multiplicative cosets

Over `ZMod 5` with `a = 2`, `N = 2`, `g = 1` and `ω = 2` (a primitive fourth root),
we specialize `coset_folding`: distinctness and counts of both cosets, the fiber above
`1`, both code dimensions, and reconstruction, inverse-DFT values, uniqueness and
folding of the codeword `X ^ 3 + X + 1` of dimension `4`.
-/

namespace CSLibExtTest.ComputerScience.ReedSolomonCosetFolding

open Cslib.CodingTheory.ReedSolomon

instance : Fact (Nat.Prime 5) := ⟨by decide⟩

/-- `2` is a primitive fourth root of unity in `ZMod 5`. -/
theorem prim_two : IsPrimitiveRoot (2 : ZMod 5) 4 := by
  rw [IsPrimitiveRoot.iff (by decide : 0 < 4)]
  refine ⟨by decide, fun l h0 h4 => ?_⟩
  have : l = 1 ∨ l = 2 ∨ l = 3 := by omega
  rcases this with rfl | rfl | rfl <;> decide

/-- The folding statement at `a = 2`, `N = 2` over `ZMod 5`. -/
private theorem folding :
    let α := cosetPoints 2 2 (1 : ZMod 5) 2
    let β := poweredCosetPoints 2 2 (1 : ZMod 5) 2
    Function.Injective α ∧
    (Set.range α).ncard = 2 * 2 ∧
    Function.Injective β ∧
    Set.range β = (fun x : ZMod 5 ↦ x ^ 2) '' Set.range α ∧
    (Set.range β).ncard = 2 ∧
    (∀ y ∈ Set.range α,
      Function.Injective (fun j : Fin 2 ↦ y * 2 ^ (j.val * 2)) ∧
      {x : ZMod 5 | x ∈ Set.range α ∧ x ^ 2 = y ^ 2} =
        Set.range (fun j : Fin 2 ↦ y * 2 ^ (j.val * 2))) ∧
    (∀ k : ℕ, k ≤ 2 →
      Module.finrank (ZMod 5) (code α (2 * k)) = 2 * k ∧
      Module.finrank (ZMod 5) (code β k) = k) ∧
    ∀ f : Fin (2 * 2) → ZMod 5,
      let c := cosetComponents 2 2 (1 : ZMod 5) 2 f
      (∀ r, (c r).degree < 2) ∧
      (∀ i, f i = ∑ r : Fin 2, α i ^ r.val * (c r).eval (α i ^ 2)) ∧
      (∀ (i : Fin 2) (r : Fin 2),
        (c r).eval (β i) = (2 : ZMod 5)⁻¹ * ∑ j : Fin 2,
          (α (finProdFinEquiv (j, i)) ^ r.val)⁻¹ * f (finProdFinEquiv (j, i))) ∧
      (∀ q : Fin 2 → Polynomial (ZMod 5),
        (∀ r, (q r).degree < 2) →
        (∀ i, f i = ∑ r : Fin 2, α i ^ r.val * (q r).eval (α i ^ 2)) → q = c) ∧
      (∀ k : ℕ, k ≤ 2 → f ∈ code α (2 * k) →
        (∀ r, (c r).degree < k) ∧
        ∀ z : ZMod 5, cosetFold 2 2 (1 : ZMod 5) 2 f z ∈ code β k) :=
  coset_folding 2 2 (by decide) (by decide) (1 : ZMod 5) 2 (by decide) prim_two

/-- The four coset points are distinct. -/
theorem inj_alpha : Function.Injective (cosetPoints 2 2 (1 : ZMod 5) 2) :=
  folding.1

/-- The coset has `2 * 2` points. -/
theorem card_alpha :
    (Set.range (cosetPoints 2 2 (1 : ZMod 5) 2)).ncard = 2 * 2 :=
  folding.2.1

/-- The two powered coset points are distinct. -/
theorem inj_beta :
    Function.Injective (poweredCosetPoints 2 2 (1 : ZMod 5) 2) :=
  folding.2.2.1

/-- The powered coset is the squaring image of the coset. -/
theorem image_beta : Set.range (poweredCosetPoints 2 2 (1 : ZMod 5) 2)
    = (fun x : ZMod 5 ↦ x ^ 2) '' Set.range (cosetPoints 2 2 (1 : ZMod 5) 2) :=
  folding.2.2.2.1

/-- The powered coset has `2` points. -/
theorem card_beta :
    (Set.range (poweredCosetPoints 2 2 (1 : ZMod 5) 2)).ncard = 2 :=
  folding.2.2.2.2.1

/-- Direct computation confirms the coset points are distinct. -/
theorem inj_alpha_decide :
    Function.Injective (cosetPoints 2 2 (1 : ZMod 5) 2) := by
  decide

/-- Direct computation confirms the powered coset points are distinct. -/
theorem inj_beta_decide :
    Function.Injective (poweredCosetPoints 2 2 (1 : ZMod 5) 2) := by
  decide

/-- Coset points evaluate as expected. -/
theorem alpha_vals : cosetPoints 2 2 (1 : ZMod 5) 2 ⟨0, by decide⟩ = 1 ∧
    cosetPoints 2 2 (1 : ZMod 5) 2 ⟨1, by decide⟩ = 2 ∧
    cosetPoints 2 2 (1 : ZMod 5) 2 ⟨2, by decide⟩ = 4 ∧
    cosetPoints 2 2 (1 : ZMod 5) 2 ⟨3, by decide⟩ = 3 := by
  decide

/-- Powered coset points evaluate as expected. -/
theorem beta_vals : poweredCosetPoints 2 2 (1 : ZMod 5) 2 ⟨0, by decide⟩ = 1 ∧
    poweredCosetPoints 2 2 (1 : ZMod 5) 2 ⟨1, by decide⟩ = 4 := by
  decide

/-- The fiber above `1` has two distinct points. -/
theorem fiber_one_inj : Function.Injective
    (fun j : Fin 2 ↦ (1 : ZMod 5) * 2 ^ (j.val * 2)) := by
  have hmem : (1 : ZMod 5) ∈ Set.range (cosetPoints 2 2 (1 : ZMod 5) 2) :=
    ⟨⟨0, by decide⟩, by decide⟩
  exact (folding.2.2.2.2.2.1 _ hmem).1

/-- The fiber above `1` is the squaring fiber. -/
theorem fiber_one_eq : {x : ZMod 5 | x ∈ Set.range (cosetPoints 2 2 (1 : ZMod 5) 2)
    ∧ x ^ 2 = (1 : ZMod 5) ^ 2}
    = Set.range (fun j : Fin 2 ↦ (1 : ZMod 5) * 2 ^ (j.val * 2)) := by
  have hmem : (1 : ZMod 5) ∈ Set.range (cosetPoints 2 2 (1 : ZMod 5) 2) :=
    ⟨⟨0, by decide⟩, by decide⟩
  exact (folding.2.2.2.2.2.1 _ hmem).2

/-- Code dimensions at the test instance. -/
theorem dim_codes : Module.finrank (ZMod 5)
      (code (cosetPoints 2 2 (1 : ZMod 5) 2) (2 * 2)) = 2 * 2 ∧
    Module.finrank (ZMod 5) (code (poweredCosetPoints 2 2 (1 : ZMod 5) 2) 2) = 2 :=
  folding.2.2.2.2.2.2.1 2 le_rfl

/-- A test polynomial of degree `3`. -/
noncomputable def testPoly : Polynomial (ZMod 5) :=
  Polynomial.X ^ 3 + Polynomial.X + 1

/-- Its degree is below `2 * 2`. -/
theorem testPoly_deg : testPoly.degree < 2 * 2 := by
  have hle : testPoly.degree ≤ 3 := by
    change (Polynomial.X ^ 3 + Polynomial.X + 1 : Polynomial (ZMod 5)).degree ≤ 3
    compute_degree
  refine lt_of_le_of_lt hle (by exact_mod_cast (by decide : 3 < 2 * 2))

/-- The test word, a codeword of dimension `2 * 2`. -/
noncomputable def testWord : Fin (2 * 2) → ZMod 5 :=
  encode (cosetPoints 2 2 (1 : ZMod 5) 2) testPoly

/-- It is a codeword of dimension `2 * 2`. -/
theorem testWord_mem :
    testWord ∈ code (cosetPoints 2 2 (1 : ZMod 5) 2) (2 * 2) :=
  encode_mem_code _ testPoly_deg

/-- Its components have degree `< 2`. -/
theorem testWord_comp_deg (r : Fin 2) :
    (cosetComponents 2 2 (1 : ZMod 5) 2 testWord r).degree < 2 :=
  ((folding.2.2.2.2.2.2.2 testWord).2.2.2.2 2 le_rfl testWord_mem).1 r

/-- It is recovered from its components. -/
theorem testWord_recon (i : Fin (2 * 2)) : testWord i = ∑ r : Fin 2,
    (cosetPoints 2 2 (1 : ZMod 5) 2 i) ^ r.val
    * (cosetComponents 2 2 (1 : ZMod 5) 2 testWord r).eval
      ((cosetPoints 2 2 (1 : ZMod 5) 2 i) ^ 2) :=
  ((folding.2.2.2.2.2.2.2 testWord).2.1 i)

/-- Its component values are the inverse DFT on each fiber. -/
theorem testWord_dft (i : Fin 2) (r : Fin 2) :
    (cosetComponents 2 2 (1 : ZMod 5) 2 testWord r).eval
      (poweredCosetPoints 2 2 (1 : ZMod 5) 2 i)
    = (2 : ZMod 5)⁻¹ * ∑ j : Fin 2,
      ((cosetPoints 2 2 (1 : ZMod 5) 2 (finProdFinEquiv (j, i))) ^ r.val)⁻¹
      * testWord (finProdFinEquiv (j, i)) :=
  ((folding.2.2.2.2.2.2.2 testWord).2.2.1 i r)

/-- Its fold is a codeword of dimension `2`. -/
theorem testWord_fold (z : ZMod 5) : cosetFold 2 2 (1 : ZMod 5) 2 testWord z
    ∈ code (poweredCosetPoints 2 2 (1 : ZMod 5) 2) 2 :=
  (((folding.2.2.2.2.2.2.2 testWord).2.2.2.2 2 le_rfl testWord_mem).2 z)

/-- Components of the zero word vanish, by uniqueness of components. -/
theorem zero_components (r : Fin 2) :
    cosetComponents 2 2 (1 : ZMod 5) 2 0 r = 0 := by
  have huniq := (folding.2.2.2.2.2.2.2 0).2.2.2.1
  have hq := huniq 0
    (fun r => by
      rw [Pi.zero_apply, Polynomial.degree_zero]
      exact WithBot.bot_lt_coe 2)
    (fun i => by
      simp only [Pi.zero_apply, Polynomial.eval_zero, mul_zero,
        Finset.sum_const_zero])
  exact (congrFun hq r).symm

end CSLibExtTest.ComputerScience.ReedSolomonCosetFolding
