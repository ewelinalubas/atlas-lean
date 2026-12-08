/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Domains.Biology.PopulationGenetics.HardyWeinberg
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Haploid-dosage emission likelihoods for IBD states

At a biallelic marker with alternative-allele frequency `p ∈ (0, 1)`, the observed data are
four haploid dosages `x = ((x₁A, x₁B), (x₂A, x₂B))` with each dosage in `[0, 1]` (`Dosages`).
The latent alleles `g = ((g₁A, g₁B), (g₂A, g₂B)) ∈ {0, 1}⁴` (`Genotype`, `true` is the
alternative allele) have the Hardy–Weinberg reference prior `referencePrior p` with
independent Bernoulli masses (`alleleLaw`), and the product-posterior approximation
`productPosterior x g` is the product over the four haplotypes of `x_h` or `1 - x_h`
(`dosageFactor`). The non-IBD state (`none`) uses the reference prior; each IBD state
(`some (i, j)`, `State`) draws the shared allele once and the two unshared alleles
independently from the same population (`stateLaw`, `phasedPair`). `likelihood p K s`
marginalizes an observation kernel `K` over the state's latent-allele law, and `bayesScore p x s`
is the finite Bayes marginalization score `∑ g, P(g | D) / P(g) * P(g | s)`.

## Main result

`likelihood_eq_bayesScore`: for `0 < p < 1`, dosages in `[0, 1]`, and an observation kernel
`K` whose Bayes posterior under the reference prior is the product posterior, marginalizing
under each state gives the positive non-IBD likelihood times its Bayes score. The non-IBD
score is `1`; the score for two haplotypes sharing one population allele is
`xᵢ xⱼ / p + (1 - xᵢ) (1 - xⱼ) / (1 - p)`. The scores are also the likelihood ratios against
non-IBD; in particular state 1 with `x₁A = x₂A = 1` has likelihood ratio `1 / p`. The dosage
bounds are recorded but not needed: the identities hold for all real dosages.

The proof computes explicit Bernoulli masses for the reference prior (a homozygous parent
transmits its allele, so the gamete law is the allele law) and for each IBD state (the two
shared alleles agree, with independent Bernoulli masses), rewrites the observation kernel
through the posterior hypothesis, factors the positive non-IBD likelihood out of each state's
sum, and evaluates the resulting finite sums over the 16 genotypes.

## References

* H. Ringbauer, Y. Huang, A. Akbari, S. Mallick, I. Olalde, N. Patterson and D. Reich,
  "Accurate detection of identity-by-descent segments in human ancient DNA", Nature Genetics 56
  (2024), Methods, "Emission probabilities", Equations 4–8,
  https://doi.org/10.1038/s41588-023-01582-w, PMCID: PMC10786714.
-/

@[expose] public section

namespace WantedExt.Biology.StatisticalGenetics.HaploidDosageEmissionWanted

open scoped ENNReal

/-- Four binary alleles, ordered as `((1A, 1B), (2A, 2B))`; `true` is the alternative allele. -/
abbrev Genotype := (Bool × Bool) × (Bool × Bool)

/-- Four haploid dosages, ordered as `((1A, 1B), (2A, 2B))`. -/
abbrev Dosages := (ℝ × ℝ) × (ℝ × ℝ)

/-- `none` is state 0. States 1–4 are respectively `some (true, true)`,
`some (true, false)`, `some (false, true)`, `some (false, false)`;
`true` selects haplotype A and `false` selects B in each individual. -/
abbrev State := Option (Bool × Bool)

