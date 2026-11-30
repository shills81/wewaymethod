/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
WE > ME™ and The WE Way™ are trademarks; used here exactly as listed.

Open question 2: mixed WE weights. What happens when people in a group hold different
WE weights? Two answers, both in the model.

  * Shared pot. Each person's gain from putting one more unit into the pot is
    α_i − (1 − r/n), whatever everyone else does. So each person contributes exactly
    when their own WE weight clears the bar 1 − r/n, and everyone contributing is
    stable exactly when EVERY person clears it. One person below the bar is enough to
    break it; a high average does not cover for them.
  * Only 50/50, for a pair. The best joint outcome is stable in every two-person game
    exactly when BOTH people are at 50/50. A pair at 30/70 and 70/30 averages to 50/50
    but still fails.

Status: verified 2026-11-30. Compiles in Lean 4.33.1 with Mathlib (formal-conjectures, full
header); every theorem depends only on the standard axioms (propext, Classical.choice,
Quot.sound); no sorry. Standalone file; it repeats the definitions it needs.
-/
module

public import FormalConjecturesUtil

@[expose] public section

open Finset BigOperators

namespace WEWay.Mixed

/-! ## Shared pot with mixed weights -/

/-- ME payoff in the shared pot. Each person starts with 1 unit and puts `c j` into the
pot; the pot is multiplied by `r` and shared equally among the `n` people. -/
noncomputable def potPayoff {n : ℕ} (r : ℝ) (c : Fin n → ℝ) (j : Fin n) : ℝ :=
  1 - c j + r / n * ∑ k, c k

/-- WE payoff when person `i` has their own WE weight `α i`: own payoff weighted
`1 - α i`, the average of everyone else's weighted `α i`. -/
noncomputable def wePayoffMixed {n : ℕ} (α : Fin n → ℝ) (u : Fin n → ℝ) (i : Fin n) : ℝ :=
  (1 - α i) * u i + α i / ((n : ℝ) - 1) * ∑ j ∈ univ.erase i, u j

