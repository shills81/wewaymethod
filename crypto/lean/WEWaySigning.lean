import WEWayKeyShare4

/-!
# The WE Way™ and threshold signing: would you sign a request that may be fake?

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills).
AI-drafted by Claude (statements and proofs), 22 December 2026, for Shills' review.

In threshold signing no holder hands over a key share. Each sends a partial signature on one request, and
a coordinator combines them, so everyone gets the finished signature or nobody does. The request is fake
with chance `p`. Signing a real request gives both holders 1; signing a fake one costs you `L`, and the
impostor's gain is not WE. Holding back gives both 0.

* `sign_iff`: signing is a best choice exactly when `(1 − α)·p·L ≤ 1 − p`.
* `sign_is_keyshare`: this is the fake-partner game of Key Share 2 at `g = −1`.
* `checked_always_signed`: a request known to be real is worth signing at every weight, pure ME included.
* `pure_we_signs_anything`: pure WE signs whatever the risk and the loss.
* `refuse_iff_bar`, `signBand_iff`, `signBand_nonempty_iff`: when a risky request is refused.
* `direct_swap_*`: if partners swap partial signatures directly, the Key Share bar `g/(1+g)` returns.
Facts about this model only, not about any signature scheme, real attackers or real people.
-/

namespace WEWaySigning

open WEWayKeyShare

/-- Your WE Way payoff from signing: real with chance `1 − p`, fake with chance `p`. -/
def signPay (α p L : ℝ) : ℝ := WE α ((1 - p) - p * L) (1 - p)

/-- Your WE Way payoff from holding back: nobody gets a signature. -/
def holdPay (α : ℝ) : ℝ := WE α 0 0

theorem holdPay_eq (α : ℝ) : holdPay α = 0 := by unfold holdPay WE; ring

theorem signPay_eq (α p L : ℝ) : signPay α p L = (1 - p) - (1 - α) * (p * L) := by
  unfold signPay WE; ring

/-- **The signing game is the fake-partner game with no solo win (`g = −1`).** -/
theorem sign_is_keyshare (α p L : ℝ) :
    signPay α p L = revealF α p L ∧ holdPay α = withholdF α p (-1) := by
  unfold signPay revealF holdPay withholdF WE; constructor <;> ring

/-- **When to sign.** Signing is a best choice exactly when `(1 − α)·p·L ≤ 1 − p`. -/
theorem sign_iff (α p L : ℝ) : holdPay α ≤ signPay α p L ↔ (1 - α) * (p * L) ≤ 1 - p := by
  rw [holdPay_eq, signPay_eq]; exact sub_nonneg

/-- **A request known to be real needs no WE at all.** Signing is strictly better at every `α`. -/
theorem checked_always_signed (α L : ℝ) : holdPay α < signPay α 0 L := by
  rw [holdPay_eq, signPay_eq]; norm_num

/-- **Pure WE signs anything.** At `α = 1`, signing is a best choice whatever the risk and the loss. -/
theorem pure_we_signs_anything {p : ℝ} (hp : p ≤ 1) (L : ℝ) : holdPay 1 ≤ signPay 1 p L := by
  rw [sign_iff]; linarith

/-- **The refusal bar.** A risky request is refused exactly when `α < 1 − (1 − p)/(p·L)`. -/
theorem refuse_iff_bar {α p L : ℝ} (h : 0 < p * L) :
    signPay α p L < holdPay α ↔ α < 1 - (1 - p) / (p * L) := by
  rw [← not_le, sign_iff, not_le, lt_sub_comm, div_lt_iff₀ h]

/-- More WE never makes a holder refuse a request they would have signed. -/
theorem more_we_still_signs {α β p L : ℝ} (hab : α ≤ β) (hpL : 0 ≤ p * L)
    (h : holdPay α ≤ signPay α p L) : holdPay β ≤ signPay β p L := by
  rw [sign_iff] at *; nlinarith

