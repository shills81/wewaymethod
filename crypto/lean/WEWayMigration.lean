import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card

/-!
# The WE Way™ and the post-quantum migration as a public good

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills).
AI-drafted by Claude (statements and proofs), 5 December 2026, for Shills' review.

This file proves facts about an incentive model only. It says nothing about how hard any
cipher is to break, classical or post-quantum, and nothing about how real organizations act.

`WEWayKeyShare.lean` (Dec 3) already proves the two-party bar `upgrade_best_iff`:
upgrading is a best reply exactly when `1 − b / c ≤ α`, in the case where the other
organization gains the same `b` that you do. This file does not repeat it. It adds:

1. **Separate shared benefit.** Upgrading costs you `c`, gives you `b`, and gives each other
   organization `e` (which need not equal `b`).
   * `migrate_iff`: when your own payoff says wait (`b < c`) and `e > 0`, upgrading is a best
     reply exactly when `α ≥ (c − b) / (c − b + e)`.
   * `bar_same_benefit`: with `e = b` that bar is the Dec 3 bar `1 − b / c`.
   * `bar_eq_ratio`: the bar has the shape `a / (1 + a)` with `a = (c − b) / e`, like Theorem 14.
   * The bar lies strictly between 0 and 1, falls as the shared benefit grows, and rises with cost.
   * `pure_we_ignores_cost`: at α = 1 you upgrade whatever the cost.
2. **n organizations.** WE is the average material payoff of the other organizations (paper
   convention). Upgrading gives `e` to each other organization.
   * `n_gain_eq`: your gain from upgrading is the same for every group size and whatever the
     others do.
   * `n_migrate_iff`: so the bar is the same as for two organizations.
   * `all_upgrade_nash_iff`: everyone upgrading is stable exactly when every organization
     clears the bar (each with its own α).
3. **What the group gains.**
   * `total_change`: one organization upgrading changes the group total by `(b − c) + (n − 1)·e`.
   * `group_weight_gain`: at α = (n − 1) / n an organization's gain is the group's gain divided
     by `n`, so it upgrades exactly when the group gains (`group_weight_iff`).
   * `two_orgs_fifty_fifty`: for two organizations that weight is the 50/50 point.
   * `selfish_underprovides`: a selfish organization can wait when the group would gain.
   * `pure_we_overprovides`: a pure-WE organization can upgrade when the group would lose.
4. **Partial migration.** Upgrading a share `x ∈ [0, 1]` scales the gain by `x`, so the best
   choice is all or nothing (`full_beats_partial`, `none_beats_partial`).
-/

namespace WEWayMigration

open Finset

/-- The WE Way payoff: weight `1 − α` on ME and `α` on WE. -/
def WE (α m o : ℝ) : ℝ := (1 - α) * m + α * o

/-! ## 1. Two organizations, separate shared benefit -/

/-- Gain in WE Way payoff from upgrading instead of waiting: own `b − c`, the other gains `e`. -/
def gain (α b c e : ℝ) : ℝ := WE α (b - c) e - WE α 0 0

theorem gain_eq (α b c e : ℝ) : gain α b c e = (1 - α) * (b - c) + α * e := by
  unfold gain WE; ring

/-- The WE weight needed to upgrade. -/
noncomputable def bar (b c e : ℝ) : ℝ := (c - b) / (c - b + e)

/-- **Migration threshold, general form.** When your own payoff says wait (`b < c`) and the
other organization gains `e > 0`, upgrading is a best reply exactly when
`α ≥ (c − b) / (c − b + e)`. -/
theorem migrate_iff {α b c e : ℝ} (hcb : b < c) (he : 0 < e) :
    0 ≤ gain α b c e ↔ bar b c e ≤ α := by
  have hp : 0 < c - b + e := by linarith
  rw [gain_eq, bar, div_le_iff₀ hp]
  constructor <;> intro h <;> nlinarith

/-- Strict version: upgrading is the unique best reply exactly when `α` is above the bar. -/
theorem migrate_strict_iff {α b c e : ℝ} (hcb : b < c) (he : 0 < e) :
    0 < gain α b c e ↔ bar b c e < α := by
  have hp : 0 < c - b + e := by linarith
  rw [gain_eq, bar, div_lt_iff₀ hp]
  constructor <;> intro h <;> nlinarith

