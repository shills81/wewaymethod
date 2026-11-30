/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
The WE Way™ and WE > ME™ are trademarks; used here exactly as listed.

The WE Way™ for humans and AI: first results.

One side of the game is an AI system. Its "payoff" is whatever objective it is given or
learns; nothing here says an AI has interests or feelings. The WE payoff is the same as in
`WEWayMethod.lean`: `W = (1 − α)·ME + α·WE`.

  * `exchange_rate_balance`: when one unit of the AI's payoff is worth c units of the human's
    (c > 0, joint payoff c·ME + WE), every option that maximizes the joint payoff also
    maximizes the AI's WE payoff if and only if α = 1/(1 + c). At c = 1 this is the 50/50 theorem (`exchange_rate_one`).
  * `two_sided_listening`: the AI misreads the human by at most ε_AI and the human misreads
    the AI by at most ε_human. A joint choice made on those readings loses at most
    2(ε_AI + ε_human) of joint payoff. With no misreading on either side, it loses nothing.
  * `trust_formula`, `calibrated_trust`: trust that moves a share γ of the way toward the
    AI's true reliability r each round converges to r. Unlike the one-way door of
    `one_way_door`, it also falls when it is too high (`trust_falls_when_too_high`).

The theorems cover the model. Whether real AI systems or real people behave this way is a
question for a study.

Status: verified 2026-11-30. Compiles in Lean 4.33.1 with Mathlib (formal-conjectures, full header); every theorem depends only on the standard axioms (propext, Classical.choice, Quot.sound); no sorry.
-/
module

public import FormalConjecturesUtil

@[expose] public section

open Filter Topology

namespace WEWay.HumanAI

/-- Two-person WE payoff: `(1 - α) · ME + α · WE` (same as `WEWay.wePayoff2`). -/
def wePayoff2 (α me we : ℝ) : ℝ := (1 - α) * me + α * we

/-- The exchange-rate balance point. If one unit of the AI's own payoff (ME) is worth `c`
units of the human's payoff (WE), the joint payoff is `c · ME + WE`. Every option that
maximizes it also maximizes the AI's WE payoff if and only if `α = 1 / (1 + c)`. -/
theorem exchange_rate_balance (c α : ℝ) (hc : 0 < c) :
    (∀ (me we : Fin 2 → ℝ) (o : Fin 2), (∀ o', c * me o' + we o' ≤ c * me o + we o) →
      ∀ o', wePayoff2 α (me o') (we o') ≤ wePayoff2 α (me o) (we o)) ↔
      α = 1 / (1 + c) := by
  have h1c : 0 < 1 + c := by linarith
  constructor
  · intro h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · -- too much ME: keeping 1 for itself beats giving c to the human
      have hlt' : α * (1 + c) < 1 := (lt_div_iff₀ h1c).mp hlt
      have key := h ![0, 1] ![c, 0] 0 (by
        rw [Fin.forall_fin_two]
        simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
        constructor <;> linarith) 1
      simp only [wePayoff2, Matrix.cons_val_zero, Matrix.cons_val_one] at key
      nlinarith
    · -- too much WE: giving c away beats keeping 1
      have hgt' : 1 < α * (1 + c) := (div_lt_iff₀ h1c).mp hgt
      have key := h ![1, 0] ![0, c] 0 (by
        rw [Fin.forall_fin_two]
        simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
        constructor <;> linarith) 1
      simp only [wePayoff2, Matrix.cons_val_zero, Matrix.cons_val_one] at key
      nlinarith
  · rintro rfl me we o hmax o'
    set k : ℝ := 1 / (1 + c) with hkdef
    have hk : k * (1 + c) = 1 := by
      rw [hkdef]; exact one_div_mul_cancel h1c.ne'
    have hk0 : 0 < k := by rw [hkdef]; exact one_div_pos.mpr h1c
    have e : ∀ m w : ℝ, wePayoff2 k m w = k * (c * m + w) := by
      intro m w
      unfold wePayoff2
      linear_combination (-m) * hk
    rw [e, e]
    exact mul_le_mul_of_nonneg_left (hmax o') hk0.le

/-- At exchange rate 1 the balance point is the 50/50 split. -/
theorem exchange_rate_one : (1 : ℝ) / (1 + 1) = 1 / 2 := by norm_num

/-- Two-sided listening. `ai o` and `human o` are the true payoffs of option `o`;
`aiHat`, `humanHat` are the readings the joint choice is made on, off by at most
`εAI` and `εHuman`. If `x` maximizes the read joint payoff, it is within
`2 (εAI + εHuman)` of the best true joint payoff. -/
theorem two_sided_listening {ι : Type*} (ai human aiHat humanHat : ι → ℝ) (εAI εHuman : ℝ)
    (hAI : ∀ o, |aiHat o - ai o| ≤ εAI) (hHuman : ∀ o, |humanHat o - human o| ≤ εHuman)
    (x : ι) (hx : ∀ y, aiHat y + humanHat y ≤ aiHat x + humanHat x) (y : ι) :
    ai y + human y ≤ ai x + human x + 2 * (εAI + εHuman) := by
  have a1 := abs_le.mp (hAI x)
  have a2 := abs_le.mp (hAI y)
  have b1 := abs_le.mp (hHuman x)
  have b2 := abs_le.mp (hHuman y)
  have := hx y
  linarith [a1.1, a1.2, a2.1, a2.2, b1.1, b1.2, b2.1, b2.2]

/-- With no misreading on either side, the joint choice is the best one. -/
theorem full_listening {ι : Type*} (ai human : ι → ℝ) (x : ι)
    (hx : ∀ y, ai y + human y ≤ ai x + human x) (y : ι) :
    ai y + human y ≤ ai x + human x := hx y

/-- Closed form of the trust update `τ (t + 1) = τ t + γ (r − τ t)`. -/
theorem trust_formula (τ : ℕ → ℝ) (γ r : ℝ) (hstep : ∀ t, τ (t + 1) = τ t + γ * (r - τ t))
    (t : ℕ) : τ t = r + (1 - γ) ^ t * (τ 0 - r) := by
  induction t with
  | zero => ring
  | succ n ih =>
    rw [hstep n, ih]
    ring

/-- Calibrated trust: trust converges to the AI's true reliability `r`. -/
theorem calibrated_trust (τ : ℕ → ℝ) (γ r : ℝ) (hγ0 : 0 < γ) (hγ1 : γ ≤ 1)
    (hstep : ∀ t, τ (t + 1) = τ t + γ * (r - τ t)) :
    Tendsto τ atTop (𝓝 r) := by
  have hp := tendsto_pow_atTop_nhds_zero_of_lt_one (by linarith : (0 : ℝ) ≤ 1 - γ)
    (by linarith : 1 - γ < 1)
  have h2 : Tendsto (fun t : ℕ => r + (1 - γ) ^ t * (τ 0 - r)) atTop
      (𝓝 (r + 0 * (τ 0 - r))) := (hp.mul_const (τ 0 - r)).const_add r
  rw [zero_mul, add_zero] at h2
  exact h2.congr (fun t => (trust_formula τ γ r hstep t).symm)

/-- Trust above the AI's true reliability comes down. -/
theorem trust_falls_when_too_high (τ : ℕ → ℝ) (γ r : ℝ) (hγ0 : 0 < γ)
    (hstep : ∀ t, τ (t + 1) = τ t + γ * (r - τ t)) (t : ℕ) (h : r < τ t) :
    τ (t + 1) < τ t := by
  rw [hstep t]
  have : 0 < γ * (τ t - r) := mul_pos hγ0 (sub_pos.mpr h)
  linarith

end WEWay.HumanAI
