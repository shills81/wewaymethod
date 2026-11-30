/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
WE > ME™, The WE Way™ and Turn ME into WE™ are trademarks; used here exactly as listed.

WE is α (Theorem 14 in the paper): the WE weight and the altruism weight are the same thing.

Game theorists model altruism by adding a weight `a` on other people's payoffs to a person's
own payoff: `Alt a = ME + a · WE-part` (Ledyard 1995; Chen, de Keijzer, Kempe and Schäfer
2014 write the same thing as `(1 − β)·own + β·group total`). The WEWay Method writes
`(1 − α)·ME + α·WE`. This file proves the two are one model in two coordinates:

  * `we_eq_alt`, `alt_eq_we`: each WE payoff is a positive multiple of an altruism payoff,
    with `a = α / (1 − α)`, and back again with `α = a / (1 + a)`.
  * `we_le_iff`, `same_stable`, `same_stable_alt`: so every person ranks every pair of
    outcomes the same way in both models, and the stable outcomes are exactly the same.
  * `toWE_toAlt`, `toAlt_toWE`: the two conversions undo each other.
  * `more_we_more_altruism`: more WE always means more altruism, and the other way round.
  * `no_altruism_without_we`: a person is an altruist (a > 0) exactly when they have WE (α > 0).
    Shills: "you cannot be an altruist without WE."
  * `fifty_fifty_is_full_altruism`: the 50/50 point α = 1/2 is altruism weight a = 1, what
    Chen, de Keijzer, Kempe and Schäfer call fully altruistic in a two-person game.
  * `pure_we_has_no_altruism_weight`: the one place the models differ. Pure WE (α = 1, no ME
    at all) matches no altruism weight: altruism always keeps the person's own payoff in.

`m` is a person's own (ME) payoff and `o` is what they count for others (the WE part: the
other person's payoff in a two-person game, or the average of the others in a group).

Status: verified 2026-11-30. Compiles in Lean 4.33.1 with Mathlib (formal-conjectures, full
header); every theorem depends only on the standard axioms (propext, Classical.choice,
Quot.sound); no sorry.
-/
module

public import FormalConjecturesUtil

@[expose] public section

namespace WEWay.Altruism

/-- The WEWay Method's payoff: weight `1 − α` on ME and `α` on WE. -/
def WE (α m o : ℝ) : ℝ := (1 - α) * m + α * o

/-- The altruism payoff used in game theory: own payoff plus `a` times the others' part. -/
def Alt (a m o : ℝ) : ℝ := m + a * o

/-- The two-person form of Chen, de Keijzer, Kempe and Schäfer: `(1 − β)` on own payoff,
`β` on the group total `m + o`. -/
def CKKS (β m o : ℝ) : ℝ := (1 - β) * m + β * (m + o)

/-- From WE weight to altruism weight. -/
noncomputable def toAlt (α : ℝ) : ℝ := α / (1 - α)

/-- From altruism weight to WE weight. -/
noncomputable def toWE (a : ℝ) : ℝ := a / (1 + a)

lemma inv_one_sub {α : ℝ} (hα : α < 1) : (1 - α) * (1 - α)⁻¹ = 1 :=
  mul_inv_cancel₀ (by linarith)

lemma inv_one_add {a : ℝ} (ha : -1 < a) : (1 + a) * (1 + a)⁻¹ = 1 :=
  mul_inv_cancel₀ (by linarith)

/-- Every WE payoff is a positive multiple (`1 − α`) of the altruism payoff with
`a = α / (1 − α)`. -/
theorem we_eq_alt {α : ℝ} (hα : α < 1) (m o : ℝ) :
    WE α m o = (1 - α) * Alt (toAlt α) m o := by
  have h := inv_one_sub hα
  unfold WE Alt toAlt
  rw [div_eq_mul_inv]
  linear_combination (-(α * o)) * h

/-- Every altruism payoff (a > −1) is a positive multiple (`1 + a`) of the WE payoff with
`α = a / (1 + a)`. -/
theorem alt_eq_we {a : ℝ} (ha : -1 < a) (m o : ℝ) :
    Alt a m o = (1 + a) * WE (toWE a) m o := by
  have h := inv_one_add ha
  unfold WE Alt toWE
  rw [div_eq_mul_inv]
  linear_combination (a * (m - o)) * h