/-- With `e = b`, the general bar equals `1 − b / c`. -/
theorem bar_same_benefit {b c : ℝ} (hc : 0 < c) : bar b c b = 1 - b / c := by
  have h : c - b + b = c := by ring
  rw [bar, h, sub_div, div_self hc.ne']

/-- The bar has the shape `a / (1 + a)` with `a = (c − b) / e`, the same shape as
Theorem 14 (α = a / (1 + a)). -/
theorem bar_eq_ratio {b c e : ℝ} (he : 0 < e) :
    bar b c e = ((c - b) / e) / (1 + (c - b) / e) := by
  have he' : e ≠ 0 := he.ne'
  unfold bar
  rw [one_add_div he', div_div_div_cancel_right₀ he', add_comm e]

theorem bar_pos {b c e : ℝ} (hcb : b < c) (he : 0 < e) : 0 < bar b c e := by
  unfold bar
  have : 0 < c - b := by linarith
  positivity

theorem bar_lt_one {b c e : ℝ} (hcb : b < c) (he : 0 < e) : bar b c e < 1 := by
  have hp : 0 < c - b + e := by linarith
  rw [bar, div_lt_one hp]; linarith

/-- More shared benefit lowers the bar. -/
theorem bar_anti_shared {b c e e' : ℝ} (hcb : b < c) (he : 0 < e) (hee : e ≤ e') :
    bar b c e' ≤ bar b c e := by
  have hp : 0 < c - b + e := by linarith
  have hp' : 0 < c - b + e' := by linarith
  rw [bar, bar, div_le_div_iff₀ hp' hp]
  nlinarith

/-- A higher cost raises the bar. -/
theorem bar_mono_cost {b c c' e : ℝ} (hcb : b < c) (he : 0 < e) (hcc : c ≤ c') :
    bar b c e ≤ bar b c' e := by
  have hp : 0 < c - b + e := by linarith
  have hp' : 0 < c' - b + e := by linarith
  rw [bar, bar, div_le_div_iff₀ hp hp']
  nlinarith

/-- More WE never makes upgrading less attractive, as long as upgrading's total effect
`(b − c) + e` on ME plus WE is not negative. Generalizes `more_we_still_upgrades` (Dec 3). -/
theorem gain_mono {α β b c e : ℝ} (hab : α ≤ β) (hk : 0 ≤ c - b + e) :
    gain α b c e ≤ gain β b c e := by
  rw [gain_eq, gain_eq]
  nlinarith [mul_le_mul_of_nonneg_right hab hk]

/-- If your own benefit covers the cost, you upgrade at every α in [0, 1]. -/
theorem own_covers {α b c e : ℝ} (h0 : 0 ≤ α) (h1 : α ≤ 1) (hcb : c ≤ b) (he : 0 ≤ e) :
    0 ≤ gain α b c e := by
  rw [gain_eq]
  have : 0 ≤ (1 - α) * (b - c) := mul_nonneg (by linarith) (by linarith)
  have : 0 ≤ α * e := mul_nonneg h0 he
  linarith

/-- A selfish organization (α = 0) upgrades only when its own benefit covers the cost. -/
theorem selfish_iff (b c e : ℝ) : 0 ≤ gain 0 b c e ↔ c ≤ b := by
  rw [gain_eq]; constructor <;> intro h <;> linarith

/-- A pure-WE organization (α = 1) upgrades whatever the cost, as long as others gain. -/
theorem pure_we_ignores_cost (b c : ℝ) {e : ℝ} (he : 0 ≤ e) : 0 ≤ gain 1 b c e := by
  rw [gain_eq]; linarith

/-- With no shared benefit, any ME weight at all waits when its own payoff says wait. -/
theorem no_shared_benefit_waits {α b c : ℝ} (h1 : α < 1) (hcb : b < c) :
    gain α b c 0 < 0 := by
  rw [gain_eq]; nlinarith

/-! ## 2. n organizations -/

/-- 1 if the organization upgrades, 0 if it waits. -/
def ind (x : Bool) : ℝ := if x then 1 else 0

/-- Material payoff of organization `j` under the choices `s`: its own `b − c` if it upgrades,
plus `e` for every other organization that upgrades. -/
def mat {n : ℕ} (b c e : ℝ) (s : Fin n → Bool) (j : Fin n) : ℝ :=
  ind (s j) * (b - c) + e * ∑ k ∈ univ.erase j, ind (s k)

/-- WE Way payoff for organization `i` among `n`: ME is `u i`, WE is the average of the others. -/
noncomputable def WEn {n : ℕ} (α : ℝ) (u : Fin n → ℝ) (i : Fin n) : ℝ :=
  (1 - α) * u i + α * ((∑ j ∈ univ.erase i, u j) / ((n : ℝ) - 1))

/-- What `j` counts from the others does not depend on `j`'s own choice. -/
lemma others_count_self {n : ℕ} (s : Fin n → Bool) (i : Fin n) (x : Bool) :
    ∑ k ∈ univ.erase i, ind (Function.update s i x k) = ∑ k ∈ univ.erase i, ind (s k) := by
  apply sum_congr rfl
  intro k hk
  have hki : k ≠ i := ne_of_mem_erase hk
  simp [hki]

/-- For `j ≠ i`, the count of other upgraders seen by `j` includes `i`'s choice. -/
lemma others_count_other {n : ℕ} (s : Fin n → Bool) {i j : Fin n} (hij : j ≠ i) (x : Bool) :
    ∑ k ∈ univ.erase j, ind (Function.update s i x k) =
      ind x + ∑ k ∈ (univ.erase j).erase i, ind (s k) := by
  have hi : i ∈ univ.erase j := mem_erase.2 ⟨fun h => hij h.symm, mem_univ i⟩
  rw [← add_sum_erase _ _ hi]
  congr 1
  · simp
  · apply sum_congr rfl
    intro k hk
    have hki : k ≠ i := ne_of_mem_erase hk
    simp [hki]

/-- Each other organization gains exactly `e` when `i` upgrades instead of waiting. -/
lemma other_change {n : ℕ} (b c e : ℝ) (s : Fin n → Bool) {i j : Fin n} (hij : j ≠ i) :
    mat b c e (Function.update s i true) j = mat b c e (Function.update s i false) j + e := by
  unfold mat
  rw [others_count_other s hij, others_count_other s hij]
  simp [hij, ind]
  ring

/-- `i`'s own material payoff changes by exactly `b − c`. -/
lemma own_change {n : ℕ} (b c e : ℝ) (s : Fin n → Bool) (i : Fin n) :
    mat b c e (Function.update s i true) i = mat b c e (Function.update s i false) i + (b - c) := by
  unfold mat
  rw [others_count_self, others_count_self]
  simp [ind]
  ring

lemma card_others {n : ℕ} (i : Fin n) : (((univ.erase i).card : ℕ) : ℝ) = (n : ℝ) - 1 := by
  have hn : 1 ≤ n := Nat.one_le_iff_ne_zero.2 (Fin.pos i).ne'
  rw [card_erase_of_mem (mem_univ i), card_univ, Fintype.card_fin, Nat.cast_sub hn]
  simp

/-- The others' total rises by `(n − 1)·e` when `i` upgrades instead of waiting. -/
lemma others_total_change {n : ℕ} (b c e : ℝ) (s : Fin n → Bool) (i : Fin n) :
    ∑ j ∈ univ.erase i, mat b c e (Function.update s i true) j =
      ∑ j ∈ univ.erase i, mat b c e (Function.update s i false) j + ((n : ℝ) - 1) * e := by
  rw [sum_congr rfl (fun j hj => other_change b c e s (ne_of_mem_erase hj)), sum_add_distrib,
    sum_const, nsmul_eq_mul, card_others]

/-- **n organizations.** For any group size `n ≥ 2` and whatever the others do, the WE Way gain
from upgrading is the two-party gain `(1 − α)(b − c) + α·e`. -/
theorem n_gain_eq {n : ℕ} (hn : 2 ≤ n) (α b c e : ℝ) (s : Fin n → Bool) (i : Fin n) :
    WEn α (mat b c e (Function.update s i true)) i -
      WEn α (mat b c e (Function.update s i false)) i = gain α b c e := by
  have hn' : (n : ℝ) - 1 ≠ 0 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  unfold WEn
  rw [others_total_change, own_change, gain_eq]
  field_simp
  ring

/-- **n-organization threshold.** Upgrading is a best reply for `i`, whatever the others do and
for every group size, exactly when `α ≥ (c − b) / (c − b + e)`. -/
theorem n_migrate_iff {n : ℕ} (hn : 2 ≤ n) {α b c e : ℝ} (hcb : b < c) (he : 0 < e)
    (s : Fin n → Bool) (i : Fin n) :
    WEn α (mat b c e (Function.update s i false)) i ≤
      WEn α (mat b c e (Function.update s i true)) i ↔ bar b c e ≤ α := by
  rw [← migrate_iff hcb he, ← n_gain_eq hn α b c e s i]
  constructor <;> intro h <;> linarith

/-- Everyone upgrading is a Nash equilibrium (each organization `i` with its own WE weight
`α i`) exactly when every organization clears the bar. -/
theorem all_upgrade_nash_iff {n : ℕ} (hn : 2 ≤ n) {b c e : ℝ} (hcb : b < c) (he : 0 < e)
    (α : Fin n → ℝ) :
    (∀ i, WEn (α i) (mat b c e (Function.update (fun _ => true) i false)) i ≤
        WEn (α i) (mat b c e (fun _ => true)) i) ↔ ∀ i, bar b c e ≤ α i := by
  have hs : ∀ i : Fin n, Function.update (fun _ : Fin n => true) i true = fun _ => true :=
    fun i => Function.update_eq_self i _
  have key : ∀ i, (WEn (α i) (mat b c e (Function.update (fun _ => true) i false)) i ≤
      WEn (α i) (mat b c e (fun _ => true)) i ↔ bar b c e ≤ α i) := by
    intro i
    have := n_migrate_iff (α := α i) hn hcb he (fun _ => true) i
    rwa [hs i] at this
  exact forall_congr' key

/-! ## 3. What the group gains -/

/-- One organization upgrading changes the group's total material payoff by
`(b − c) + (n − 1)·e`. -/
theorem total_change {n : ℕ} (b c e : ℝ) (s : Fin n → Bool) (i : Fin n) :
    ∑ j, mat b c e (Function.update s i true) j =
      ∑ j, mat b c e (Function.update s i false) j + ((b - c) + ((n : ℝ) - 1) * e) := by
  rw [← add_sum_erase _ _ (mem_univ i), ← add_sum_erase _ _ (mem_univ i),
    others_total_change, own_change]
  ring

/-- At the group weight α = (n − 1) / n, an organization's gain is the group's gain divided
by `n`. -/
theorem group_weight_gain {n : ℕ} (hn : 1 ≤ n) (b c e : ℝ) :
    gain (((n : ℝ) - 1) / n) b c e = ((b - c) + ((n : ℝ) - 1) * e) / n := by
  have hpos : (0 : ℝ) < n := by exact_mod_cast hn
  rw [gain_eq]
  field_simp
  ring

/-- So at the group weight, an organization upgrades exactly when the group gains. -/
theorem group_weight_iff {n : ℕ} (hn : 1 ≤ n) (b c e : ℝ) :
    0 ≤ gain (((n : ℝ) - 1) / n) b c e ↔ 0 ≤ (b - c) + ((n : ℝ) - 1) * e := by
  have hpos : (0 : ℝ) < n := by exact_mod_cast hn
  rw [group_weight_gain hn, le_div_iff₀ hpos, zero_mul]

/-- For two organizations the group weight is the 50/50 point: at α = 1/2 an organization
upgrades exactly when the pair gains overall. -/
theorem two_orgs_fifty_fifty (b c e : ℝ) :
    0 ≤ gain (1 / 2) b c e ↔ 0 ≤ (b - c) + e := by
  have h := group_weight_iff (n := 2) (by norm_num) b c e
  norm_num at h ⊢
  exact h

/-- Too little WE under-provides: a selfish organization can wait when its upgrade would raise
the group total (example with two organizations). -/
theorem selfish_underprovides :
    ∃ b c e : ℝ, gain 0 b c e < 0 ∧ 0 < (b - c) + ((2 : ℝ) - 1) * e :=
  ⟨1, 2, 2, by rw [gain_eq]; norm_num, by norm_num⟩

/-- Too much WE over-provides: a pure-WE organization can upgrade when its upgrade would lower
the group total (example with two organizations). -/
theorem pure_we_overprovides :
    ∃ b c e : ℝ, 0 < gain 1 b c e ∧ (b - c) + ((2 : ℝ) - 1) * e < 0 :=
  ⟨0, 5, 1, by rw [gain_eq]; norm_num, by norm_num⟩

/-! ## 4. Partial migration -/

/-- Upgrading a share `x` of systems gives the gain scaled by `x`
(own `x·(b − c)`, others `x·e`). -/
theorem partial_gain (α b c e x : ℝ) :
    WE α (x * (b - c)) (x * e) - WE α 0 0 = x * gain α b c e := by
  rw [gain_eq]; unfold WE; ring

/-- Above the bar, full migration beats any partial share. -/
theorem full_beats_partial {α b c e x : ℝ} (hx : x ≤ 1) (hg : 0 ≤ gain α b c e) :
    x * gain α b c e ≤ 1 * gain α b c e := by
  nlinarith

/-- Below the bar, waiting beats any partial share. -/
theorem none_beats_partial {α b c e x : ℝ} (hx : 0 ≤ x) (hg : gain α b c e ≤ 0) :
    x * gain α b c e ≤ 0 * gain α b c e := by
  nlinarith

end WEWayMigration

#print axioms WEWayMigration.migrate_iff
#print axioms WEWayMigration.n_migrate_iff
#print axioms WEWayMigration.all_upgrade_nash_iff
#print axioms WEWayMigration.total_change
#print axioms WEWayMigration.group_weight_iff
#print axioms WEWayMigration.two_orgs_fifty_fifty
#print axioms WEWayMigration.selfish_underprovides
#print axioms WEWayMigration.pure_we_overprovides
#print axioms WEWayMigration.full_beats_partial
#print axioms WEWayMigration.bar_eq_ratio
#print axioms WEWayMigration.bar_same_benefit
