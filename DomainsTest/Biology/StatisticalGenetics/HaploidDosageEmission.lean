/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

import Domains.Biology.StatisticalGenetics.HaploidDosageEmission
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! Tests for haploid-dosage emission likelihoods on three concrete instances.

* At `p = 1/2` with the interior dosages `((3/4, 1/4), (3/4, 1/4))` and the Bernoulli
  observation kernel with the product-posterior parameter: the non-IBD likelihood is `1/16`,
  the Bayes scores are `1` (non-IBD), `5/4` (states `(true, true)` and `(false, false)`)
  and `3/4` (states `(true, false)` and `(false, true)`), with the matching likelihood
  ratios and likelihood values.
* At `p = 1/4` with the asymmetric dosages `((3/4, 1/3), (1/2, 1/5))` and the Bernoulli
  observation kernel with the posterior-matching parameter: the non-IBD likelihood is
  `91/1280`, and the four IBD states have the pairwise distinct Bayes scores `5/3`,
  `13/15`, `10/9` and `44/45`.
* At `p = 1/2` with the boundary dosages `((1, 1/4), (1, 1/3))` and the Bernoulli
  observation kernel with the product-posterior parameter: state `(true, true)` has Bayes
  score and likelihood ratio `1 / p`. -/

namespace DomainsTest.Biology.StatisticalGenetics.HaploidDosageEmission

open WantedExt.Biology.StatisticalGenetics.HaploidDosageEmissionWanted

-- Interior test dosages `((3/4, 1/4), (3/4, 1/4))`.
private noncomputable def testX : Dosages := ((3 / 4, 1 / 4), (3 / 4, 1 / 4))

private theorem testX1A : testX.1.1 ∈ Set.Icc 0 1 := by norm_num [testX, Set.mem_Icc]

private theorem testX1B : testX.1.2 ∈ Set.Icc 0 1 := by norm_num [testX, Set.mem_Icc]

private theorem testX2A : testX.2.1 ∈ Set.Icc 0 1 := by norm_num [testX, Set.mem_Icc]

private theorem testX2B : testX.2.2 ∈ Set.Icc 0 1 := by norm_num [testX, Set.mem_Icc]

-- The test product-posterior values lie in `[0, 1]`.
private theorem testQ_mem (g : Genotype) : productPosterior testX g ∈ Set.Icc 0 1 := by
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := g
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [testX, productPosterior, dosageFactor, Set.mem_Icc] <;> norm_num

-- Test observation kernel: Bernoulli with the product-posterior parameter.
private noncomputable def testK : Genotype → PMF Bool := fun g =>
  PMF.ofFintype (fun b => ENNReal.ofReal
    (if b then productPosterior testX g else 1 - productPosterior testX g)) (by
    have hq0 := (testQ_mem g).1
    have hq1 := sub_nonneg.mpr (testQ_mem g).2
    rw [Fintype.sum_bool]
    simp only [Bool.false_eq_true, ite_false, ite_true]
    rw [← ENNReal.ofReal_add hq0 hq1]
    simp)

-- The test kernel's `true` masses are the product-posterior values.
private theorem testK_toReal_true (g : Genotype) :
    ((testK g) true).toReal = productPosterior testX g := by
  simp only [testK, PMF.ofFintype_apply, ite_true]
  exact ENNReal.toReal_ofReal (testQ_mem g).1