/-- Any ME at all refuses a possibly fake request once the loss is big enough. -/
theorem some_me_refuses {α p : ℝ} (hα : α < 1) (hp : 0 < p) :
    ∃ L, 0 < L ∧ signPay α p L < holdPay α := by
  have h : 0 < (1 - α) * p := mul_pos (by linarith) hp
  refine ⟨(|1 - p| + 1) / ((1 - α) * p), div_pos (by positivity) h, ?_⟩
  rw [holdPay_eq, signPay_eq]
  have e : (1 - α) * (p * ((|1 - p| + 1) / ((1 - α) * p))) = |1 - p| + 1 := by
    rw [← mul_assoc]; exact mul_div_cancel₀ _ h.ne'
  rw [e]; linarith [le_abs_self (1 - p)]

/-- At the 50/50 point you sign exactly when `p·L ≤ 2·(1 − p)`. -/
theorem fifty_fifty_sign_iff (p L : ℝ) :
    holdPay (1 / 2) ≤ signPay (1 / 2) p L ↔ p * L ≤ 2 * (1 - p) := by
  rw [sign_iff]; constructor <;> intro h <;> linarith

/-- In the band: sign a request known to be real AND refuse the risky one. -/
def SignBand (α p L : ℝ) : Prop := holdPay α < signPay α 0 L ∧ signPay α p L < holdPay α

/-- **The band, exactly.** With a coordinator only the upper edge is left. -/
theorem signBand_iff {α p L : ℝ} (h : 0 < p * L) : SignBand α p L ↔ α < 1 - (1 - p) / (p * L) :=
  ⟨fun hb => (refuse_iff_bar h).1 hb.2, fun ha => ⟨checked_always_signed α L, (refuse_iff_bar h).2 ha⟩⟩

/-- **When a safe weight exists.** Some weight from 0 to 1 is in the band exactly when the expected loss
is bigger than your own expected gain. -/
theorem signBand_nonempty_iff {p L : ℝ} (hp : p ≤ 1) :
    (∃ α, 0 ≤ α ∧ α ≤ 1 ∧ SignBand α p L) ↔ 1 - p < p * L := by
  constructor
  · rintro ⟨α, h0, h1, hb⟩
    have h2 := hb.2
    rw [← not_le, sign_iff, not_le] at h2
    by_contra h3
    rw [not_lt] at h3
    have h4 : (1 - α) * (p * L) ≤ (1 - α) * (1 - p) :=
      mul_le_mul_of_nonneg_left h3 (by linarith)
    have h5 : 0 ≤ α * (1 - p) := mul_nonneg h0 (by linarith)
    linarith
  · intro h
    refine ⟨0, le_rfl, zero_le_one, checked_always_signed 0 L, ?_⟩
    rw [← not_le, sign_iff, not_le]; linarith

/-- Pure WE is never in the band. -/
theorem pure_we_not_in_signBand {p L : ℝ} (hp : p ≤ 1) : ¬ SignBand 1 p L :=
  fun h => absurd (pure_we_signs_anything hp L) (not_le.2 h.2)

/-- If partners swap partial signatures directly, the last to send can keep the finished signature:
the Key Share bar `g/(1+g)` is back. -/
theorem direct_swap_iff {α g : ℝ} (hg : 0 ≤ g) :
    withholdF α 0 g ≤ signPay α 0 0 ↔ revealBar g ≤ α := by
  have h1 : signPay α 0 0 = revealPay α := by unfold signPay revealPay WE; ring
  have h2 : withholdF α 0 g = withholdPay α g := (fake_zero_risk α g 0).2
  rw [h1, h2]; exact reveal_best_iff hg

/-- **Same real request, different plumbing.** Pure ME signs through a coordinator, but holds back in a
direct swap whenever being the only one with the signature is worth something. -/
theorem pure_me_coordinator_vs_swap {g : ℝ} (hg : 0 < g) :
    holdPay 0 < signPay 0 0 0 ∧ signPay 0 0 0 < withholdF 0 0 g := by
  refine ⟨checked_always_signed 0 0, ?_⟩
  rw [signPay_eq]; unfold withholdF WE; linarith

end WEWaySigning

#print axioms WEWaySigning.sign_iff
#print axioms WEWaySigning.signBand_nonempty_iff
#print axioms WEWaySigning.some_me_refuses
#print axioms WEWaySigning.direct_swap_iff
