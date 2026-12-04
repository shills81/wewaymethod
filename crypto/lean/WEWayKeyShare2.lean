import WEWayKeyShare
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Fin

/-!
# The WE Way™ and cryptographic cooperation, part 2: many holders and fake partners

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills).

Extends `WEWayKeyShare` (round-1 red team asked for both). Facts about these models only;
nothing here is about how hard any cipher is to break.

1. **Many holders.** `n ≥ 2` holders; WE is the average payoff of the other holders. If all others
   have revealed and your share is the last one needed, holding out lets you unlock alone.
   * `n_reveal_iff`: the bar is still `α ≥ g / (1 + g)`, for every group size `n`.
   * `all_reveal_nash_iff`: everyone revealing is stable exactly when every holder clears the bar.
2. **A possibly fake partner.** With chance `p` the other holder is an impostor. Revealing to an
   impostor costs you `L ≥ 0`, and the impostor's gain is not counted as WE.
   * `fake_reveal_iff`: the exact condition for revealing.
   * `pure_we_exploitable`: at α = 1 (all WE, no ME) you reveal whatever the risk and the loss.
   * `me_refuses_big_risk`: any ME weight at all (α < 1) refuses once the expected loss is large enough.
   * `fifty_fifty_fake_iff`: the 50/50 condition.
-/

namespace WEWayKeyShare

open Finset

/-! ## 1. Many holders -/

/-- WE Way payoff for holder `i` among `n`: ME is `u i`, WE is the average of the others. -/
noncomputable def WEn {n : ℕ} (α : ℝ) (u : Fin n → ℝ) (i : Fin n) : ℝ :=
  (1 - α) * u i + α * ((∑ j ∈ univ.erase i, u j) / ((n : ℝ) - 1))

/-- Everyone reveals: everyone learns the secret (payoff 1). -/
def allReveal (n : ℕ) : Fin n → ℝ := fun _ => 1

/-- Holder `i` holds out while the others have revealed: `i` unlocks alone. -/
def holdOut {n : ℕ} (i : Fin n) (g : ℝ) : Fin n → ℝ := fun j => if j = i then 1 + g else 0

lemma sum_allReveal {n : ℕ} (i : Fin n) :
    ∑ j ∈ univ.erase i, allReveal n j = (n : ℝ) - 1 := by
  have h1 : 1 ≤ n := i.pos
  simp only [allReveal, sum_const, card_erase_of_mem (mem_univ i), card_univ, Fintype.card_fin,
    nsmul_eq_mul, mul_one]
  rw [Nat.cast_sub h1, Nat.cast_one]

lemma sum_holdOut {n : ℕ} (i : Fin n) (g : ℝ) : ∑ j ∈ univ.erase i, holdOut i g j = 0 := by
  apply sum_eq_zero
  intro j hj
  simp [holdOut, ne_of_mem_erase hj]

lemma WEn_allReveal {n : ℕ} (hn : 2 ≤ n) (α : ℝ) (i : Fin n) : WEn α (allReveal n) i = 1 := by
  have hne : (n : ℝ) - 1 ≠ 0 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  unfold WEn
  rw [sum_allReveal, div_self hne]
  simp [allReveal]

lemma WEn_holdOut {n : ℕ} (α g : ℝ) (i : Fin n) : WEn α (holdOut i g) i = (1 - α) * (1 + g) := by
  unfold WEn
  rw [sum_holdOut]
  simp [holdOut]

/-- **Same bar for any group size.** With `n ≥ 2` holders, revealing the last needed share is a
best reply exactly when `α ≥ g / (1 + g)`. -/
theorem n_reveal_iff {n : ℕ} (hn : 2 ≤ n) (i : Fin n) {α g : ℝ} (hg : 0 ≤ g) :
    WEn α (holdOut i g) i ≤ WEn α (allReveal n) i ↔ revealBar g ≤ α := by
  have h := reveal_best_iff (α := α) hg
  rw [revealPay_eq, withholdPay_eq] at h
  rw [WEn_allReveal hn, WEn_holdOut]
  exact h

/-- **Everyone must clear the bar, at any group size.** -/
theorem all_reveal_nash_iff {n : ℕ} (hn : 2 ≤ n) (αs : Fin n → ℝ) {g : ℝ} (hg : 0 ≤ g) :
    (∀ i, WEn (αs i) (holdOut i g) i ≤ WEn (αs i) (allReveal n) i) ↔ ∀ i, revealBar g ≤ αs i :=
  forall_congr' fun i => n_reveal_iff hn i hg

/-! ## 2. A possibly fake partner -/

/-- Reveal: with chance `1 − p` the partner is real (both learn, 1 each); with chance `p` it is an
impostor (you lose `L`; the impostor's gain is not WE). -/
def revealF (α p L : ℝ) : ℝ := WE α ((1 - p) - p * L) (1 - p)

/-- Hold out: with chance `1 − p` you unlock alone (`1 + g`); an impostor gets nothing. -/
def withholdF (α p g : ℝ) : ℝ := WE α ((1 - p) * (1 + g)) 0

/-- **Fake-partner condition.** Revealing is a best reply exactly when
`(1 − α)·((1 − p)·g + p·L) ≤ α·(1 − p)`. -/
theorem fake_reveal_iff (α p g L : ℝ) :
    withholdF α p g ≤ revealF α p L ↔ (1 - α) * ((1 - p) * g + p * L) ≤ α * (1 - p) := by
  unfold withholdF revealF WE
  constructor <;> intro h <;> nlinarith

/-- With no impostor risk, this is the round-1 key-share game. -/
theorem fake_zero_risk (α g L : ℝ) :
    revealF α 0 L = revealPay α ∧ withholdF α 0 g = withholdPay α g := by
  unfold revealF withholdF revealPay withholdPay WE; constructor <;> ring

/-- **Pure WE is exploitable.** At α = 1 you reveal whatever the impostor risk `p ≤ 1` and
whatever the loss `L`. -/
theorem pure_we_exploitable {p : ℝ} (hp : p ≤ 1) (g L : ℝ) : withholdF 1 p g ≤ revealF 1 p L := by
  rw [fake_reveal_iff]; nlinarith

/-- **Some ME protects you.** With any ME weight (α ≤ 1), once the expected loss
`(1 − α)·p·L` exceeds `α·(1 − p)`, holding out is strictly better. -/
theorem me_refuses_big_risk {α p g L : ℝ} (hα : α ≤ 1) (hp : p ≤ 1) (hg : 0 ≤ g)
    (hbig : α * (1 - p) < (1 - α) * p * L) : revealF α p L < withholdF α p g := by
  unfold revealF withholdF WE
  have h1 : 0 ≤ (1 - α) * (1 - p) * g := by
    apply mul_nonneg (mul_nonneg _ _) hg <;> linarith
  nlinarith

/-- At the 50/50 point you reveal exactly when `(1 − p)·g + p·L ≤ 1 − p`. -/
theorem fifty_fifty_fake_iff (p g L : ℝ) :
    withholdF (1 / 2) p g ≤ revealF (1 / 2) p L ↔ (1 - p) * g + p * L ≤ 1 - p := by
  rw [fake_reveal_iff]; constructor <;> intro h <;> linarith

end WEWayKeyShare

#print axioms WEWayKeyShare.all_reveal_nash_iff
#print axioms WEWayKeyShare.me_refuses_big_risk
#print axioms WEWayKeyShare.pure_we_exploitable
