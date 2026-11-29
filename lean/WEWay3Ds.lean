/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
The WE Way™ is a trademark; used here exactly as listed.
Behavioral parts of the WEWay model from Shills' "3 D's of Digital: Design, Develop,
Deliver" (presented 2023; methods crafted 2018 to 2022).
Status: verified 2026-11-29. Compiles in Lean 4 with Mathlib (formal-conjectures); every
theorem depends only on the standard axioms (propext, Classical.choice, Quot.sound); no sorry.
-/
module

public import FormalConjecturesUtil

@[expose] public section

open Filter Topology

namespace WEWay.ThreeDs

def wePayoff2 (α me we : ℝ) : ℝ := (1 - α) * me + α * we

def ResearchGap {ι : Type*} (we weHat : ι → ℝ) (ε : ℝ) : Prop :=
  ∀ i, |weHat i - we i| ≤ ε

def FiftyFiftyChoice {ι : Type*} (me weHat : ι → ℝ) (x : ι) : Prop :=
  ∀ y, wePayoff2 (1 / 2) (me y) (weHat y) ≤ wePayoff2 (1 / 2) (me x) (weHat x)

@[category test, AMS 91]
theorem research_closes_the_gap {ι : Type*} (me we weHat : ι → ℝ) (ε : ℝ)
    (hgap : ResearchGap we weHat ε) (x : ι) (hx : FiftyFiftyChoice me weHat x) (y : ι) :
    me y + we y ≤ me x + we x + 2 * ε := by
  have hxy := hx y
  unfold wePayoff2 at hxy
  have h1 := abs_le.mp (hgap x)
  have h2 := abs_le.mp (hgap y)
  linarith [h1.1, h1.2, h2.1, h2.2]

@[category test, AMS 91]
theorem full_research_fifty_fifty_is_best {ι : Type*} (me we : ι → ℝ) (x : ι)
    (hx : FiftyFiftyChoice me we x) (y : ι) : me y + we y ≤ me x + we x := by
  have h := research_closes_the_gap me we we 0 (fun i => by simp) x hx y
  linarith

@[category test, AMS 91]
theorem guessing_can_fail :
    ∃ me we weHat : Fin 2 → ℝ, FiftyFiftyChoice me weHat 0 ∧
      me 0 + we 0 < me 1 + we 1 := by
  refine ⟨![1, 0], ![0, 2], ![0, 0], ?_, ?_⟩
  · intro y
    fin_cases y <;> norm_num [wePayoff2]
  · norm_num

@[category test, AMS 91]
theorem three_ds_loop_bound (ε : ℕ → ℝ) (ρ : ℝ) (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1)
    (h : ∀ t, ε (t + 1) ≤ (1 - ρ) * ε t) (t : ℕ) :
    ε t ≤ (1 - ρ) ^ t * ε 0 := by
  induction t with
  | zero => simp
  | succ t ih =>
    calc ε (t + 1) ≤ (1 - ρ) * ε t := h t
      _ ≤ (1 - ρ) * ((1 - ρ) ^ t * ε 0) := mul_le_mul_of_nonneg_left ih (by linarith)
      _ = (1 - ρ) ^ (t + 1) * ε 0 := by ring

@[category test, AMS 91]
theorem three_ds_loop_converges (ε : ℕ → ℝ) (ρ : ℝ) (hρ0 : 0 < ρ) (hρ1 : ρ ≤ 1)
    (hnn : ∀ t, 0 ≤ ε t) (h : ∀ t, ε (t + 1) ≤ (1 - ρ) * ε t) :
    Tendsto ε atTop (𝓝 0) := by
  have hg : Tendsto (fun t : ℕ => (1 - ρ) ^ t * ε 0) atTop (𝓝 0) := by
    simpa using
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by linarith) (by linarith : 1 - ρ < 1)).mul_const
        (ε 0)
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hg hnn
    (three_ds_loop_bound ε ρ hρ0.le hρ1 h)

@[category test, AMS 91]
theorem weway_loop {ι : Type*} (me we : ι → ℝ) (weHat : ℕ → ι → ℝ) (ε : ℕ → ℝ) (ρ : ℝ)
    (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1) (hgap : ∀ t, ResearchGap we (weHat t) (ε t))
    (hloop : ∀ t, ε (t + 1) ≤ (1 - ρ) * ε t) (x : ℕ → ι)
    (hx : ∀ t, FiftyFiftyChoice me (weHat t) (x t)) (t : ℕ) (y : ι) :
    me y + we y ≤ me (x t) + we (x t) + 2 * ((1 - ρ) ^ t * ε 0) := by
  have h1 := research_closes_the_gap me we (weHat t) (ε t) (hgap t) (x t) (hx t) y
  have h2 := three_ds_loop_bound ε ρ hρ0 hρ1 hloop t
  linarith

@[category test, AMS 91]
theorem early_listening_saves (cost : ℕ → ℝ) (hcost : Monotone cost) {s k : ℕ}
    (hsk : s ≤ k) : cost s ≤ cost k :=
  hcost hsk

end WEWay.ThreeDs