-- Reference-prior masses at `p = 1/2` are all `1/16`.
-- This specializes the private `referencePrior_toReal` (and its helpers `alleleLaw_toReal`,
-- `transmit_diag`, `gamete_map_diag`) of the tested module, which the test cannot import.
private theorem testRefPrior_toReal (g : Genotype) :
    ((referencePrior (1 / 2) (by norm_num) (by norm_num)) g).toReal = 1 / 16 := by
  have h0 : (0 : ℝ) ≤ 1 / 2 := by norm_num
  have h1 : (1 / 2 : ℝ) ≤ 1 := by norm_num
  have hAllele : ∀ a : Bool, ((alleleLaw (1 / 2) h0 h1) a).toReal =
      if a then (1 / 2 : ℝ) else 1 - 1 / 2 := by
    intro a
    cases a
    · simp only [alleleLaw, PMF.ofFintype_apply, Bool.false_eq_true, ite_false]
      exact ENNReal.toReal_ofReal (by norm_num)
    · simp only [alleleLaw, PMF.ofFintype_apply, ite_true]
      exact ENNReal.toReal_ofReal h0
  have hTransmit : ∀ a : Bool,
      MathlibExt.Biology.PopulationGenetics.HardyWeinberg.transmit (a, a) = PMF.pure a := by
    intro a
    apply PMF.ext
    intro b
    cases a <;> cases b <;>
      simp [MathlibExt.Biology.PopulationGenetics.HardyWeinberg.transmit_apply,
        PMF.pure_apply, ENNReal.inv_two_add_inv_two]
  have hGamete : MathlibExt.Biology.PopulationGenetics.HardyWeinberg.gamete
        ((alleleLaw (1 / 2) h0 h1).map fun a => (a, a)) = alleleLaw (1 / 2) h0 h1 := by
    have hmap : ∀ x y : Bool, ((alleleLaw (1 / 2) h0 h1).map fun c => (c, c)) (x, y) =
        if x = y then (alleleLaw (1 / 2) h0 h1) x else 0 := by
      intro x y
      simp only [PMF.map_apply, tsum_fintype, Fintype.sum_bool]
      cases x <;> cases y <;> simp
    apply PMF.ext
    intro a
    rw [MathlibExt.Biology.PopulationGenetics.HardyWeinberg.gamete_apply]
    simp only [hmap, Fintype.sum_bool]
    cases a <;> simp [← add_mul, ENNReal.inv_two_add_inv_two]
  change ((referencePrior (1 / 2) h0 h1) g).toReal = 1 / 16
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := g
  simp only [referencePrior,
    MathlibExt.Biology.PopulationGenetics.HardyWeinberg.iidGenotype_apply,
    MathlibExt.Biology.PopulationGenetics.HardyWeinberg.offspring_apply]
  rw [hGamete]
  simp only [ENNReal.toReal_mul, hAllele]
  cases a <;> cases b <;> cases c <;> cases d <;> norm_num

-- The test non-IBD likelihood is `1/16`.
private theorem testLikelihood_none :
    likelihood (1 / 2) (by norm_num) (by norm_num) testK none = 1 / 16 := by
  have h0 : (0 : ℝ) ≤ 1 / 2 := by norm_num
  have h1 : (1 / 2 : ℝ) ≤ 1 := by norm_num
  have hterm : ∀ g : Genotype, (testK g true).toReal *
      (stateLaw (1 / 2) h0 h1 none g).toReal = productPosterior testX g * (1 / 16 : ℝ) := by
    intro g
    rw [testK_toReal_true, show (stateLaw (1 / 2) h0 h1 none g).toReal =
      (referencePrior (1 / 2) h0 h1 g).toReal from rfl, testRefPrior_toReal]
  change likelihood (1 / 2) h0 h1 testK none = 1 / 16
  simp only [likelihood]
  rw [Finset.sum_congr rfl (fun g _ => hterm g), ← Finset.sum_mul]
  have hsum : ∑ g : Genotype, productPosterior testX g = 1 := by
    simp [testX, productPosterior, dosageFactor, Fintype.sum_prod_type]
    norm_num
  rw [hsum, one_mul]

-- Positivity for the test instance.
private theorem testH_D :
    0 < likelihood (1 / 2) (by norm_num) (by norm_num) testK none := by
  rw [testLikelihood_none]
  norm_num