/-- Same ranking of any two outcomes: WE weight α and altruism weight `α / (1 − α)`. -/
theorem we_le_iff {α : ℝ} (hα : α < 1) (m o m' o' : ℝ) :
    WE α m o ≤ WE α m' o' ↔ Alt (toAlt α) m o ≤ Alt (toAlt α) m' o' := by
  rw [we_eq_alt hα, we_eq_alt hα]
  have hpos : 0 < 1 - α := by linarith
  constructor
  · intro h
    exact le_of_mul_le_mul_left h hpos
  · intro h
    exact mul_le_mul_of_nonneg_left h hpos.le

/-- Same ranking of any two outcomes: altruism weight `a` and WE weight `a / (1 + a)`. -/
theorem alt_le_iff {a : ℝ} (ha : -1 < a) (m o m' o' : ℝ) :
    Alt a m o ≤ Alt a m' o' ↔ WE (toWE a) m o ≤ WE (toWE a) m' o' := by
  rw [alt_eq_we ha, alt_eq_we ha m' o']
  have hpos : 0 < 1 + a := by linarith
  constructor
  · intro h
    exact le_of_mul_le_mul_left h hpos
  · intro h
    exact mul_le_mul_of_nonneg_left h hpos.le

variable {ι X : Type*}

/-- An outcome `x` is stable for the payoffs `V` if no person `i` can do better for
themselves by any change `y` they can make alone (`D i x` lists those changes). -/
def IsStable (V : ι → X → ℝ) (D : ι → X → Set X) (x : X) : Prop :=
  ∀ i, ∀ y ∈ D i x, V i y ≤ V i x

/-- In any game, with any number of people, the outcomes that are stable under WE weight
α are exactly the outcomes stable under altruism weight `α / (1 − α)`. -/
theorem same_stable {α : ℝ} (hα : α < 1) (u o : ι → X → ℝ) (D : ι → X → Set X) (x : X) :
    IsStable (fun i x => WE α (u i x) (o i x)) D x ↔
      IsStable (fun i x => Alt (toAlt α) (u i x) (o i x)) D x := by
  constructor
  · intro h i y hy
    exact (we_le_iff hα _ _ _ _).1 (h i y hy)
  · intro h i y hy
    exact (we_le_iff hα _ _ _ _).2 (h i y hy)

/-- And back: stable under altruism weight `a` exactly when stable under WE weight
`a / (1 + a)`. -/
theorem same_stable_alt {a : ℝ} (ha : -1 < a) (u o : ι → X → ℝ) (D : ι → X → Set X)
    (x : X) :
    IsStable (fun i x => Alt a (u i x) (o i x)) D x ↔
      IsStable (fun i x => WE (toWE a) (u i x) (o i x)) D x := by
  constructor
  · intro h i y hy
    exact (alt_le_iff ha _ _ _ _).1 (h i y hy)
  · intro h i y hy
    exact (alt_le_iff ha _ _ _ _).2 (h i y hy)

/-- Going from WE to altruism and back gives the same WE weight. -/
theorem toWE_toAlt {α : ℝ} (hα : α < 1) : toWE (toAlt α) = α := by
  have h := inv_one_sub hα
  have e : 1 + α * (1 - α)⁻¹ = (1 - α)⁻¹ := by linear_combination (-1 : ℝ) * h
  unfold toWE toAlt
  simp only [div_eq_mul_inv]
  rw [e, inv_inv]
  linear_combination α * h

/-- Going from altruism to WE and back gives the same altruism weight. -/
theorem toAlt_toWE {a : ℝ} (ha : -1 < a) : toAlt (toWE a) = a := by
  have h := inv_one_add ha
  have e : 1 - a * (1 + a)⁻¹ = (1 + a)⁻¹ := by linear_combination (-1 : ℝ) * h
  unfold toWE toAlt
  simp only [div_eq_mul_inv]
  rw [e, inv_inv]
  linear_combination a * h