/-- The Bernoulli allele law with alternative-allele frequency `p`. -/
noncomputable def alleleLaw (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : PMF Bool :=
  PMF.ofFintype (fun a => ENNReal.ofReal (if a then p else 1 - p)) (by
    rw [Fintype.sum_bool]
    simp only [Bool.false_eq_true, ite_false, ite_true]
    rw [← ENNReal.ofReal_add hp0 (sub_nonneg.mpr hp1)]
    simp)

/-- The four population alleles: the two individuals are independent, and each has the
Hardy–Weinberg law `offspring G` of random union of gametes from homozygous parents `G` with
allele law `alleleLaw p`. -/
noncomputable def referencePrior (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : PMF Genotype :=
  MathlibExt.Biology.PopulationGenetics.HardyWeinberg.iidGenotype
    (MathlibExt.Biology.PopulationGenetics.HardyWeinberg.offspring
      ((alleleLaw p hp0 hp1).map fun a => (a, a)))

/-- Place the shared allele in haplotype A when `isA` is true, and in B otherwise. -/
def phasedPair (isA shared unshared : Bool) : Bool × Bool :=
  if isA then (shared, unshared) else (unshared, shared)

/-- The non-IBD state uses the population prior. An IBD state draws its shared allele once,
and draws the two unshared alleles independently from the same population. -/
noncomputable def stateLaw (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : State → PMF Genotype
  | none => referencePrior p hp0 hp1
  | some (i, j) =>
    (alleleLaw p hp0 hp1).bind fun a =>
      (alleleLaw p hp0 hp1).bind fun b =>
        (alleleLaw p hp0 hp1).map fun c => (phasedPair i a b, phasedPair j a c)

/-- A Bernoulli posterior factor for an already-given haploid dosage `x`: `x` when the allele
is the alternative allele (`true`), and `1 - x` otherwise. -/
def dosageFactor (x : ℝ) (a : Bool) : ℝ := if a then x else 1 - x

/-- The product-posterior approximation for the four latent alleles: the product over the four
haplotypes `h` of `x_h` if `g_h` is the alternative allele and `1 - x_h` otherwise. -/
def productPosterior (x : Dosages) (g : Genotype) : ℝ :=
  dosageFactor x.1.1 g.1.1 * dosageFactor x.1.2 g.1.2 *
    dosageFactor x.2.1 g.2.1 * dosageFactor x.2.2 g.2.2

/-- Marginalize the conditional observation law over the state's latent-allele law.
`K g true` is the probability of the given observation conditional on `g`;
`false` collects the other observations. -/
noncomputable def likelihood (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (K : Genotype → PMF Bool) (s : State) : ℝ :=
  ∑ g, (K g true).toReal * (stateLaw p hp0 hp1 s g).toReal

/-- The finite Bayes marginalization score after removing the observation factor: the sum over
the 16 genotypes `g` of `P(g | D) / P(g) * P(g | s)`, where `P(g | D)` is the product posterior,
`P(g)` the reference prior and `P(g | s)` the state's latent-allele law. -/
noncomputable def bayesScore (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (x : Dosages) (s : State) : ℝ :=
  ∑ g, productPosterior x g / (referencePrior p hp0 hp1 g).toReal *
    (stateLaw p hp0 hp1 s g).toReal

-- Masses of the Bernoulli allele law.
private theorem alleleLaw_toReal (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (a : Bool) :
    ((alleleLaw p hp0 hp1) a).toReal = if a then p else 1 - p := by
  cases a
  · simp only [alleleLaw, PMF.ofFintype_apply, Bool.false_eq_true, ite_false]
    exact ENNReal.toReal_ofReal (sub_nonneg.mpr hp1)
  · simp only [alleleLaw, PMF.ofFintype_apply, ite_true]
    exact ENNReal.toReal_ofReal hp0

-- A homozygous parent transmits its allele with probability one.
private theorem transmit_diag (a : Bool) :
    MathlibExt.Biology.PopulationGenetics.HardyWeinberg.transmit (a, a) = PMF.pure a := by
  apply PMF.ext
  intro b
  cases a <;> cases b <;>
    simp [MathlibExt.Biology.PopulationGenetics.HardyWeinberg.transmit_apply,
      PMF.pure_apply, ENNReal.inv_two_add_inv_two]

-- The gamete law of homozygous parents with allele law `alleleLaw p` is `alleleLaw p`.
private theorem gamete_map_diag (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) :
    MathlibExt.Biology.PopulationGenetics.HardyWeinberg.gamete
        ((alleleLaw p hp0 hp1).map fun a => (a, a)) = alleleLaw p hp0 hp1 := by
  have hmap : ∀ x y : Bool, ((alleleLaw p hp0 hp1).map fun c => (c, c)) (x, y) =
      if x = y then (alleleLaw p hp0 hp1) x else 0 := by
    intro x y
    simp only [PMF.map_apply, tsum_fintype, Fintype.sum_bool]
    cases x <;> cases y <;> simp
  apply PMF.ext
  intro a
  rw [MathlibExt.Biology.PopulationGenetics.HardyWeinberg.gamete_apply]
  simp only [hmap, Fintype.sum_bool]
  cases a <;> simp [← add_mul, ENNReal.inv_two_add_inv_two]

-- The reference prior has independent Bernoulli masses.
private theorem referencePrior_toReal (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (g : Genotype) :
    ((referencePrior p hp0 hp1) g).toReal =
      (if g.1.1 then p else 1 - p) * (if g.1.2 then p else 1 - p) *
        (if g.2.1 then p else 1 - p) * (if g.2.2 then p else 1 - p) := by
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := g
  simp only [referencePrior,
    MathlibExt.Biology.PopulationGenetics.HardyWeinberg.iidGenotype_apply,
    MathlibExt.Biology.PopulationGenetics.HardyWeinberg.offspring_apply]
  rw [gamete_map_diag]
  simp only [ENNReal.toReal_mul, alleleLaw_toReal]
  ring

-- `toReal` of a `bind` over `Bool`.
private theorem bind_toReal_Bool (m : PMF Bool) (q : Bool → PMF Genotype) (g : Genotype) :
    ((m.bind q) g).toReal =
      (m true).toReal * ((q true) g).toReal + (m false).toReal * ((q false) g).toReal := by
  rw [PMF.bind_apply,
    ENNReal.tsum_toReal_eq (fun a =>
      ENNReal.mul_ne_top (PMF.apply_ne_top _ _) (PMF.apply_ne_top _ _)),
    tsum_fintype, Fintype.sum_bool]
  simp only [ENNReal.toReal_mul]

-- `toReal` of a `map` over `Bool`.
private theorem map_toReal_Bool (m : PMF Bool) (f : Bool → Genotype) (g : Genotype) :
    ((m.map f) g).toReal =
      (if g = f true then (m true).toReal else 0) +
        (if g = f false then (m false).toReal else 0) := by
  rw [← PMF.bind_pure_comp, bind_toReal_Bool]
  simp only [Function.comp_apply, PMF.pure_apply, apply_ite ENNReal.toReal,
    ENNReal.toReal_one, ENNReal.toReal_zero, mul_ite, mul_one, mul_zero]

-- Masses of an IBD state: the two shared alleles agree, with independent Bernoulli masses.
private theorem stateLaw_some_toReal (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (i j : Bool) (g : Genotype) :
    ((stateLaw p hp0 hp1 (some (i, j))) g).toReal =
      if (if i then g.1.1 else g.1.2) = (if j then g.2.1 else g.2.2)
      then (if (if i then g.1.1 else g.1.2) then p else 1 - p) *
        (if (if i then g.1.2 else g.1.1) then p else 1 - p) *
        (if (if j then g.2.2 else g.2.1) then p else 1 - p)
      else 0 := by
  simp only [stateLaw, bind_toReal_Bool, map_toReal_Bool, alleleLaw_toReal]
  cases i <;> cases j <;> obtain ⟨⟨a1, b1⟩, ⟨a2, b2⟩⟩ := g
  all_goals cases a1 <;> cases b1 <;> cases a2 <;> cases b2 <;> simp [phasedPair] <;> ring

/-- **Haploid-dosage emission likelihoods**: for `0 < p < 1` and four dosages in `[0,1]`,
assume that Bayes conditioning under the independent population prior and observation kernel
`K` has the four-factor product posterior. Marginalizing under each IBD state gives the same
positive observation factor times its Bayes score. The non-IBD score is one; the score for
haplotypes sharing one population allele is `xᵢ xⱼ / p + (1 - xᵢ) (1 - xⱼ) / (1 - p)`.
These scores are also the likelihood ratios against non-IBD. In particular, state 1 with
`x₁A = x₂A = 1` has likelihood ratio `1 / p`.

Source: H. Ringbauer, Y. Huang, A. Akbari, S. Mallick, I. Olalde, N. Patterson and D. Reich,
"Accurate detection of identity-by-descent segments in human ancient DNA", Nature Genetics 56
(2024), Methods, "Emission probabilities", Equations 4–8,
https://doi.org/10.1038/s41588-023-01582-w, PMCID: PMC10786714. -/
public theorem likelihood_eq_bayesScore (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1)
    (x : Dosages) (hx1A : x.1.1 ∈ Set.Icc 0 1) (hx1B : x.1.2 ∈ Set.Icc 0 1)
    (hx2A : x.2.1 ∈ Set.Icc 0 1) (hx2B : x.2.2 ∈ Set.Icc 0 1)
    (K : Genotype → PMF Bool) (hD : 0 < likelihood p hp0.le hp1.le K none)
    (hposterior : ∀ g,
      (referencePrior p hp0.le hp1.le g).toReal * (K g true).toReal /
        likelihood p hp0.le hp1.le K none = productPosterior x g) :
    ∀ s : State,
      let score := match s with
        | none => (1 : ℝ)
        | some (i, j) =>
          let xi := if i then x.1.1 else x.1.2
          let xj := if j then x.2.1 else x.2.2
          xi * xj / p + (1 - xi) * (1 - xj) / (1 - p)
      likelihood p hp0.le hp1.le K s =
          likelihood p hp0.le hp1.le K none * bayesScore p hp0.le hp1.le x s ∧
        bayesScore p hp0.le hp1.le x s = score ∧
        likelihood p hp0.le hp1.le K s / likelihood p hp0.le hp1.le K none = score
    := by
  -- The dosage bounds are not needed: the identities hold for all real dosages.
  have _ := hx1A
  have _ := hx1B
  have _ := hx2A
  have _ := hx2B
  have hp0' : p ≠ 0 := hp0.ne'
  have hp1' : (1 : ℝ) - p ≠ 0 := ne_of_gt (sub_pos.mpr hp1)
  have hF : ∀ b : Bool, (if b then p else 1 - p) ≠ 0 := by
    intro b
    cases b
    · simpa using hp1'
    · simpa using hp0'
  have hR : ∀ g : Genotype, (referencePrior p hp0.le hp1.le g).toReal ≠ 0 := by
    intro g
    rw [referencePrior_toReal]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (hF _) (hF _)) (hF _)) (hF _)
  have hL0 : likelihood p hp0.le hp1.le K none ≠ 0 := ne_of_gt hD
  have hK : ∀ g : Genotype, (K g true).toReal =
      productPosterior x g * likelihood p hp0.le hp1.le K none /
        (referencePrior p hp0.le hp1.le g).toReal := by
    intro g
    have hpg := hposterior g
    rw [div_eq_iff hL0] at hpg
    rw [eq_div_iff (hR g), mul_comm ((K g true).toReal)]
    exact hpg
  have hA : ∀ s : State, likelihood p hp0.le hp1.le K s =
      likelihood p hp0.le hp1.le K none * bayesScore p hp0.le hp1.le x s := by
    intro s
    conv_lhs => unfold likelihood
    conv_rhs => unfold bayesScore
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro g _
    rw [hK g]
    ring
  have hB0 : bayesScore p hp0.le hp1.le x none = 1 := by
    have hterm : ∀ g : Genotype, productPosterior x g /
        (referencePrior p hp0.le hp1.le g).toReal *
        (stateLaw p hp0.le hp1.le none g).toReal = productPosterior x g := by
      intro g
      rw [show (stateLaw p hp0.le hp1.le none g).toReal =
        (referencePrior p hp0.le hp1.le g).toReal from rfl]
      exact div_mul_cancel₀ _ (hR g)
    simp only [bayesScore]
    rw [Finset.sum_congr rfl (fun g _ => hterm g)]
    simp only [productPosterior, dosageFactor, Fintype.sum_prod_type, Fintype.sum_bool,
      Bool.false_eq_true, ite_false, ite_true]
    ring
  have hB1 : ∀ i j : Bool, bayesScore p hp0.le hp1.le x (some (i, j)) =
      (if i then x.1.1 else x.1.2) * (if j then x.2.1 else x.2.2) / p +
        (1 - (if i then x.1.1 else x.1.2)) * (1 - (if j then x.2.1 else x.2.2)) /
        (1 - p) := by
    intro i j
    cases i <;> cases j <;>
      simp [bayesScore, referencePrior_toReal, stateLaw_some_toReal,
        Fintype.sum_prod_type, productPosterior, dosageFactor] <;>
      field_simp [hp0', hp1'] <;> ring
  have hC : ∀ s : State, ∀ score : ℝ, bayesScore p hp0.le hp1.le x s = score →
      likelihood p hp0.le hp1.le K s / likelihood p hp0.le hp1.le K none = score := by
    intro s score hBs
    rw [hA s, hBs, mul_div_cancel_left₀ _ hL0]
  intro s
  cases s with
  | none =>
    change likelihood p hp0.le hp1.le K none =
          likelihood p hp0.le hp1.le K none * bayesScore p hp0.le hp1.le x none ∧
        bayesScore p hp0.le hp1.le x none = 1 ∧
        likelihood p hp0.le hp1.le K none / likelihood p hp0.le hp1.le K none = 1
    exact ⟨hA none, hB0, hC none 1 hB0⟩
  | some ij =>
    obtain ⟨i, j⟩ := ij
    change likelihood p hp0.le hp1.le K (some (i, j)) =
          likelihood p hp0.le hp1.le K none *
            bayesScore p hp0.le hp1.le x (some (i, j)) ∧
        bayesScore p hp0.le hp1.le x (some (i, j)) =
          (if i then x.1.1 else x.1.2) * (if j then x.2.1 else x.2.2) / p +
            (1 - (if i then x.1.1 else x.1.2)) * (1 - (if j then x.2.1 else x.2.2)) /
            (1 - p) ∧
        likelihood p hp0.le hp1.le K (some (i, j)) /
            likelihood p hp0.le hp1.le K none =
          (if i then x.1.1 else x.1.2) * (if j then x.2.1 else x.2.2) / p +
            (1 - (if i then x.1.1 else x.1.2)) * (1 - (if j then x.2.1 else x.2.2)) /
            (1 - p)
    exact ⟨hA _, hB1 i j, hC _ _ (hB1 i j)⟩

end WantedExt.Biology.StatisticalGenetics.HaploidDosageEmissionWanted