-- Posterior hypothesis for the test instance.
private theorem testH_post :
    ∀ g, (referencePrior (1 / 2) (by norm_num) (by norm_num) g).toReal *
      (testK g true).toReal / likelihood (1 / 2) (by norm_num) (by norm_num) testK none =
      productPosterior testX g := by
  intro g
  rw [testRefPrior_toReal, testK_toReal_true, testLikelihood_none]
  ring

-- The non-IBD Bayes score is one.
example : bayesScore (1 / 2) (by norm_num) (by norm_num) testX none = 1 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX
    testX1A testX1B testX2A testX2B testK testH_D testH_post none
  simpa using hB

-- State `(true, true)` has Bayes score `5/4`.
example : bayesScore (1 / 2) (by norm_num) (by norm_num) testX (some (true, true)) = 5 / 4 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX
    testX1A testX1B testX2A testX2B testK testH_D testH_post (some (true, true))
  rw [hB]
  norm_num [testX]

-- State `(true, false)` has Bayes score `3/4`.
example : bayesScore (1 / 2) (by norm_num) (by norm_num) testX (some (true, false)) = 3 / 4 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX
    testX1A testX1B testX2A testX2B testK testH_D testH_post (some (true, false))
  rw [hB]
  norm_num [testX]

-- State `(false, true)` has Bayes score `3/4`.
example : bayesScore (1 / 2) (by norm_num) (by norm_num) testX (some (false, true)) = 3 / 4 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX
    testX1A testX1B testX2A testX2B testK testH_D testH_post (some (false, true))
  rw [hB]
  norm_num [testX]

-- State `(false, false)` has Bayes score `5/4`.
example : bayesScore (1 / 2) (by norm_num) (by norm_num) testX (some (false, false)) = 5 / 4 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX
    testX1A testX1B testX2A testX2B testK testH_D testH_post (some (false, false))
  rw [hB]
  norm_num [testX]

-- The non-IBD likelihood is `1/16`.
example : likelihood (1 / 2) (by norm_num) (by norm_num) testK none = 1 / 16 :=
  testLikelihood_none

-- The state-`(true, true)` likelihood ratio against non-IBD is `5/4`.
example : likelihood (1 / 2) (by norm_num) (by norm_num) testK (some (true, true)) /
    likelihood (1 / 2) (by norm_num) (by norm_num) testK none = 5 / 4 := by
  obtain ⟨-, -, hR⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX
    testX1A testX1B testX2A testX2B testK testH_D testH_post (some (true, true))
  rw [hR]
  norm_num [testX]

-- The state-`(true, true)` likelihood is `5/64`.
example : likelihood (1 / 2) (by norm_num) (by norm_num) testK (some (true, true)) = 5 / 64 := by
  obtain ⟨hL, hB, -⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX
    testX1A testX1B testX2A testX2B testK testH_D testH_post (some (true, true))
  rw [hL, hB, testLikelihood_none]
  norm_num [testX]

-- The state-`(true, false)` likelihood is `3/64`.
example : likelihood (1 / 2) (by norm_num) (by norm_num) testK (some (true, false)) = 3 / 64 := by
  obtain ⟨hL, hB, -⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX
    testX1A testX1B testX2A testX2B testK testH_D testH_post (some (true, false))
  rw [hL, hB, testLikelihood_none]
  norm_num [testX]

-- Asymmetric test dosages `((3/4, 1/3), (1/2, 1/5))` for the `p = 1/4` instance.
private noncomputable def testX2 : Dosages := ((3 / 4, 1 / 3), (1 / 2, 1 / 5))

private theorem testX2_1A : testX2.1.1 ∈ Set.Icc 0 1 := by norm_num [testX2, Set.mem_Icc]

private theorem testX2_1B : testX2.1.2 ∈ Set.Icc 0 1 := by norm_num [testX2, Set.mem_Icc]

private theorem testX2_2A : testX2.2.1 ∈ Set.Icc 0 1 := by norm_num [testX2, Set.mem_Icc]

