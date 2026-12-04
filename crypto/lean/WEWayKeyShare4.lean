import WEWayKeyShare3

/-!
# The WE Way™ key holder with a real authentication check

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills).
AI-drafted by Claude (statements and proofs), 4 December 2026, for Shills' review.

Rounds 1 to 3 model a partner who is an impostor with chance `p`. Here `p` is what is left after
a real authentication check: a fake share gets through with chance at most `ε`. For one-time MAC
and AMD checks over GF(2^128), irl-formal (IRL, Apache 2.0,
github.com/1800bobrossdotcom-byte/irl-formal, `amd_tamper_security_gcm`) proves
`ε ≤ (d+1)/2^128`. That bound is only quoted here as a number, not re-proved or imported.

Results: revealing to a checked partner is a best reply exactly when `α` reaches the impostor bar
at `p = ε`; that bar sits between `g/(1+g)` and `g/(1+g) + 2·ε·L` (for `ε ≤ 1/2`), so once the check
is real the WE weight alone decides, unless the loss `L` is near `1/ε`; at IRL's size (d < 256,
L ≤ 2^100) the gap is under 2^-19; and a partner whose check failed is refused at any `α < 1`.
Facts about this model only, not about real attackers, real code or cipher strength.
-/

namespace WEWayKeyShare

/-- **Reveal to a checked partner, exactly.** With fake-pass chance `ε < 1`, revealing is a best
reply iff the WE weight reaches the impostor bar at `ε`. -/
theorem checked_reveal_iff {α ε g L : ℝ} (hg : 0 ≤ g) (hε0 : 0 ≤ ε) (hε1 : ε < 1) (hL : 0 ≤ L) :
    withholdF α ε g ≤ revealF α ε L ↔ impostorBar ε g L ≤ α := by
  have hK : 0 ≤ stake ε g L := by
    unfold stake
    have h1e : 0 ≤ 1 - ε := by linarith
    exact add_nonneg (mul_nonneg h1e hg) (mul_nonneg hε0 hL)
  have hpos : 0 < stake ε g L + (1 - ε) := by linarith
  rw [impostorBar, div_le_iff₀ hpos]
  have h := refuse_iff α ε g L
  constructor
  · intro h1
    by_contra h2
    rw [not_le] at h2
    have : α * (1 - ε) < (1 - α) * stake ε g L := by nlinarith
    exact absurd (h.mpr this) (not_lt.mpr h1)
  · intro h1
    by_contra h2
    rw [not_le] at h2
    have := h.mp h2
    nlinarith

/-- The bar never drops below the round-1 bar `g/(1+g)`. -/
theorem revealBar_le_impostorBar {ε g L : ℝ} (hg : 0 ≤ g) (hε0 : 0 ≤ ε) (hε1 : ε < 1) (hL : 0 ≤ L) :
    revealBar g ≤ impostorBar ε g L := by
  have hK : 0 ≤ stake ε g L := by
    unfold stake
    have h1e : 0 ≤ 1 - ε := by linarith
    exact add_nonneg (mul_nonneg h1e hg) (mul_nonneg hε0 hL)
  have hpos : 0 < stake ε g L + (1 - ε) := by linarith
  have h1 : 0 < 1 + g := by linarith
  rw [revealBar, impostorBar, div_le_div_iff₀ h1 hpos]
  unfold stake
  nlinarith [mul_nonneg hε0 hL, mul_nonneg (mul_nonneg hε0 hL) hg]

/-- **The check closes the gap.** For `ε ≤ 1/2` the bar is at most `g/(1+g) + 2·ε·L`. -/
theorem impostorBar_le {ε g L : ℝ} (hg : 0 ≤ g) (hε0 : 0 ≤ ε) (hε : ε ≤ 1 / 2) (hL : 0 ≤ L) :
    impostorBar ε g L ≤ revealBar g + 2 * ε * L := by
  have hK : 0 ≤ stake ε g L := by
    unfold stake
    have h1e : 0 ≤ 1 - ε := by linarith
    exact add_nonneg (mul_nonneg h1e hg) (mul_nonneg hε0 hL)
  have hpos : 0 < stake ε g L + (1 - ε) := by linarith
  have h1 : 0 < 1 + g := by linarith
  have hεL : 0 ≤ ε * L := mul_nonneg hε0 hL
  -- impostorBar − revealBar = ε·L / ((stake + 1 − ε)(1 + g)) ≤ ε·L / (1 − ε) ≤ 2·ε·L
  have key : impostorBar ε g L - revealBar g
      = ε * L / ((stake ε g L + (1 - ε)) * (1 + g)) := by
    rw [impostorBar, revealBar]
    field_simp
    unfold stake
    ring
  have hden : 1 / 2 ≤ (stake ε g L + (1 - ε)) * (1 + g) := by nlinarith
  have : ε * L / ((stake ε g L + (1 - ε)) * (1 + g)) ≤ 2 * ε * L := by
    rw [div_le_iff₀ (by linarith)]
    nlinarith
  linarith

/-- **WE weight alone decides.** Above `g/(1+g) + 2·ε·L`, reveal to a checked partner. -/
theorem checked_reveals {α ε g L : ℝ} (hg : 0 ≤ g) (hε0 : 0 ≤ ε) (hε : ε ≤ 1 / 2) (hL : 0 ≤ L)
    (hα : revealBar g + 2 * ε * L ≤ α) : withholdF α ε g ≤ revealF α ε L :=
  (checked_reveal_iff hg hε0 (by linarith) hL).mpr ((impostorBar_le hg hε0 hε hL).trans hα)

/-- **IRL's size.** With `ε ≤ (d+1)/2^128`, `d + 1 ≤ 256` and a loss `L ≤ 2^100`, the gap `2·ε·L`
is at most `2^-19`. -/
theorem irl_gap_tiny {ε L : ℝ} {d : ℕ} (hε : ε ≤ ((d : ℝ) + 1) / 2 ^ 128)
    (hd : d + 1 ≤ 256) (hL0 : 0 ≤ L) (hL : L ≤ 2 ^ 100) : 2 * ε * L ≤ 1 / 2 ^ 19 := by
  have hd' : ((d : ℝ) + 1) ≤ 256 := by exact_mod_cast hd
  have hε' : ε ≤ 256 / 2 ^ 128 := hε.trans (by gcongr)
  calc 2 * ε * L ≤ 2 * (256 / 2 ^ 128) * 2 ^ 100 := by gcongr
    _ = 1 / 2 ^ 19 := by norm_num

/-- **A failed check is refused.** A partner whose check failed is fake (`p = 1`); with any ME left
(`α < 1`) and a real loss (`L > 0`), holding out beats revealing. -/
theorem failed_refused {α g L : ℝ} (hα : α < 1) (hL : 0 < L) :
    revealF α 1 L < withholdF α 1 g := by
  unfold revealF withholdF WE
  nlinarith

end WEWayKeyShare