/-- More WE always means more altruism. -/
theorem more_we_more_altruism {α β : ℝ} (hab : α < β) (hb : β < 1) :
    toAlt α < toAlt β := by
  have ha : α < 1 := lt_trans hab hb
  have hp := inv_one_sub ha
  have hq := inv_one_sub hb
  have p0 : 0 < (1 - α)⁻¹ := inv_pos.2 (by linarith)
  have q0 : 0 < (1 - β)⁻¹ := inv_pos.2 (by linarith)
  -- q - p = p q (β - α) > 0
  have key : (1 - β)⁻¹ - (1 - α)⁻¹ = (1 - α)⁻¹ * (1 - β)⁻¹ * (β - α) := by
    linear_combination (-(1 - β)⁻¹) * hp + (1 - α)⁻¹ * hq
  have hpos : 0 < (1 - α)⁻¹ * (1 - β)⁻¹ * (β - α) := mul_pos (mul_pos p0 q0) (sub_pos.2 hab)
  have ea : α * (1 - α)⁻¹ = (1 - α)⁻¹ - 1 := by linear_combination (-1 : ℝ) * hp
  have eb : β * (1 - β)⁻¹ = (1 - β)⁻¹ - 1 := by linear_combination (-1 : ℝ) * hq
  unfold toAlt
  simp only [div_eq_mul_inv]
  rw [ea, eb]
  linarith

/-- And more altruism always means more WE. -/
theorem more_altruism_more_we {a b : ℝ} (ha : -1 < a) (hab : a < b) :
    toWE a < toWE b := by
  have hb : -1 < b := lt_trans ha hab
  have hwa : toWE a < 1 := by
    have h := inv_one_add ha
    have p0 : 0 < (1 + a)⁻¹ := inv_pos.2 (by linarith)
    have e : a * (1 + a)⁻¹ = 1 - (1 + a)⁻¹ := by linear_combination h
    unfold toWE; rw [div_eq_mul_inv, e]; linarith
  have hwb : toWE b < 1 := by
    have h := inv_one_add hb
    have q0 : 0 < (1 + b)⁻¹ := inv_pos.2 (by linarith)
    have e : b * (1 + b)⁻¹ = 1 - (1 + b)⁻¹ := by linear_combination h
    unfold toWE; rw [div_eq_mul_inv, e]; linarith
  rcases lt_trichotomy (toWE a) (toWE b) with h | h | h
  · exact h
  · have := congrArg toAlt h
    rw [toAlt_toWE ha, toAlt_toWE hb] at this
    linarith
  · have := more_we_more_altruism h hwa
    rw [toAlt_toWE ha, toAlt_toWE hb] at this
    linarith

/-- You cannot be an altruist without WE: altruism weight is positive exactly when the WE
weight is positive. -/
theorem no_altruism_without_we {α : ℝ} (hα : α < 1) : 0 < toAlt α ↔ 0 < α := by
  have p0 : 0 < (1 - α)⁻¹ := inv_pos.2 (by linarith)
  have hp := inv_one_sub hα
  have hpos : 0 < 1 - α := by linarith
  have e : α = α * (1 - α)⁻¹ * (1 - α) := by linear_combination (-α) * hp
  unfold toAlt
  rw [div_eq_mul_inv]
  constructor
  · intro h
    rw [e]
    exact mul_pos h hpos
  · intro h
    exact mul_pos h p0

/-- Pure ME (α = 0) is no altruism (a = 0). -/
theorem pure_me_is_selfish : toAlt 0 = 0 := by
  unfold toAlt; simp

/-- The 50/50 point is altruism weight 1. -/
theorem fifty_fifty_is_full_altruism : toAlt (1 / 2) = 1 := by
  unfold toAlt; norm_num

/-- The Chen, de Keijzer, Kempe and Schäfer form is the altruism form. -/
theorem ckks_eq_alt (β m o : ℝ) : CKKS β m o = Alt β m o := by
  unfold CKKS Alt; ring

/-- At 50/50 the WE payoff is half the "fully altruistic" (β = 1) payoff, so it ranks
every outcome by the group total, exactly as a fully altruistic person does. -/
theorem we_half_eq_ckks_one (m o : ℝ) : WE (1 / 2) m o = (1 / 2) * CKKS 1 m o := by
  unfold WE CKKS; ring

/-- Where the two models differ: pure WE (α = 1) matches no altruism weight. Here pure WE is
indifferent between two outcomes, while every altruism weight strictly prefers one, because
altruism always keeps the person's own payoff in. -/
theorem pure_we_has_no_altruism_weight :
    ∃ m o m' o' : ℝ, WE 1 m o = WE 1 m' o' ∧ ∀ a : ℝ, Alt a m o < Alt a m' o' := by
  refine ⟨0, 0, 1, 0, ?_, ?_⟩
  · unfold WE; norm_num
  · intro a; unfold Alt; norm_num

end WEWay.Altruism