private theorem testX2_2B : testX2.2.2 ∈ Set.Icc 0 1 := by norm_num [testX2, Set.mem_Icc]

-- Reference-prior masses at `p = 1/4`: independent Bernoulli masses.
-- This specializes the private `referencePrior_toReal` of the tested module, which the
-- test cannot import.
private theorem testRefPrior_toReal2 (g : Genotype) :
    ((referencePrior (1 / 4) (by norm_num) (by norm_num)) g).toReal =
      (if g.1.1 then (1 / 4 : ℝ) else 1 - 1 / 4) *
        (if g.1.2 then (1 / 4 : ℝ) else 1 - 1 / 4) *
        (if g.2.1 then (1 / 4 : ℝ) else 1 - 1 / 4) *
        (if g.2.2 then (1 / 4 : ℝ) else 1 - 1 / 4) := by
  have h0 : (0 : ℝ) ≤ 1 / 4 := by norm_num
  have h1 : (1 / 4 : ℝ) ≤ 1 := by norm_num
  have hAllele : ∀ a : Bool, ((alleleLaw (1 / 4) h0 h1) a).toReal =
      if a then (1 / 4 : ℝ) else 1 - 1 / 4 := by
    intro a
    cases a
    · simp only [alleleLaw, PMF.ofFintype_apply, Bool.false_eq_true, ite_false]
      exact ENNReal.toReal_ofReal (by norm_num)
    · simp only [alleleLaw, PMF.ofFintype_apply, ite_true]
      exact ENNReal.toReal_ofReal h0
  have hTransmit : ∀ a : Bool,
      MathlibExt.Biology.PopulationGenetics.HardyWeinberg.transmit (a, a) = PMF.pure a := by
    intro a
    apply PMF.ext
    intro b
    cases a <;> cases b <;>
      simp [MathlibExt.Biology.PopulationGenetics.HardyWeinberg.transmit_apply,
        PMF.pure_apply, ENNReal.inv_two_add_inv_two]
  have hGamete : MathlibExt.Biology.PopulationGenetics.HardyWeinberg.gamete
        ((alleleLaw (1 / 4) h0 h1).map fun a => (a, a)) = alleleLaw (1 / 4) h0 h1 := by
    have hmap : ∀ x y : Bool, ((alleleLaw (1 / 4) h0 h1).map fun c => (c, c)) (x, y) =
        if x = y then (alleleLaw (1 / 4) h0 h1) x else 0 := by
      intro x y
      simp only [PMF.map_apply, tsum_fintype, Fintype.sum_bool]
      cases x <;> cases y <;> simp
    apply PMF.ext
    intro a
    rw [MathlibExt.Biology.PopulationGenetics.HardyWeinberg.gamete_apply]
    simp only [hmap, Fintype.sum_bool]
    cases a <;> simp [← add_mul, ENNReal.inv_two_add_inv_two]
  change ((referencePrior (1 / 4) h0 h1) g).toReal = _
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := g
  simp only [referencePrior,
    MathlibExt.Biology.PopulationGenetics.HardyWeinberg.iidGenotype_apply,
    MathlibExt.Biology.PopulationGenetics.HardyWeinberg.offspring_apply]
  rw [hGamete]
  simp only [ENNReal.toReal_mul, hAllele]
  ring

-- The reference-prior masses at `p = 1/4` are nonzero.
private theorem testRefPrior2_ne_zero (g : Genotype) :
    (referencePrior (1 / 4) (by norm_num) (by norm_num) g).toReal ≠ 0 := by
  rw [testRefPrior_toReal2]
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := g
  cases a <;> cases b <;> cases c <;> cases d <;> norm_num

-- The test kernel parameters at `p = 1/4`: `Q(g) * L / R(g)` with `L = 91 / 1280`.
private noncomputable def testQ2 (g : Genotype) : ℝ :=
  productPosterior testX2 g * (91 / 1280 : ℝ) /
    (referencePrior (1 / 4) (by norm_num) (by norm_num) g).toReal