/-- The key identity. Changing person `i`'s contribution from `x'` to `x` changes their WE
payoff by `(x - x') · (α i - (1 - r/n))`, whatever everyone else puts in. -/
@[category research solved, AMS 91]
theorem pot_gain_mixed {n : ℕ} (hn : 2 ≤ n) (r : ℝ) (α : Fin n → ℝ) (c : Fin n → ℝ)
    (i : Fin n) (x x' : ℝ) :
    wePayoffMixed α (potPayoff r (Function.update c i x)) i -
        wePayoffMixed α (potPayoff r (Function.update c i x')) i =
      (x - x') * (α i - (1 - r / n)) := by
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (n : ℝ) ≠ 0 := by positivity
  have hn1 : (n : ℝ) - 1 ≠ 0 := by intro h; linarith
  have hcard : ((univ.erase i).card : ℝ) = (n : ℝ) - 1 := by
    rw [card_erase_of_mem (mem_univ i), card_univ, Fintype.card_fin,
      Nat.cast_sub (by omega : 1 ≤ n)]
    simp
  -- the total in the pot after the change
  have htot : ∀ y, ∑ k, Function.update c i y k = ∑ k, c k - c i + y := by
    intro y
    rw [Finset.sum_update_of_mem (mem_univ i), ← Finset.add_sum_erase _ _ (mem_univ i),
      Finset.sdiff_singleton_eq_erase]
    ring
  -- everyone else's payoffs, summed
  have hothers : ∀ y, ∑ j ∈ univ.erase i, potPayoff r (Function.update c i y) j =
      ∑ j ∈ univ.erase i, (1 - c j) + ((n : ℝ) - 1) * (r / n * (∑ k, c k - c i + y)) := by
    intro y
    have : ∀ j ∈ univ.erase i, potPayoff r (Function.update c i y) j =
        (1 - c j) + r / n * (∑ k, c k - c i + y) := by
      intro j hj
      rw [potPayoff, htot, Function.update_of_ne (ne_of_mem_erase hj)]
    rw [Finset.sum_congr rfl this, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul,
      hcard]
  simp only [wePayoffMixed, hothers]
  simp only [potPayoff, htot, Function.update_self]
  field_simp
  ring

/-- Contributing is the better choice for person `i`, whatever the others do, exactly when
their own WE weight clears the bar: if `α i ≥ 1 - r/n`, putting in more never lowers
their WE payoff. -/
@[category research solved, AMS 91]
theorem contribute_is_best_of_clears_bar {n : ℕ} (hn : 2 ≤ n) (r : ℝ) (α : Fin n → ℝ)
    (c : Fin n → ℝ) (i : Fin n) (hα : 1 - r / n ≤ α i) (x x' : ℝ) (hx : x' ≤ x) :
    wePayoffMixed α (potPayoff r (Function.update c i x')) i ≤
      wePayoffMixed α (potPayoff r (Function.update c i x)) i := by
  have h := pot_gain_mixed hn r α c i x x'
  nlinarith [mul_nonneg (sub_nonneg.mpr hx) (sub_nonneg.mpr hα)]

/-- If person `i` is below the bar, keeping back any amount strictly raises their WE
payoff, whatever the others do. -/
@[category research solved, AMS 91]
theorem keep_back_of_below_bar {n : ℕ} (hn : 2 ≤ n) (r : ℝ) (α : Fin n → ℝ)
    (c : Fin n → ℝ) (i : Fin n) (hα : α i < 1 - r / n) (x x' : ℝ) (hx : x' < x) :
    wePayoffMixed α (potPayoff r (Function.update c i x)) i <
      wePayoffMixed α (potPayoff r (Function.update c i x')) i := by
  have h := pot_gain_mixed hn r α c i x x'
  nlinarith [mul_pos (sub_pos.mpr hx) (sub_pos.mpr hα)]

/-- Everyone putting in their full unit is stable (nobody gains by putting in any less,
down to nothing) exactly when EVERY person's WE weight is at least `1 - r/n`. -/
@[category research solved, AMS 91]
theorem shared_pot_mixed_threshold {n : ℕ} (hn : 2 ≤ n) (r : ℝ) (α : Fin n → ℝ) :
    (∀ i : Fin n, ∀ x : ℝ, 0 ≤ x → x ≤ 1 →
      wePayoffMixed α (potPayoff r (Function.update (fun _ => 1) i x)) i ≤
        wePayoffMixed α (potPayoff r (fun _ => (1 : ℝ))) i) ↔
      ∀ i, 1 - r / n ≤ α i := by
  have hfull : ∀ i : Fin n,
      Function.update (fun _ : Fin n => (1 : ℝ)) i 1 = fun _ => (1 : ℝ) := by
    intro i; funext j; by_cases h : j = i <;> simp [h]
  constructor
  · intro h i
    by_contra hlt
    push Not at hlt
    have key := h i 0 le_rfl zero_le_one
    have := keep_back_of_below_bar hn r α (fun _ => 1) i hlt 1 0 zero_lt_one
    rw [hfull i] at this
    linarith
  · intro h i x _ hx1
    have := contribute_is_best_of_clears_bar hn r α (fun _ => 1) i (h i) 1 x hx1
    rwa [hfull i] at this

/-! ## Only 50/50, with mixed weights in a pair -/

/-- WE payoff in a two-person game where person `i` has their own weight `α i`. -/
def W2m (α : Fin 2 → ℝ) (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (i : Fin 2) (a : Fin 2 × Fin 2) :
    ℝ :=
  (1 - α i) * u i a + α i * u (if i = 0 then 1 else 0) a

/-- `a` is stable: neither person can raise their own WE payoff by changing only their own
action. -/
def IsWENashM (α : Fin 2 → ℝ) (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (a : Fin 2 × Fin 2) : Prop :=
  (∀ x : Fin 2, W2m α u 0 (x, a.2) ≤ W2m α u 0 a) ∧
  (∀ y : Fin 2, W2m α u 1 (a.1, y) ≤ W2m α u 1 a)

def welfare (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (a : Fin 2 × Fin 2) : ℝ := u 0 a + u 1 a

/-- "Pass it over" game for person 0: person 0's action decides who holds one unit. -/
def passGame0 (i : Fin 2) (a : Fin 2 × Fin 2) : ℝ :=
  if i = 0 then (if a.1 = 0 then 0 else 1) else (if a.1 = 0 then 1 else 0)

/-- The same game with the roles swapped: person 1 decides who holds the unit. -/
def passGame1 (i : Fin 2) (a : Fin 2 × Fin 2) : ℝ :=
  if i = 1 then (if a.2 = 0 then 0 else 1) else (if a.2 = 0 then 1 else 0)

/-- Only 50/50 works, for a pair with different weights: the best joint outcome is stable
in EVERY two-person, two-action game exactly when BOTH people are at 50/50. Being 50/50 on
average (for example 30/70 and 70/30) is not enough. -/
@[category research solved, AMS 91]
theorem only_fifty_fifty_mixed (α : Fin 2 → ℝ) :
    (∀ (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (a : Fin 2 × Fin 2),
      (∀ b, welfare u b ≤ welfare u a) → IsWENashM α u a) ↔
      α 0 = 1 / 2 ∧ α 1 = 1 / 2 := by
  constructor
  · intro h
    -- in the pass-it-over games every outcome has joint total 1, so every outcome must
    -- be stable
    have h0 := fun a => h passGame0 a (fun b => by
      fin_cases a <;> fin_cases b <;> simp [welfare, passGame0])
    have h1 := fun a => h passGame1 a (fun b => by
      fin_cases a <;> fin_cases b <;> simp [welfare, passGame1])
    have e1 := (h0 (0, 0)).1 1
    have e2 := (h0 (1, 0)).1 0
    have e3 := (h1 (0, 0)).2 1
    have e4 := (h1 (0, 1)).2 0
    simp [W2m, passGame0, passGame1] at e1 e2 e3 e4
    constructor <;> linarith
  · rintro ⟨h0, h1⟩ u a hmax
    constructor
    · intro x
      have := hmax (x, a.2)
      simp only [W2m, h0, welfare] at this ⊢
      norm_num
      linarith
    · intro y
      have := hmax (a.1, y)
      simp only [W2m, h1, welfare] at this ⊢
      norm_num
      linarith

/-- A concrete check: a pair at 30/70 and 70/30 averages to 50/50 but fails. -/
@[category test, AMS 91]
theorem average_is_not_enough :
    ¬ (∀ (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (a : Fin 2 × Fin 2),
      (∀ b, welfare u b ≤ welfare u a) → IsWENashM ![3 / 10, 7 / 10] u a) := by
  rw [only_fifty_fifty_mixed]
  norm_num

end WEWay.Mixed
