import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# The WE Way™ and cryptographic cooperation

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills).

This file applies the WE Way payoff `(1 − α)·ME + α·WE` to two cooperation problems
that sit around cryptography. It proves facts about these models only. It says nothing
about how hard any cipher is to break, classical or post-quantum.

1. **Key-share reveal (threshold secret sharing).** Two holders each have a share of a
   secret key. If both reveal, both learn the secret (payoff 1 each). If you hold back
   while the other reveals, you learn alone (payoff `1 + g`, where `g ≥ 0` is the value
   of exclusivity) and the other gets 0. A purely selfish holder (α = 0) always holds back
   when `g > 0`; this is the problem studied in rational secret sharing.
   * `reveal_best_iff`: revealing is a best reply exactly when `g / (1 + g) ≤ α`.
   * `both_reveal_nash_iff`: both revealing is a Nash equilibrium exactly when each
     holder clears the bar.
   * `fifty_fifty_reveals_iff`: at the 50/50 point, revealing works exactly when `g ≤ 1`.
   * `reveal_dominant`: above both bars, revealing beats keeping whatever the other does.
2. **Post-quantum migration (public good).** Upgrading costs an organization `c > 0` and
   gives `b` to it and to each other organization.
   * `upgrade_best_iff`: upgrading is a best reply exactly when `1 − b / c ≤ α`.
-/

namespace WEWayKeyShare

/-- The WE Way payoff: weight `1 − α` on ME and `α` on WE. -/
def WE (α m o : ℝ) : ℝ := (1 - α) * m + α * o

/-! ## 1. Key-share reveal -/

/-- Your WE Way payoff from revealing your share when the other holder reveals. -/
def revealPay (α : ℝ) : ℝ := WE α 1 1

/-- Your WE Way payoff from holding back when the other holder reveals. -/
def withholdPay (α g : ℝ) : ℝ := WE α (1 + g) 0

/-- The WE weight needed to reveal. -/
noncomputable def revealBar (g : ℝ) : ℝ := g / (1 + g)

theorem revealPay_eq (α : ℝ) : revealPay α = 1 := by
  unfold revealPay WE; ring

theorem withholdPay_eq (α g : ℝ) : withholdPay α g = (1 - α) * (1 + g) := by
  unfold withholdPay WE; ring

/-- **Key-share threshold.** Revealing is a best reply exactly when `α ≥ g / (1 + g)`. -/
theorem reveal_best_iff {α g : ℝ} (hg : 0 ≤ g) :
    withholdPay α g ≤ revealPay α ↔ revealBar g ≤ α := by
  have h1 : 0 < 1 + g := by linarith
  rw [revealPay_eq, withholdPay_eq, revealBar, div_le_iff₀ h1]
  constructor <;> intro h <;> nlinarith

/-- Strict version: revealing is the unique best reply exactly when `α > g / (1 + g)`. -/
theorem reveal_strict_iff {α g : ℝ} (hg : 0 ≤ g) :
    withholdPay α g < revealPay α ↔ revealBar g < α := by
  have h1 : 0 < 1 + g := by linarith
  rw [revealPay_eq, withholdPay_eq, revealBar, div_lt_iff₀ h1]
  constructor <;> intro h <;> nlinarith

/-- A purely selfish holder (α = 0) strictly prefers to hold back whenever exclusivity has value. -/
theorem selfish_withholds {g : ℝ} (hg : 0 < g) : revealPay 0 < withholdPay 0 g := by
  rw [revealPay_eq, withholdPay_eq]; linarith

/-- The bar is always below full WE: some WE weight below 1 always suffices. -/
theorem revealBar_lt_one {g : ℝ} (hg : 0 ≤ g) : revealBar g < 1 := by
  have h1 : 0 < 1 + g := by linarith
  rw [revealBar, div_lt_one h1]; linarith

/-- The bar is zero exactly when exclusivity is worth nothing. -/
theorem revealBar_eq_zero_iff {g : ℝ} (hg : 0 ≤ g) : revealBar g = 0 ↔ g = 0 := by
  have h1 : 0 < 1 + g := by linarith
  rw [revealBar, div_eq_zero_iff]
  constructor
  · rintro (h | h)
    · exact h
    · linarith
  · intro h; exact Or.inl h

/-- More WE only helps: if revealing is a best reply at `α`, it is at every `β ≥ α`. -/
theorem more_we_still_reveals {α β g : ℝ} (hg : 0 ≤ g) (hab : α ≤ β)
    (h : withholdPay α g ≤ revealPay α) : withholdPay β g ≤ revealPay β :=
  (reveal_best_iff hg).2 (le_trans ((reveal_best_iff hg).1 h) hab)

/-- A higher value on exclusivity raises the bar. -/
theorem revealBar_mono {g g' : ℝ} (hg : 0 ≤ g) (hgg : g ≤ g') : revealBar g ≤ revealBar g' := by
  have h1 : 0 < 1 + g := by linarith
  have h2 : 0 < 1 + g' := by linarith
  rw [revealBar, revealBar, div_le_div_iff₀ h1 h2]
  nlinarith

/-- **Ties to the 50/50 point.** A holder at α = 1/2 reveals exactly when `g ≤ 1`:
exclusivity worth no more than the secret itself. -/
theorem fifty_fifty_reveals_iff (g : ℝ) :
    withholdPay (1 / 2) g ≤ revealPay (1 / 2) ↔ g ≤ 1 := by
  rw [revealPay_eq, withholdPay_eq]
  constructor <;> intro h <;> linarith

/-- Two holders with WE weights `α₁, α₂`: both revealing is a Nash equilibrium. -/
def BothRevealNash (α₁ α₂ g : ℝ) : Prop :=
  withholdPay α₁ g ≤ revealPay α₁ ∧ withholdPay α₂ g ≤ revealPay α₂