-- The test kernel parameters at `p = 1/4` lie in `[0, 1]`.
private theorem testQK_mem2 (g : Genotype) : testQ2 g ∈ Set.Icc 0 1 := by
  simp only [testQ2, testRefPrior_toReal2]
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := g
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [testX2, productPosterior, dosageFactor, Set.mem_Icc] <;> norm_num

-- Test observation kernel at `p = 1/4`: Bernoulli with parameter `testQ2 g`.
private noncomputable def testK2 : Genotype → PMF Bool := fun g =>
  PMF.ofFintype (fun b => ENNReal.ofReal
    (if b then testQ2 g else 1 - testQ2 g)) (by
    have hq0 := (testQK_mem2 g).1
    have hq1 := sub_nonneg.mpr (testQK_mem2 g).2
    rw [Fintype.sum_bool]
    simp only [Bool.false_eq_true, ite_false, ite_true]
    rw [← ENNReal.ofReal_add hq0 hq1]
    simp)

-- The `p = 1/4` test kernel's `true` masses are `testQ2 g`.
private theorem testK2_toReal_true (g : Genotype) :
    ((testK2 g) true).toReal = testQ2 g := by
  simp only [testK2, PMF.ofFintype_apply, ite_true]
  exact ENNReal.toReal_ofReal (testQK_mem2 g).1

-- Clearing the denominator of `testQ2 g` recovers the scaled product posterior.
private theorem testQ2_mul (g : Genotype) : testQ2 g *
    (referencePrior (1 / 4) (by norm_num) (by norm_num) g).toReal =
    productPosterior testX2 g * (91 / 1280 : ℝ) := by
  have hR : (referencePrior (1 / 4) (by norm_num) (by norm_num) g).toReal ≠ 0 :=
    testRefPrior2_ne_zero g
  simp only [testQ2]
  rw [div_mul_cancel₀ _ hR]

-- The `p = 1/4` non-IBD likelihood is `91/1280`.
private theorem testLikelihood_none2 :
    likelihood (1 / 4) (by norm_num) (by norm_num) testK2 none = 91 / 1280 := by
  have h0 : (0 : ℝ) ≤ 1 / 4 := by norm_num
  have h1 : (1 / 4 : ℝ) ≤ 1 := by norm_num
  have hterm : ∀ g : Genotype, (testK2 g true).toReal *
      (stateLaw (1 / 4) h0 h1 none g).toReal =
      productPosterior testX2 g * (91 / 1280 : ℝ) := by
    intro g
    rw [testK2_toReal_true, show (stateLaw (1 / 4) h0 h1 none g).toReal =
      (referencePrior (1 / 4) h0 h1 g).toReal from rfl]
    exact testQ2_mul g
  change likelihood (1 / 4) h0 h1 testK2 none = 91 / 1280
  simp only [likelihood]
  rw [Finset.sum_congr rfl (fun g _ => hterm g), ← Finset.sum_mul]
  have hsum : ∑ g : Genotype, productPosterior testX2 g = 1 := by
    simp [testX2, productPosterior, dosageFactor, Fintype.sum_prod_type]
    norm_num
  rw [hsum, one_mul]

-- Positivity for the `p = 1/4` instance.
private theorem testH_D2 :
    0 < likelihood (1 / 4) (by norm_num) (by norm_num) testK2 none := by
  rw [testLikelihood_none2]
  norm_num

-- Posterior hypothesis for the `p = 1/4` instance.
private theorem testH_post2 :
    ∀ g, (referencePrior (1 / 4) (by norm_num) (by norm_num) g).toReal *
      (testK2 g true).toReal / likelihood (1 / 4) (by norm_num) (by norm_num) testK2 none =
      productPosterior testX2 g := by
  intro g
  rw [testK2_toReal_true, testLikelihood_none2]
  simp only [testQ2, testRefPrior_toReal2]
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := g
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [testX2, productPosterior, dosageFactor] <;> norm_num

