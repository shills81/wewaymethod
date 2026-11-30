/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
The WE Way™ and WE > ME™ are trademarks; used here exactly as listed.

Measuring WE in real people: from a Social Value Orientation (SVO) angle to the WE weight α.

Psychologists measure how much weight a person puts on another person's payoff with the SVO
angle θ (Griesinger and Livingston 1973; the ring measure of Liebrand 1984; the slider
measure of Murphy, Ackermann and Handgraaf 2011). Put the person's own payoff on the x-axis
and the other person's on the y-axis: θ is the direction of the person's choices, so
tan θ is the slope. This file connects that slope to the WE weight α of the WEWay Method,
`W = (1 − α)·ME + α·WE`.

  * `ring_choice`, `ring_choice_on_ring`, `ring_choice_slope`: on the ring (every split
    with x² + y² = 1), a person with WE weight α chooses the point in direction (1 − α, α).
    So their SVO slope tan θ is α / (1 − α), the same formula as the altruism weight a in
    `WEWayAltruism.lean` (Theorem 14).
  * `toWE_slope`, `slope_toWE`: α = t / (1 + t) and t = α / (1 − α) undo each other.
  * `fifty_fifty_is_45`, `angle_half`: α = 1/2 is slope 1, the 45° line, π/4.
  * `slope_one_iff`: and α = 1/2 is the only WE weight that gives the 45° line.
  * `more_we_larger_angle`: more WE always means a larger SVO angle.
  * `mirror`: reflecting a choice across the 45° line (swapping ME and WE) turns WE weight
    α into 1 − α.
  * `slider_ceiling`, `slider_floor`: the slider measure's two extreme scores, 61.39° and
    −16.26°, are slopes 11/6 and −7/24, which read as α = 11/17 ≈ 0.647 and α = −7/17.
  * `fifty_fifty_on_slider`: a 50/50 person (who maximizes the joint total) on the
    published slider items scores slope 168/193 or 193/168 (about 41.0° or 49.0°, because
    the published items are rounded to whole numbers). These read as α = 168/361 and
    α = 193/361, mirror images that average exactly 1/2.

The theorems cover the model: a person who chooses by a fixed WE weight. Whether real people
choose that way is what the study tests.

Status: verified 2026-11-30. Compiles in Lean 4.33.1 with Mathlib (formal-conjectures, full header); every theorem depends only on the standard axioms (propext, Classical.choice, Quot.sound); no sorry.
-/
module

public import FormalConjecturesUtil

@[expose] public section

namespace WEWay.SVO

/-- The SVO slope (tan θ) of a person with WE weight α. -/
noncomputable def slope (α : ℝ) : ℝ := α / (1 - α)

/-- From an SVO slope t = tan θ back to the WE weight. -/
noncomputable def toWE (t : ℝ) : ℝ := t / (1 + t)

/-- The SVO angle θ (in radians) of a person with WE weight α. -/
noncomputable def angle (α : ℝ) : ℝ := Real.arctan (slope α)

/-- The length of the direction (1 − α, α). -/
noncomputable def len (α : ℝ) : ℝ := Real.sqrt ((1 - α) ^ 2 + α ^ 2)

lemma len_sq_pos (α : ℝ) : 0 < (1 - α) ^ 2 + α ^ 2 := by
  nlinarith [sq_nonneg (2 * α - 1)]

lemma len_pos (α : ℝ) : 0 < len α := Real.sqrt_pos.2 (len_sq_pos α)

lemma len_sq (α : ℝ) : len α ^ 2 = (1 - α) ^ 2 + α ^ 2 := Real.sq_sqrt (len_sq_pos α).le