/-- **Everyone must clear the bar.** Both revealing is stable exactly when each holder's
WE weight is at least `g / (1 + g)`. -/
theorem both_reveal_nash_iff {α₁ α₂ g : ℝ} (hg : 0 ≤ g) :
    BothRevealNash α₁ α₂ g ↔ revealBar g ≤ α₁ ∧ revealBar g ≤ α₂ := by
  unfold BothRevealNash
  rw [reveal_best_iff hg, reveal_best_iff hg]


/-! ## 1b. When the other holder keeps their share (red-team check)

If the other holder keeps their share and you reveal, they learn alone: they get `1 + g`
and you take a loss `h ≥ 0` (the harm to you of someone else holding the secret alone).
Keeping your share too gives both 0. -/

/-- Your WE Way payoff from revealing when the other holder keeps their share. -/
def revealAlonePay (α g h : ℝ) : ℝ := WE α (-h) (1 + g)

/-- Your WE Way payoff when neither holder reveals. -/
def noRevealPay (α : ℝ) : ℝ := WE α 0 0

/-- Revealing first, even into a holdout, is a best reply exactly when `α ≥ h / (1 + g + h)`. -/
theorem reveal_first_iff {α g h : ℝ} (hg : 0 ≤ g) (hh : 0 ≤ h) :
    noRevealPay α ≤ revealAlonePay α g h ↔ h / (1 + g + h) ≤ α := by
  have h1 : 0 < 1 + g + h := by linarith
  have e1 : noRevealPay α = 0 := by unfold noRevealPay WE; ring
  have e2 : revealAlonePay α g h = α * (1 + g + h) - h := by unfold revealAlonePay WE; ring
  rw [e1, e2, div_le_iff₀ h1]
  constructor <;> intro hx <;> linarith

/-- With no harm from the other learning alone (`h = 0`), any WE at all makes revealing
first strictly better than a standoff. -/
theorem any_we_breaks_standoff {α g : ℝ} (hg : 0 ≤ g) (hα : 0 < α) :
    noRevealPay α < revealAlonePay α g 0 := by
  have e1 : noRevealPay α = 0 := by unfold noRevealPay WE; ring
  have e2 : revealAlonePay α g 0 = α * (1 + g) := by unfold revealAlonePay WE; ring
  rw [e1, e2]; have : 0 < 1 + g := by linarith
  positivity

/-- **Revealing is dominant.** Above both bars, revealing is strictly better whatever the
other holder does, so the standoff where nobody reveals is not stable. -/
theorem reveal_dominant {α g h : ℝ} (hg : 0 ≤ g) (hh : 0 ≤ h)
    (h1 : revealBar g < α) (h2 : h / (1 + g + h) < α) :
    withholdPay α g < revealPay α ∧ noRevealPay α < revealAlonePay α g h := by
  refine ⟨(reveal_strict_iff hg).2 h1, ?_⟩
  have hp : 0 < 1 + g + h := by linarith
  have e1 : noRevealPay α = 0 := by unfold noRevealPay WE; ring
  have e2 : revealAlonePay α g h = α * (1 + g + h) - h := by unfold revealAlonePay WE; ring
  rw [e1, e2]; rw [div_lt_iff₀ hp] at h2; linarith

/-! ## 2. Post-quantum migration as a public good -/

/-- Your WE Way payoff from upgrading: own `b − c`, each other organization gains `b`. -/
def upgradePay (α b c : ℝ) : ℝ := WE α (b - c) b

/-- Your WE Way payoff from waiting (the baseline). -/
def waitPay (α : ℝ) : ℝ := WE α 0 0

theorem upgradePay_eq (α b c : ℝ) : upgradePay α b c = b - (1 - α) * c := by
  unfold upgradePay WE; ring

theorem waitPay_eq (α : ℝ) : waitPay α = 0 := by
  unfold waitPay WE; ring

/-- **Migration threshold.** Upgrading is a best reply exactly when `α ≥ 1 − b / c`. -/
theorem upgrade_best_iff {α b c : ℝ} (hc : 0 < c) :
    waitPay α ≤ upgradePay α b c ↔ 1 - b / c ≤ α := by
  rw [waitPay_eq, upgradePay_eq]
  have key : 1 - b / c ≤ α ↔ 1 - α ≤ b / c := by constructor <;> intro h <;> linarith
  rw [key, le_div_iff₀ hc]
  constructor <;> intro h <;> linarith

/-- A selfish organization (α = 0) upgrades only when its own benefit covers the cost. -/
theorem selfish_upgrade_iff (b c : ℝ) :
    waitPay 0 ≤ upgradePay 0 b c ↔ c ≤ b := by
  rw [waitPay_eq, upgradePay_eq]; constructor <;> intro h <;> linarith

/-- More WE only helps the upgrade too. -/
theorem more_we_still_upgrades {α β b c : ℝ} (hc : 0 < c) (hab : α ≤ β)
    (h : waitPay α ≤ upgradePay α b c) : waitPay β ≤ upgradePay β b c :=
  (upgrade_best_iff hc).2 (le_trans ((upgrade_best_iff hc).1 h) hab)

/-- At the 50/50 point, an organization upgrades whenever the shared benefit is at least
half the cost. -/
theorem fifty_fifty_upgrades_iff (b c : ℝ) :
    waitPay (1 / 2) ≤ upgradePay (1 / 2) b c ↔ c ≤ 2 * b := by
  rw [waitPay_eq, upgradePay_eq]; constructor <;> intro h <;> linarith

end WEWayKeyShare

#print axioms WEWayKeyShare.reveal_dominant