-- The `p = 1/4` non-IBD Bayes score is one.
example : bayesScore (1 / 4) (by norm_num) (by norm_num) testX2 none = 1 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 4) (by norm_num) (by norm_num) testX2
    testX2_1A testX2_1B testX2_2A testX2_2B testK2 testH_D2 testH_post2 none
  simpa using hB

-- State `(true, true)` has Bayes score `5/3` at `p = 1/4`.
example : bayesScore (1 / 4) (by norm_num) (by norm_num) testX2 (some (true, true)) = 5 / 3 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 4) (by norm_num) (by norm_num) testX2
    testX2_1A testX2_1B testX2_2A testX2_2B testK2 testH_D2 testH_post2 (some (true, true))
  rw [hB]
  norm_num [testX2]

-- State `(true, false)` has Bayes score `13/15` at `p = 1/4`.
example : bayesScore (1 / 4) (by norm_num) (by norm_num) testX2 (some (true, false)) = 13 / 15 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 4) (by norm_num) (by norm_num) testX2
    testX2_1A testX2_1B testX2_2A testX2_2B testK2 testH_D2 testH_post2 (some (true, false))
  rw [hB]
  norm_num [testX2]

-- State `(false, true)` has Bayes score `10/9` at `p = 1/4`.
example : bayesScore (1 / 4) (by norm_num) (by norm_num) testX2 (some (false, true)) = 10 / 9 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 4) (by norm_num) (by norm_num) testX2
    testX2_1A testX2_1B testX2_2A testX2_2B testK2 testH_D2 testH_post2 (some (false, true))
  rw [hB]
  norm_num [testX2]

-- State `(false, false)` has Bayes score `44/45` at `p = 1/4`.
example : bayesScore (1 / 4) (by norm_num) (by norm_num) testX2 (some (false, false)) = 44 / 45 := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 4) (by norm_num) (by norm_num) testX2
    testX2_1A testX2_1B testX2_2A testX2_2B testK2 testH_D2 testH_post2 (some (false, false))
  rw [hB]
  norm_num [testX2]

-- The `p = 1/4` non-IBD likelihood is `91/1280`.
example : likelihood (1 / 4) (by norm_num) (by norm_num) testK2 none = 91 / 1280 :=
  testLikelihood_none2

-- Boundary test dosages `((1, 1/4), (1, 1/3))` for the `1 / p` case.
private noncomputable def testX3 : Dosages := ((1, 1 / 4), (1, 1 / 3))

private theorem testX3_1A : testX3.1.1 ∈ Set.Icc 0 1 := by norm_num [testX3, Set.mem_Icc]

private theorem testX3_1B : testX3.1.2 ∈ Set.Icc 0 1 := by norm_num [testX3, Set.mem_Icc]

private theorem testX3_2A : testX3.2.1 ∈ Set.Icc 0 1 := by norm_num [testX3, Set.mem_Icc]

private theorem testX3_2B : testX3.2.2 ∈ Set.Icc 0 1 := by norm_num [testX3, Set.mem_Icc]

-- The boundary product-posterior values lie in `[0, 1]`.
private theorem testQ3_mem (g : Genotype) : productPosterior testX3 g ∈ Set.Icc 0 1 := by
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := g
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [testX3, productPosterior, dosageFactor, Set.mem_Icc] <;> norm_num

-- Test observation kernel for the boundary dosages.
private noncomputable def testK3 : Genotype → PMF Bool := fun g =>
  PMF.ofFintype (fun b => ENNReal.ofReal
    (if b then productPosterior testX3 g else 1 - productPosterior testX3 g)) (by
    have hq0 := (testQ3_mem g).1
    have hq1 := sub_nonneg.mpr (testQ3_mem g).2
    rw [Fintype.sum_bool]
    simp only [Bool.false_eq_true, ite_false, ite_true]
    rw [← ENNReal.ofReal_add hq0 hq1]
    simp)