/-- On the ring, the point in direction (1 − α, α) is the best a person with WE weight α
can choose: no split with x² + y² = 1 gives them more. -/
theorem ring_choice (α x y : ℝ) (h : x ^ 2 + y ^ 2 = 1) :
    (1 - α) * x + α * y ≤ (1 - α) * ((1 - α) / len α) + α * (α / len α) := by
  have hN := len_sq α
  have hNpos := len_pos α
  have rhs : (1 - α) * ((1 - α) / len α) + α * (α / len α) = len α := by
    calc (1 - α) * ((1 - α) / len α) + α * (α / len α)
        = ((1 - α) ^ 2 + α ^ 2) / len α := by ring
      _ = len α ^ 2 / len α := by rw [hN]
      _ = len α := by rw [sq, mul_div_assoc, div_self hNpos.ne', mul_one]
  rw [rhs]
  have key : ((1 - α) * x + α * y) ^ 2 + ((1 - α) * y - α * x) ^ 2
      = ((1 - α) ^ 2 + α ^ 2) * (x ^ 2 + y ^ 2) := by ring
  rw [h, mul_one] at key
  have cs : ((1 - α) * x + α * y) ^ 2 ≤ (1 - α) ^ 2 + α ^ 2 := by
    nlinarith [sq_nonneg ((1 - α) * y - α * x)]
  exact le_trans (le_abs_self _) (Real.abs_le_sqrt cs)

/-- That best point is on the ring. -/
theorem ring_choice_on_ring (α : ℝ) :
    ((1 - α) / len α) ^ 2 + (α / len α) ^ 2 = 1 := by
  rw [div_pow, div_pow, len_sq α, ← add_div, div_self (len_sq_pos α).ne']

/-- And its slope is α / (1 − α): the y-coordinate is `slope α` times the x-coordinate. -/
theorem ring_choice_slope {α : ℝ} (hα : α < 1) :
    α / len α = slope α * ((1 - α) / len α) := by
  have h : (1 - α) * (1 - α)⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  unfold slope
  simp only [div_eq_mul_inv]
  linear_combination (-(α * (len α)⁻¹)) * h

/-- Slope back to WE weight gives the same WE weight. -/
theorem toWE_slope {α : ℝ} (hα : α < 1) : toWE (slope α) = α := by
  have h : (1 - α) * (1 - α)⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have e : 1 + α * (1 - α)⁻¹ = (1 - α)⁻¹ := by linear_combination (-1 : ℝ) * h
  unfold toWE slope
  simp only [div_eq_mul_inv]
  rw [e, inv_inv]
  linear_combination α * h

/-- WE weight back to slope gives the same slope (any slope above −1, that is any angle
above −45°). -/
theorem slope_toWE {t : ℝ} (ht : -1 < t) : slope (toWE t) = t := by
  have h : (1 + t) * (1 + t)⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have e : 1 - t * (1 + t)⁻¹ = (1 + t)⁻¹ := by linear_combination (-1 : ℝ) * h
  unfold toWE slope
  simp only [div_eq_mul_inv]
  rw [e, inv_inv]
  linear_combination t * h

/-- The 50/50 point is slope 1: the 45° line. -/
theorem fifty_fifty_is_45 : slope (1 / 2) = 1 := by
  unfold slope; norm_num

/-- The 50/50 point is the angle π/4 (45°). -/
theorem angle_half : angle (1 / 2) = Real.pi / 4 := by
  unfold angle; rw [fifty_fifty_is_45, Real.arctan_one]

/-- The 45° line belongs to the 50/50 point and to no other WE weight. -/
theorem slope_one_iff {α : ℝ} (hα : α < 1) : slope α = 1 ↔ α = 1 / 2 := by
  unfold slope
  rw [div_eq_iff (sub_ne_zero.2 (ne_of_gt hα))]
  constructor <;> intro h <;> linarith

/-- More WE means a steeper slope. -/
theorem more_we_steeper {α β : ℝ} (hab : α < β) (hb : β < 1) : slope α < slope β := by
  have ha : α < 1 := lt_trans hab hb
  have hp : (1 - α) * (1 - α)⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have hq : (1 - β) * (1 - β)⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have p0 : 0 < (1 - α)⁻¹ := inv_pos.2 (by linarith)
  have q0 : 0 < (1 - β)⁻¹ := inv_pos.2 (by linarith)
  have key : (1 - β)⁻¹ - (1 - α)⁻¹ = (1 - α)⁻¹ * (1 - β)⁻¹ * (β - α) := by
    linear_combination (-(1 - β)⁻¹) * hp + (1 - α)⁻¹ * hq
  have hpos : 0 < (1 - α)⁻¹ * (1 - β)⁻¹ * (β - α) :=
    mul_pos (mul_pos p0 q0) (sub_pos.2 hab)
  have ea : α * (1 - α)⁻¹ = (1 - α)⁻¹ - 1 := by linear_combination (-1 : ℝ) * hp
  have eb : β * (1 - β)⁻¹ = (1 - β)⁻¹ - 1 := by linear_combination (-1 : ℝ) * hq
  unfold slope
  simp only [div_eq_mul_inv]
  rw [ea, eb]
  linarith

/-- More WE always means a larger SVO angle. -/
theorem more_we_larger_angle {α β : ℝ} (hab : α < β) (hb : β < 1) : angle α < angle β := by
  unfold angle
  exact Real.arctan_strictMono (more_we_steeper hab hb)

/-- Mirror: reflecting a choice across the 45° line (slope t becomes 1/t, ME and WE swap
places) turns WE weight α into 1 − α. -/
theorem mirror {t : ℝ} (ht : 0 < t) : toWE t + toWE (1 / t) = 1 := by
  have h0 : t ≠ 0 := ne_of_gt ht
  have h1 : 1 + t ≠ 0 := ne_of_gt (by linarith)
  have h2 : t + 1 ≠ 0 := ne_of_gt (by linarith)
  unfold toWE
  field_simp
  ring

/-- The slider's top score (61.39°): an altruist's average choice is (70, 86 2/3), which is
slope 11/6 measured from the slider's center (50, 50). -/
theorem slider_ceiling_slope :
    (((85 + 50 + 100 + 100 + 100 + 85) / 6 - 50) : ℝ) /
      ((85 + 100 + 50 + 50 + 50 + 85) / 6 - 50) = 11 / 6 := by
  norm_num

/-- That top score reads as WE weight 11/17 (about 0.647). The slider cannot score a WE
weight higher than this. -/
theorem slider_ceiling : toWE (11 / 6) = 11 / 17 := by
  unfold toWE; norm_num

/-- The slider's bottom score (−16.26°): a competitor's average choice is (90, 38 1/3),
which is slope −7/24. -/
theorem slider_floor_slope :
    (((15 + 15 + 85 + 15 + 50 + 50) / 6 - 50) : ℝ) /
      ((85 + 85 + 85 + 85 + 100 + 100) / 6 - 50) = -7 / 24 := by
  norm_num

/-- That bottom score reads as WE weight −7/17: below pure ME (a competitive person, who
counts the other person's payoff against them). -/
theorem slider_floor : toWE (-7 / 24) = -7 / 17 := by
  unfold toWE; norm_num

/-- A 50/50 person on the published slider items. Maximizing the joint total, they choose
(85, 85), (100, 50), (85, 85), (50, 100), (85, 85) on items 1, 2, 3, 4 and 6, and on item 5
either (88, 63) or (63, 88) (the two options whose rounded total is 151). Their slopes are
168/193 and 193/168, read as WE weights 168/361 and 193/361, which average exactly 1/2. -/
theorem fifty_fifty_on_slider :
    (((85 + 50 + 85 + 100 + 63 + 85) / 6 - 50) : ℝ) /
        ((85 + 100 + 85 + 50 + 88 + 85) / 6 - 50) = 168 / 193 ∧
      (((85 + 50 + 85 + 100 + 88 + 85) / 6 - 50) : ℝ) /
        ((85 + 100 + 85 + 50 + 63 + 85) / 6 - 50) = 193 / 168 ∧
      toWE (168 / 193) = 168 / 361 ∧ toWE (193 / 168) = 193 / 361 ∧
      (toWE (168 / 193) + toWE (193 / 168)) / 2 = 1 / 2 := by
  unfold toWE
  norm_num

end WEWay.SVO
