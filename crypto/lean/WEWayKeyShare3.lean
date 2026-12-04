import WEWayKeyShare2

/-!
# The WE Way™ safe band for key holders

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills).

A key holder is **in the safe band** when they reveal to a verified partner (enough WE) AND refuse a
partner who may be an impostor with chance `p` (enough ME). This file proves the band is exactly
`g/(1+g) ≤ α < K/(K + 1 − p)` with `K = (1 − p)·g + p·L`, that it is never empty when there is real
risk (`p > 0`, `L > 0`), and that pure WE (α = 1) is never in it.
Facts about this model only, not about real attackers or cipher strength.
-/

namespace WEWayKeyShare

/-- Expected own-side stake when the partner may be fake. -/
def stake (p g L : ℝ) : ℝ := (1 - p) * g + p * L

/-- Upper edge of the band: above it, a holder reveals even to a likely impostor. -/
noncomputable def impostorBar (p g L : ℝ) : ℝ := stake p g L / (stake p g L + (1 - p))

/-- Being in the safe band: reveal to a verified partner, refuse a risky one. -/
def SafeBand (α p g L : ℝ) : Prop :=
  withholdPay α g ≤ revealPay α ∧ revealF α p L < withholdF α p g

theorem refuse_iff (α p g L : ℝ) :
    revealF α p L < withholdF α p g ↔ α * (1 - p) < (1 - α) * stake p g L := by
  unfold revealF withholdF WE stake
  constructor <;> intro h <;> nlinarith

/-- **The safe band, exactly.** -/
theorem safe_band_iff {α p g L : ℝ} (hg : 0 ≤ g) (hp0 : 0 ≤ p) (hp1 : p < 1) (hL : 0 ≤ L) :
    SafeBand α p g L ↔ revealBar g ≤ α ∧ α < impostorBar p g L := by
  have hK : 0 ≤ stake p g L := by unfold stake; positivity
  have hpos : 0 < stake p g L + (1 - p) := by linarith
  unfold SafeBand
  rw [reveal_best_iff hg, refuse_iff, impostorBar, lt_div_iff₀ hpos]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by nlinarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by nlinarith⟩

/-- **The band is never empty when the risk is real.** -/
theorem safe_band_nonempty {p g L : ℝ} (hg : 0 ≤ g) (hp0 : 0 < p) (hp1 : p < 1) (hL : 0 < L) :
    revealBar g < impostorBar p g L := by
  have h1 : 0 < 1 + g := by linarith
  have hK : 0 ≤ stake p g L := by unfold stake; positivity
  have hpos : 0 < stake p g L + (1 - p) := by linarith
  have hpL : 0 < p * L := mul_pos hp0 hL
  rw [revealBar, impostorBar, div_lt_div_iff₀ h1 hpos]
  unfold stake
  nlinarith

/-- So some WE weight is safe: it reveals to verified partners and refuses risky ones. -/
theorem exists_safe_weight {p g L : ℝ} (hg : 0 ≤ g) (hp0 : 0 < p) (hp1 : p < 1) (hL : 0 < L) :
    ∃ α, SafeBand α p g L :=
  ⟨revealBar g, (safe_band_iff hg hp0.le hp1 hL.le).2 ⟨le_rfl, safe_band_nonempty hg hp0 hp1 hL⟩⟩

/-- **Pure WE is never safe** when there is any chance of an impostor (`p < 1`). -/
theorem pure_we_not_safe {p g L : ℝ} (hp1 : p ≤ 1) : ¬ SafeBand 1 p g L := by
  rintro ⟨_, h⟩
  exact absurd (pure_we_exploitable hp1 g L) (not_le.2 h)

/-- **Pure ME is never safe** when exclusivity has value (`g > 0`): it will not reveal even to a
verified partner. -/
theorem pure_me_not_safe {p g L : ℝ} (hg : 0 < g) : ¬ SafeBand 0 p g L := by
  rintro ⟨h, _⟩
  exact absurd h (not_le.2 (selfish_withholds hg))

/-- At the 50/50 point a holder is in the safe band exactly when `g ≤ 1` and
`1 − p < (1 − p)·g + p·L`. -/
theorem fifty_fifty_safe_iff (p g L : ℝ) :
    SafeBand (1 / 2) p g L ↔ g ≤ 1 ∧ 1 - p < stake p g L := by
  unfold SafeBand
  rw [fifty_fifty_reveals_iff, refuse_iff]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linarith⟩

end WEWayKeyShare

#print axioms WEWayKeyShare.safe_band_iff
#print axioms WEWayKeyShare.exists_safe_weight
#print axioms WEWayKeyShare.pure_we_not_safe