-- The boundary test kernel's `true` masses are the product-posterior values.
private theorem testK3_toReal_true (g : Genotype) :
    ((testK3 g) true).toReal = productPosterior testX3 g := by
  simp only [testK3, PMF.ofFintype_apply, ite_true]
  exact ENNReal.toReal_ofReal (testQ3_mem g).1

-- The boundary non-IBD likelihood is `1/16`.
private theorem testLikelihood_none3 :
    likelihood (1 / 2) (by norm_num) (by norm_num) testK3 none = 1 / 16 := by
  have h0 : (0 : ℝ) ≤ 1 / 2 := by norm_num
  have h1 : (1 / 2 : ℝ) ≤ 1 := by norm_num
  have hterm : ∀ g : Genotype, (testK3 g true).toReal *
      (stateLaw (1 / 2) h0 h1 none g).toReal = productPosterior testX3 g * (1 / 16 : ℝ) := by
    intro g
    rw [testK3_toReal_true, show (stateLaw (1 / 2) h0 h1 none g).toReal =
      (referencePrior (1 / 2) h0 h1 g).toReal from rfl, testRefPrior_toReal]
  change likelihood (1 / 2) h0 h1 testK3 none = 1 / 16
  simp only [likelihood]
  rw [Finset.sum_congr rfl (fun g _ => hterm g), ← Finset.sum_mul]
  have hsum : ∑ g : Genotype, productPosterior testX3 g = 1 := by
    simp [testX3, productPosterior, dosageFactor, Fintype.sum_prod_type]
    norm_num
  rw [hsum, one_mul]

-- Positivity for the boundary instance.
private theorem testH_D3 :
    0 < likelihood (1 / 2) (by norm_num) (by norm_num) testK3 none := by
  rw [testLikelihood_none3]
  norm_num

-- Posterior hypothesis for the boundary instance.
private theorem testH_post3 :
    ∀ g, (referencePrior (1 / 2) (by norm_num) (by norm_num) g).toReal *
      (testK3 g true).toReal / likelihood (1 / 2) (by norm_num) (by norm_num) testK3 none =
      productPosterior testX3 g := by
  intro g
  rw [testRefPrior_toReal, testK3_toReal_true, testLikelihood_none3]
  ring

-- State `(true, true)` with `x₁A = x₂A = 1` has Bayes score `1 / p`.
example : bayesScore (1 / 2) (by norm_num) (by norm_num) testX3 (some (true, true)) =
    1 / (1 / 2) := by
  obtain ⟨-, hB, -⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX3
    testX3_1A testX3_1B testX3_2A testX3_2B testK3 testH_D3 testH_post3 (some (true, true))
  rw [hB]
  norm_num [testX3]

-- State `(true, true)` with `x₁A = x₂A = 1` has likelihood ratio `1 / p`.
example : likelihood (1 / 2) (by norm_num) (by norm_num) testK3 (some (true, true)) /
    likelihood (1 / 2) (by norm_num) (by norm_num) testK3 none = 1 / (1 / 2) := by
  obtain ⟨-, -, hR⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX3
    testX3_1A testX3_1B testX3_2A testX3_2B testK3 testH_D3 testH_post3 (some (true, true))
  rw [hR]
  norm_num [testX3]

-- State `(true, true)` with `x₁A = x₂A = 1` has likelihood `1/8`.
example : likelihood (1 / 2) (by norm_num) (by norm_num) testK3 (some (true, true)) = 1 / 8 := by
  obtain ⟨hL, hB, -⟩ := likelihood_eq_bayesScore (1 / 2) (by norm_num) (by norm_num) testX3
    testX3_1A testX3_1B testX3_2A testX3_2B testK3 testH_D3 testH_post3 (some (true, true))
  rw [hL, hB, testLikelihood_none3]
  norm_num [testX3]

end DomainsTest.Biology.StatisticalGenetics.HaploidDosageEmission
