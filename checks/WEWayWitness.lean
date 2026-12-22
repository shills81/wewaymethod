/-
Copyright 2026 Michelle Farkas (Shills). The WEWay Method is the original work of Michelle Farkas (Shills).
AI-drafted by Claude (statements and proofs), December 22, 2026, for Shills' review.

Witnesses: one worked case for each main theorem.

A theorem of the form "if these conditions hold, then ..." says nothing if no case meets the conditions.
Each theorem below takes the main theorem of the same name and applies it to actual numbers. Lean accepts
the application only if every condition of the main theorem is met at those numbers, so each one shows that
the conditions can be met together. For an "exactly when" theorem the witness gives a case on each side of
the bar: one weight that clears it and one that does not.

These are checks on the theorems, not new results. They are not part of the count of 274.
What each main theorem says is in the files under lean/ and crypto/lean/.
-/
import FormalConjectures.Other.WEWayMethod
import FormalConjectures.Other.WEWayMaster
import FormalConjectures.Other.WEWay3Ds
import FormalConjectures.Other.WEWayCircle
import FormalConjectures.Other.WEWayMixed
import FormalConjectures.Other.WEWayRepeated
import FormalConjectures.Other.WEWayCircleGeneral
import FormalConjectures.Other.WEWayAltruism
import FormalConjectures.Other.WEWaySVO
import FormalConjectures.Other.WEWayHumanAI
import FormalConjectures.Other.WEWayCirclePotential
import FormalConjectures.Other.WEWayNetwork
import WEWayKeyShare4
import WEWayCheckBound
import WEWayMigration
import Mathlib.FieldTheory.Finite.GaloisField

open Finset Filter Topology

namespace WEWayWitness

/-! ## Core method (`WEWayMethod`, `WEWayMaster`)

The cooperate-or-betray payoffs are T = 5, R = 3, P = 1, S = 0 throughout. -/

/-- Theorem 6: at 1/2 the pair's best option is always chosen; at 1/3 it is not. -/
theorem only_fifty_fifty :
    (∀ (me we : Fin 2 → ℝ) (o : Fin 2), (∀ o', me o' + we o' ≤ me o + we o) →
      ∀ o', WEWay.wePayoff2 (1 / 2) (me o') (we o') ≤ WEWay.wePayoff2 (1 / 2) (me o) (we o)) ∧
    ¬ (∀ (me we : Fin 2 → ℝ) (o : Fin 2), (∀ o', me o' + we o' ≤ me o + we o) →
      ∀ o', WEWay.wePayoff2 (1 / 3) (me o') (we o') ≤ WEWay.wePayoff2 (1 / 3) (me o) (we o)) :=
  ⟨(WEWay.only_fifty_fifty _).2 rfl,
    fun h => absurd ((WEWay.only_fifty_fifty _).1 h) (by norm_num)⟩

/-- 1/2 is its own mirror image; 1/3 is not. -/
theorem balance_point_unique :
    (∀ me we : ℝ, WEWay.wePayoff2 (1 / 2) me we = WEWay.wePayoff2 (1 / 2) we me) ∧
    ¬ (∀ me we : ℝ, WEWay.wePayoff2 (1 / 3) me we = WEWay.wePayoff2 (1 / 3) we me) :=
  ⟨(WEWay.balance_point_unique _).2 rfl,
    fun h => absurd ((WEWay.balance_point_unique _).1 h) (by norm_num)⟩

/-- Theorem 1: the bar is 2/5. Weight 1/2 clears it, weight 1/4 does not. -/
theorem pd_cooperation_stable_iff :
    ((1 - 1 / 2) * 5 + 1 / 2 * 0 ≤ (3 : ℝ)) ∧ ¬ ((1 - 1 / 4) * 5 + 1 / 4 * 0 ≤ (3 : ℝ)) :=
  ⟨(WEWay.pd_cooperation_stable_iff 5 3 0 (1 / 2) (by norm_num)).2 (by norm_num),
    fun h => absurd ((WEWay.pd_cooperation_stable_iff 5 3 0 (1 / 4) (by norm_num)).1 h)
      (by norm_num)⟩

theorem pd_cooperation_stable_of_half : (1 - 1 / 2) * 5 + 1 / 2 * 0 ≤ (3 : ℝ) :=
  WEWay.pd_cooperation_stable_of_half 5 3 0 (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Three people with payoffs 6, 3, 0: at α = 2/3 the first person's WE payoff is the average, 3. -/
theorem equal_standing_is_average :
    WEWay.wePayoff ((((3 : ℕ) : ℝ) - 1) / ((3 : ℕ) : ℝ)) ![6, 3, 0] 0 = 3 := by
  rw [WEWay.equal_standing_is_average (by norm_num)]
  have h2 : (![6, 3, 0] : Fin 3 → ℝ) 2 = 0 := rfl
  norm_num [Fin.sum_univ_three, h2]

/-- Two people who each choose 0 or 1 and each get the sum of the choices: both choosing 1 is
the group's best outcome, and neither can raise the total alone. -/
theorem welfare_max_is_stable :
    ∀ i (x : Fin 2),
      ∑ _j : Fin 2, (∑ k, ((Function.update (fun _ : Fin 2 => (1 : Fin 2)) i x k : Fin 2) : ℝ)) ≤
        ∑ _j : Fin 2, (∑ _k : Fin 2, (((1 : Fin 2) : ℕ) : ℝ)) :=
  WEWay.welfare_max_is_stable (A := fun _ : Fin 2 => Fin 2)
    (fun b _ => ∑ k, ((b k : ℕ) : ℝ)) (fun _ => 1) (fun b => by
      have h : ∀ k, ((b k : ℕ) : ℝ) ≤ 1 := fun k => by
        have := (b k).isLt
        exact_mod_cast Nat.le_of_lt_succ this
      simp only [Fin.sum_univ_two]
      norm_num
      linarith [h 0, h 1])

/-- Four people, pot doubled: the bar is 1/2. Weight 3/5 clears it, weight 1/4 does not. -/
theorem shared_pot_threshold :
    ((1 - 3 / 5) * (1 + 2 * (4 - 1) / 4) + 3 / 5 * (2 * (4 - 1) / 4) ≤ (2 : ℝ)) ∧
    ¬ ((1 - 1 / 4) * (1 + 2 * (4 - 1) / 4) + 1 / 4 * (2 * (4 - 1) / 4) ≤ (2 : ℝ)) :=
  ⟨(WEWay.shared_pot_threshold 4 2 (3 / 5) (by norm_num)).2 (by norm_num),
    fun h => absurd ((WEWay.shared_pot_threshold 4 2 (1 / 4) (by norm_num)).1 h) (by norm_num)⟩

/-- Theorem 3: start at 1/10, gain 1/5 per unit offered, need 1/2. An offer of 3 is enough; 1 is not. -/
theorem offer_before_ask :
    ((1 / 2 : ℝ) ≤ 1 / 10 + 1 / 5 * 3) ∧ ¬ ((1 / 2 : ℝ) ≤ 1 / 10 + 1 / 5 * 1) :=
  ⟨(WEWay.offer_before_ask (1 / 10) (1 / 5) (1 / 2) 3 (by norm_num)).2 (by norm_num),
    fun h => absurd ((WEWay.offer_before_ask (1 / 10) (1 / 5) (1 / 2) 1 (by norm_num)).1 h)
      (by norm_num)⟩

/-- Theorem 4: the weights 1/2, 3/4, 7/8, ... close half the distance to 1 each round. -/
theorem one_way_door :
    ∀ t : ℕ, (1 / 2 : ℝ) ≤ 1 - (1 / 2) ^ (t + 1) ∧ (1 : ℝ) - (1 / 2) ^ (t + 1) ≤ 1 ∧
      (1 : ℝ) - (1 / 2) ^ (t + 1) ≤ 1 - (1 / 2) ^ (t + 1 + 1) :=
  WEWay.one_way_door (fun t => 1 - (1 / 2) ^ (t + 1)) (1 / 2) (1 / 2) (by norm_num) (by norm_num)
    (fun t => by ring) (by norm_num) (by norm_num)

/-- Theorem 5: the patience bar is 1/2. Patience 3/4 clears it, 1/4 does not. -/
theorem we_way_works_for_me :
    ((1 - 3 / 4) * 5 + 3 / 4 * 1 ≤ (3 : ℝ)) ∧ ¬ ((1 - 1 / 4) * 5 + 1 / 4 * 1 ≤ (3 : ℝ)) :=
  ⟨(WEWay.we_way_works_for_me 5 3 1 (3 / 4) (by norm_num)).2 (by norm_num),
    fun h => absurd ((WEWay.we_way_works_for_me 5 3 1 (1 / 4) (by norm_num)).1 h) (by norm_num)⟩

theorem weway_threshold :
    ((1 - 1 / 2) * 5 + 1 / 2 * 0 ≤ (3 : ℝ)) ∧ ¬ ((1 - 1 / 4) * 5 + 1 / 4 * 0 ≤ (3 : ℝ)) :=
  ⟨(WEWay.Master.weway_threshold 5 3 0 (1 / 2) (by norm_num)).2 (by norm_num),
    fun h => absurd ((WEWay.Master.weway_threshold 5 3 0 (1 / 4) (by norm_num)).1 h)
      (by norm_num)⟩

/-! ## Listening (`WEWay3Ds`)

Two options: the first gives me 1 and you 0, the second gives me 0 and you 2. -/

/-- Theorem 7: I read your payoffs as 0 and 3/2, so my reading is off by 1/2 at most. -/
theorem research_closes_the_gap :
    ∀ y, ![(1 : ℝ), 0] y + ![(0 : ℝ), 2] y ≤ ![(1 : ℝ), 0] 1 + ![(0 : ℝ), 2] 1 + 2 * (1 / 2) :=
  WEWay.ThreeDs.research_closes_the_gap ![1, 0] ![0, 2] ![0, 3 / 2] (1 / 2)
    (by intro i; fin_cases i <;> norm_num [abs_le]) 1
    (by intro y; fin_cases y <;> norm_num [WEWay.ThreeDs.wePayoff2])

theorem full_research_fifty_fifty_is_best :
    ∀ y, ![(1 : ℝ), 0] y + ![(0 : ℝ), 2] y ≤ ![(1 : ℝ), 0] 1 + ![(0 : ℝ), 2] 1 :=
  WEWay.ThreeDs.full_research_fifty_fifty_is_best ![1, 0] ![0, 2] 1
    (by intro y; fin_cases y <;> norm_num [WEWay.ThreeDs.wePayoff2])

/-- A gap of 1, 1/2, 1/4, ... that halves each pass. -/
theorem three_ds_loop_bound : ∀ t : ℕ, (1 / 2 : ℝ) ^ t ≤ (1 - 1 / 2) ^ t * (1 / 2) ^ 0 :=
  WEWay.ThreeDs.three_ds_loop_bound (fun t => (1 / 2) ^ t) (1 / 2) (by norm_num) (by norm_num)
    (fun t => le_of_eq (by ring))

theorem three_ds_loop_converges : Tendsto (fun t : ℕ => (1 / 2 : ℝ) ^ t) atTop (𝓝 0) :=
  WEWay.ThreeDs.three_ds_loop_converges (fun t => (1 / 2) ^ t) (1 / 2) (by norm_num) (by norm_num)
    (fun t => by positivity) (fun t => le_of_eq (by ring))

/-- Theorem 8: on pass t your second payoff is read as 2 + (1/2)^t. -/
theorem weway_loop : ∀ (t : ℕ) (y : Fin 2),
    ![(1 : ℝ), 0] y + ![(0 : ℝ), 2] y ≤
      ![(1 : ℝ), 0] 1 + ![(0 : ℝ), 2] 1 + 2 * ((1 - 1 / 2) ^ t * (1 / 2) ^ 0) :=
  WEWay.ThreeDs.weway_loop ![1, 0] ![0, 2] (fun t => ![0, 2 + (1 / 2) ^ t]) (fun t => (1 / 2) ^ t)
    (1 / 2) (by norm_num) (by norm_num)
    (fun t i => by
      have h : (0 : ℝ) ≤ (1 / 2) ^ t := by positivity
      fin_cases i <;> simp)
    (fun t => le_of_eq (by ring)) (fun _ => 1)
    (fun t y => by
      have h : (0 : ℝ) ≤ (1 / 2) ^ t := by positivity
      fin_cases y
      · simp only [WEWay.ThreeDs.wePayoff2, Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_fin_one]
        linarith
      · exact le_rfl)

/-- A cost that grows by 1 per stage: fixing at stage 1 costs less than at stage 3. -/
theorem early_listening_saves : ((1 : ℕ) : ℝ) ≤ ((3 : ℕ) : ℝ) :=
  WEWay.ThreeDs.early_listening_saves (fun k : ℕ => (k : ℝ)) Nat.mono_cast (by norm_num)

/-! ## Spread on a grid (`WEWayMethod`, proof in `WEWayGrid`) -/

/-- Theorem 9 on the 3 × 3 grid: three people are enough and two never are. -/
theorem energy_finds_its_people_grid :
    (∃ S, S.card = 3 ∧ WEWay.Percolates 3 S) ∧ ∀ S, WEWay.Percolates 3 S → 3 ≤ S.card :=
  WEWay.energy_finds_its_people_grid 3 (by norm_num)

/-! ## Expand the Circle (`WEWayCircle`, `WEWayCircleGeneral`, `WEWayCirclePotential`) -/

/-- Theorem 10: it helps in cooperate-or-betray, and it fails in the game (4, 1, 5, 8). -/
theorem expand_circle_symmetric_iff :
    WEWay.Circle.ExpandHelps (WEWay.Circle.symGame 3 0 5 1) ∧
    ¬ WEWay.Circle.ExpandHelps (WEWay.Circle.symGame 4 1 5 8) :=
  ⟨(WEWay.Circle.expand_circle_symmetric_iff 3 0 5 1).2
      (by norm_num [WEWay.Circle.BadI, WEWay.Circle.BadII]),
    fun h => (WEWay.Circle.expand_circle_symmetric_iff 4 1 5 8).1 h
      (Or.inl WEWay.Circle.old_counterexample_in_family_I)⟩

theorem expand_circle_helps_pd :
    WEWay.Circle.ExpandHelps (WEWay.Circle.symGame 3 0 5 1) :=
  WEWay.Circle.expand_circle_helps_pd 5 3 1 0 (by norm_num) (by norm_num) (by norm_num)

/-- Cooperate-or-betray with T = 5, R = 3, P = 1, S = 0; `true` is cooperate. -/
def pd (i : Fin 2) (x : Bool × Bool) : ℝ :=
  match (if i = 0 then x.1 else x.2), (if i = 0 then x.2 else x.1) with
  | true, true => 3
  | true, false => 0
  | false, true => 5
  | false, false => 1

/-- Person 0 already prefers cooperating at 2/5, and still does at 1/2. -/
theorem we_choice_sticks :
    WEWay.CircleGeneral.W2 (1 / 2) pd 0 (false, true) ≤
      WEWay.CircleGeneral.W2 (1 / 2) pd 0 (true, true) :=
  WEWay.CircleGeneral.we_choice_sticks pd 0 (true, true) (false, true)
    (by norm_num [WEWay.CircleGeneral.welfare, pd]) (α := 2 / 5) (α' := 1 / 2)
    (by norm_num) (by norm_num) (by norm_num [WEWay.CircleGeneral.W2, pd])

/-- Both cooperating is stable at 2/5 and at 1, so it is stable at 1/2. -/
theorem stable_on_interval : WEWay.CircleGeneral.IsWENash (1 / 2) pd (true, true) :=
  WEWay.CircleGeneral.stable_on_interval pd (true, true) (α₁ := 2 / 5) (α₂ := 1 / 2) (α₃ := 1)
    (by norm_num) (by norm_num)
    (by constructor <;> intro a <;> cases a <;> norm_num [WEWay.CircleGeneral.W2, pd])
    (by constructor <;> intro a <;> cases a <;> norm_num [WEWay.CircleGeneral.W2, pd])

theorem best_is_stable_at_fifty_fifty : WEWay.CircleGeneral.IsWENash (1 / 2) pd (true, true) :=
  WEWay.CircleGeneral.best_is_stable_at_fifty_fifty pd (true, true) (by
    rintro ⟨a, b⟩; cases a <;> cases b <;> norm_num [WEWay.CircleGeneral.welfare, pd])

/-- The score Φ of the potential game below. -/
def phi (x : Bool × Bool) : ℝ :=
  match x with
  | (true, true) => 1
  | (false, false) => 2
  | _ => 0

/-- A potential game whose two people have different payoffs: person 1 gets 5 more when person 0
plays `true`. -/
def potGame (i : Fin 2) (x : Bool × Bool) : ℝ :=
  if i = 0 then phi x else phi x + (if x.1 = true then 5 else 0)

theorem potGame_isPotential : WEWay.CirclePotential.IsPotential potGame phi := by
  constructor
  · intro a a' b; simp [potGame]
  · intro a b b'; simp [potGame]

theorem we_game_is_potential :
    WEWay.CirclePotential.W2 (1 / 4) potGame 0 (true, true) -
        WEWay.CirclePotential.W2 (1 / 4) potGame 0 (false, true) =
      WEWay.CirclePotential.wePot (1 / 4) potGame phi (true, true) -
        WEWay.CirclePotential.wePot (1 / 4) potGame phi (false, true) :=
  (WEWay.CirclePotential.we_game_is_potential potGame_isPotential (1 / 4)).1 false true true

theorem exists_stable : ∃ x, WEWay.CirclePotential.IsWENash (1 / 4) potGame x :=
  WEWay.CirclePotential.exists_stable potGame_isPotential (1 / 4)

/-- Theorem 17: from α = 0 to α = 1/2 the settled outcome moves from (false, false), group total 4,
to (true, true), group total 7. -/
theorem expand_circle_potential :
    WEWay.CirclePotential.welfare potGame (false, false) ≤
      WEWay.CirclePotential.welfare potGame (true, true) :=
  WEWay.CirclePotential.expand_circle_potential potGame phi (α := 0) (α' := 1 / 2)
    (by norm_num) (by norm_num) (false, false) (true, true)
    (by rintro ⟨a, b⟩; cases a <;> cases b <;>
          norm_num [WEWay.CirclePotential.wePot, WEWay.CirclePotential.welfare, potGame, phi])
    (by rintro ⟨a, b⟩; cases a <;> cases b <;>
          norm_num [WEWay.CirclePotential.wePot, WEWay.CirclePotential.welfare, potGame, phi])

theorem potMax_half_is_best :
    ∀ z, WEWay.CirclePotential.welfare potGame z ≤
      WEWay.CirclePotential.welfare potGame (true, true) :=
  WEWay.CirclePotential.potMax_half_is_best potGame phi (true, true)
    (by rintro ⟨a, b⟩; cases a <;> cases b <;>
          norm_num [WEWay.CirclePotential.wePot, WEWay.CirclePotential.welfare, potGame, phi])

/-- Matching pennies: person 0 wants to match, person 1 wants to differ. -/
def pennies (i : Fin 2) (x : Fin 2 × Fin 2) : ℝ :=
  if i = 0 then (if x.1 = x.2 then 1 else 0) else (if x.1 = x.2 then 0 else 1)

/-- Every symmetric game has a potential, for example cooperate-or-betray; matching pennies has none. -/
theorem potential_2x2_iff :
    (∃ Φ, WEWay.CirclePotential.IsPotential (WEWay.Circle.symGame 3 0 5 1) Φ) ∧
    ¬ (∃ Φ, WEWay.CirclePotential.IsPotential pennies Φ) :=
  ⟨(WEWay.CirclePotential.potential_2x2_iff _).2
      (by norm_num [WEWay.CirclePotential.Cross, WEWay.Circle.symGame, WEWay.Circle.f]),
    fun h => absurd ((WEWay.CirclePotential.potential_2x2_iff _).1 h)
      (by norm_num [WEWay.CirclePotential.Cross, pennies])⟩

/-! ## Mixed weights (`WEWayMixed`) -/

/-- Four people, pot doubled, all at 3/5: putting in 1 instead of 0 is worth 1/10. -/
theorem pot_gain_mixed :
    WEWay.Mixed.wePayoffMixed (fun _ : Fin 4 => 3 / 5)
          (WEWay.Mixed.potPayoff 2 (Function.update (fun _ => 0) 0 1)) 0 -
        WEWay.Mixed.wePayoffMixed (fun _ : Fin 4 => 3 / 5)
          (WEWay.Mixed.potPayoff 2 (Function.update (fun _ => 0) 0 0)) 0 = 1 / 10 := by
  rw [WEWay.Mixed.pot_gain_mixed (by norm_num)]
  norm_num

/-- Theorem 12: with everyone at 3/5 the full pot is stable. With one person at 1/4 it is not. -/
theorem shared_pot_mixed_threshold :
    (∀ i : Fin 4, ∀ x : ℝ, 0 ≤ x → x ≤ 1 →
      WEWay.Mixed.wePayoffMixed (fun _ => 3 / 5)
          (WEWay.Mixed.potPayoff 2 (Function.update (fun _ => 1) i x)) i ≤
        WEWay.Mixed.wePayoffMixed (fun _ => 3 / 5) (WEWay.Mixed.potPayoff 2 (fun _ => (1 : ℝ))) i) ∧
    ¬ (∀ i : Fin 4, ∀ x : ℝ, 0 ≤ x → x ≤ 1 →
      WEWay.Mixed.wePayoffMixed ![3 / 5, 3 / 5, 3 / 5, 1 / 4]
          (WEWay.Mixed.potPayoff 2 (Function.update (fun _ => 1) i x)) i ≤
        WEWay.Mixed.wePayoffMixed ![3 / 5, 3 / 5, 3 / 5, 1 / 4]
          (WEWay.Mixed.potPayoff 2 (fun _ => (1 : ℝ))) i) :=
  ⟨(WEWay.Mixed.shared_pot_mixed_threshold (by norm_num) 2 _).2 (fun _ => by norm_num),
    fun h => absurd ((WEWay.Mixed.shared_pot_mixed_threshold (by norm_num) 2 _).1 h 3)
      (show ¬ (1 - 2 / ((4 : ℕ) : ℝ) ≤ (1 / 4 : ℝ)) by norm_num)⟩

/-- Theorem 11: both at 1/2 works. (30/70 and 70/30 fails: `WEWay.Mixed.average_is_not_enough`.) -/
theorem only_fifty_fifty_mixed :
    ∀ (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (a : Fin 2 × Fin 2),
      (∀ b, WEWay.Mixed.welfare u b ≤ WEWay.Mixed.welfare u a) →
        WEWay.Mixed.IsWENashM (fun _ => 1 / 2) u a :=
  (WEWay.Mixed.only_fifty_fifty_mixed _).2 ⟨rfl, rfl⟩

/-! ## Many rounds (`WEWayRepeated`) -/

open WEWay.Repeated in
/-- Theorem 13 at α = 0: the two bars are 1/2 and 2/3. Patience 3/4 clears both; 1/2 does not. -/
theorem offer_before_ask_repeated :
    (∀ x : ℕ → Bool, value 0 5 3 1 0 (3 / 4) true x ≤ value 0 5 3 1 0 (3 / 4) true allC) ∧
    ¬ (∀ x : ℕ → Bool, value 0 5 3 1 0 (1 / 2) true x ≤ value 0 5 3 1 0 (1 / 2) true allC) :=
  ⟨(WEWay.Repeated.offer_before_ask_repeated (by norm_num) (by norm_num)).2
      (by norm_num [Tw, Sw]),
    fun h => absurd ((WEWay.Repeated.offer_before_ask_repeated (by norm_num) (by norm_num)).1 h)
      (by norm_num [Tw, Sw])⟩

open WEWay.Repeated in
theorem offer_before_ask_repeated_thresholds :
    ∀ x : ℕ → Bool, value 0 5 3 1 0 (3 / 4) true x ≤ value 0 5 3 1 0 (3 / 4) true allC :=
  (WEWay.Repeated.offer_before_ask_repeated_thresholds (by norm_num) (by norm_num)
    (by norm_num [Tw]) (by norm_num [Sw])).2 (by norm_num [Tw, Sw])

open WEWay.Repeated in
/-- Cooperating is best at α = 0 with patience 3/4, so it still is at α = 1/2. -/
theorem more_we_less_patience :
    ∀ x : ℕ → Bool,
      value (1 / 2) 5 3 1 0 (3 / 4) true x ≤ value (1 / 2) 5 3 1 0 (3 / 4) true allC :=
  WEWay.Repeated.more_we_less_patience (α := 0) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) offer_before_ask_repeated.1

open WEWay.Repeated in
/-- At α = 1/2 no patience at all is needed. -/
theorem enough_we_no_patience_needed :
    ∀ x : ℕ → Bool, value (1 / 2) 5 3 1 0 0 true x ≤ value (1 / 2) 5 3 1 0 0 true allC :=
  WEWay.Repeated.enough_we_no_patience_needed (by norm_num) (by norm_num) (by norm_num)
    (by norm_num [Tw]) (by norm_num) (by norm_num) (by norm_num)

/-! ## Altruism and the SVO angle (`WEWayAltruism`, `WEWaySVO`) -/

/-- The other person. -/
def other (i : Fin 2) : Fin 2 := if i = 0 then 1 else 0

/-- The changes one person can make alone in a two-person game. -/
def alone (i : Fin 2) (x : Bool × Bool) : Set (Bool × Bool) :=
  if i = 0 then {y | y.2 = x.2} else {y | y.1 = x.1}

/-- Theorem 14: both cooperating is stable at α = 1/2, so it is stable at altruism weight 1. -/
theorem same_stable :
    WEWay.Altruism.IsStable (fun i x => WEWay.Altruism.Alt (WEWay.Altruism.toAlt (1 / 2)) (pd i x)
      (pd (other i) x)) alone (true, true) :=
  (WEWay.Altruism.same_stable (by norm_num) pd (fun i => pd (other i)) alone (true, true)).1 (by
    intro i y hy
    obtain ⟨a, b⟩ := y
    fin_cases i <;> cases a <;> cases b <;>
      simp_all [alone, other, pd, WEWay.Altruism.WE] <;> norm_num)

theorem same_stable_alt :
    WEWay.Altruism.IsStable (fun i x => WEWay.Altruism.WE (WEWay.Altruism.toWE 1) (pd i x)
      (pd (other i) x)) alone (true, true) :=
  (WEWay.Altruism.same_stable_alt (by norm_num) pd (fun i => pd (other i)) alone (true, true)).1 (by
    intro i y hy
    obtain ⟨a, b⟩ := y
    fin_cases i <;> cases a <;> cases b <;>
      simp_all [alone, other, pd, WEWay.Altruism.Alt] <;> norm_num)

theorem no_altruism_without_we :
    0 < WEWay.Altruism.toAlt (1 / 2) ∧ ¬ 0 < WEWay.Altruism.toAlt 0 :=
  ⟨(WEWay.Altruism.no_altruism_without_we (by norm_num)).2 (by norm_num),
    fun h => absurd ((WEWay.Altruism.no_altruism_without_we (by norm_num)).1 h) (by norm_num)⟩

/-- Theorem 15: the split (3/5, 4/5) is on the ring. -/
theorem ring_choice :
    (1 - 1 / 2) * (3 / 5) + 1 / 2 * (4 / 5) ≤
      (1 - 1 / 2) * ((1 - 1 / 2) / WEWay.SVO.len (1 / 2)) +
        1 / 2 * (1 / 2 / WEWay.SVO.len (1 / 2)) :=
  WEWay.SVO.ring_choice (1 / 2) (3 / 5) (4 / 5) (by norm_num)

theorem ring_choice_slope :
    1 / 4 / WEWay.SVO.len (1 / 4) =
      WEWay.SVO.slope (1 / 4) * ((1 - 1 / 4) / WEWay.SVO.len (1 / 4)) :=
  WEWay.SVO.ring_choice_slope (by norm_num)

theorem slope_one_iff : WEWay.SVO.slope (1 / 2) = 1 ∧ ¬ WEWay.SVO.slope (1 / 4) = 1 :=
  ⟨(WEWay.SVO.slope_one_iff (by norm_num)).2 rfl,
    fun h => absurd ((WEWay.SVO.slope_one_iff (by norm_num)).1 h) (by norm_num)⟩

/-! ## Humans and AI (`WEWayHumanAI`) -/

/-- Theorem 16 at exchange rate 2: weight 1/3 always picks the joint best; 1/2 does not. -/
theorem exchange_rate_balance :
    (∀ (me we : Fin 2 → ℝ) (o : Fin 2), (∀ o', 2 * me o' + we o' ≤ 2 * me o + we o) →
      ∀ o', WEWay.HumanAI.wePayoff2 (1 / 3) (me o') (we o') ≤
        WEWay.HumanAI.wePayoff2 (1 / 3) (me o) (we o)) ∧
    ¬ (∀ (me we : Fin 2 → ℝ) (o : Fin 2), (∀ o', 2 * me o' + we o' ≤ 2 * me o + we o) →
      ∀ o', WEWay.HumanAI.wePayoff2 (1 / 2) (me o') (we o') ≤
        WEWay.HumanAI.wePayoff2 (1 / 2) (me o) (we o)) :=
  ⟨(WEWay.HumanAI.exchange_rate_balance 2 (1 / 3) (by norm_num)).2 (by norm_num),
    fun h => absurd ((WEWay.HumanAI.exchange_rate_balance 2 (1 / 2) (by norm_num)).1 h)
      (by norm_num)⟩

/-- Both sides misread by 1/2, and the joint choice (the first option) is not the best one:
it loses 1, inside the bound of 2. -/
theorem two_sided_listening :
    ∀ y, ![(1 : ℝ), 1] y + ![(0 : ℝ), 1] y ≤
      ![(1 : ℝ), 1] 0 + ![(0 : ℝ), 1] 0 + 2 * (1 / 2 + 1 / 2) :=
  WEWay.HumanAI.two_sided_listening ![1, 1] ![0, 1] ![3 / 2, 1 / 2] ![1 / 2, 1 / 2] (1 / 2) (1 / 2)
    (by intro i; fin_cases i <;> norm_num [abs_le]) (by intro i; fin_cases i <;> norm_num [abs_le])
    0 (by intro y; fin_cases y <;> norm_num)

/-- Trust starts at 1, true reliability is 1/2, and trust moves half the way each round. -/
theorem calibrated_trust :
    Tendsto (fun t : ℕ => (1 / 2 : ℝ) + 1 / 2 * (1 / 2) ^ t) atTop (𝓝 (1 / 2)) :=
  WEWay.HumanAI.calibrated_trust (fun t => 1 / 2 + 1 / 2 * (1 / 2) ^ t) (1 / 2) (1 / 2)
    (by norm_num) (by norm_num) (fun t => by ring)

theorem trust_falls_when_too_high :
    (1 / 2 : ℝ) + 1 / 2 * (1 / 2) ^ (0 + 1) < 1 / 2 + 1 / 2 * (1 / 2) ^ 0 :=
  WEWay.HumanAI.trust_falls_when_too_high (fun t => 1 / 2 + 1 / 2 * (1 / 2) ^ t) (1 / 2) (1 / 2)
    (by norm_num) (fun t => by ring) 0 (by norm_num)

/-! ## Networks (`WEWayNetwork`)

The star has a hub (`none`) and k people around it (`some i`). -/

/-- Four people around a WE hub; the first `m` of them are WE. -/
def starState (hub : Bool) (m : ℕ) : Option (Fin 4) → Bool
  | none => hub
  | some i => decide (i.val < m)

lemma count_three : WEWay.Network.weCount (starState true 3) = 3 := by decide

lemma count_one : WEWay.Network.weCount (starState true 1) = 1 := by decide

/-- b = 5, c = 1: the WE hub scores 11, its ME neighbor 5, and the hub has the neighbors it needs. -/
theorem we_wins_neighbor_needs :
    (5 : ℝ) + 1 <
      (((WEWay.Network.nbrs (WEWay.Network.star 4) none).card : ℝ) - 1) * (5 - 1) :=
  WEWay.Network.we_wins_neighbor_needs (WEWay.Network.star 4) (b := 5) (c := 1) (by norm_num)
    (by norm_num) (s := starState true 3) (v := none) (w := some 3)
    ((WEWay.Network.star_adj_hub _).2 (by simp)) rfl rfl (by
      rw [WEWay.Network.score_hub, WEWay.Network.score_leaf, count_three]
      norm_num [starState, WEWay.Network.pay])

/-- Everyone copies the hub. -/
theorem star_takeover : ∀ v : Option (Fin 4), (fun _ => true : Option (Fin 4) → Bool) v = true :=
  WEWay.Network.star_takeover (k := 4) (b := 5) (c := 1) (by norm_num) (by norm_num)
    (s := starState true 3) (t := fun _ => true) rfl (by rw [count_three]; norm_num) (by
      have hub : WEWay.Network.score (WEWay.Network.star 4) 5 1 (starState true 3) none = 11 := by
        rw [WEWay.Network.score_hub, count_three]; norm_num [starState]
      have leaf : ∀ i : Fin 4,
          WEWay.Network.score (WEWay.Network.star 4) 5 1 (starState true 3) (some i) ≤ 5 := by
        intro i
        rw [WEWay.Network.score_leaf]
        fin_cases i <;> norm_num [starState, WEWay.Network.pay]
      intro v
      cases v with
      | none =>
        refine ⟨fun _ => rfl, ?_⟩
        rintro ⟨w, hw, hlt⟩
        cases w with
        | none => exact absurd rfl ((WEWay.Network.star_adj_hub _).1 hw)
        | some i => rw [hub] at hlt; linarith [leaf i]
      | some i =>
        have hadj : (WEWay.Network.star 4).Adj (some i) none :=
          (WEWay.Network.star_adj_leaf i _).2 rfl
        refine ⟨fun h => ?_, fun _ => ⟨none, hadj, ?_, ?_, rfl⟩⟩
        · have := h none hadj
          rw [hub] at this; linarith [leaf i]
        · rw [hub]; linarith [leaf i]
        · intro w' hw'
          rw [(WEWay.Network.star_adj_leaf i _).1 hw'])

/-- With only one WE person around it the WE hub scores 1, a ME neighbor 5, and the hub turns ME. -/
theorem star_collapse : (starState false 1) none = false :=
  WEWay.Network.star_collapse (k := 4) (b := 5) (c := 1) (by norm_num) (by norm_num)
    (s := starState true 1) (t := starState false 1) rfl (by rw [count_one]; norm_num) (j := 3) rfl (by
      have hub : WEWay.Network.score (WEWay.Network.star 4) 5 1 (starState true 1) none = 1 := by
        rw [WEWay.Network.score_hub, count_one]; norm_num [starState]
      have leaf : ∀ i : Fin 4,
          4 ≤ WEWay.Network.score (WEWay.Network.star 4) 5 1 (starState true 1) (some i) ∧
          WEWay.Network.score (WEWay.Network.star 4) 5 1 (starState true 1) (some i) ≤ 5 := by
        intro i
        rw [WEWay.Network.score_leaf]
        fin_cases i <;> norm_num [starState, WEWay.Network.pay]
      have last : WEWay.Network.score (WEWay.Network.star 4) 5 1 (starState true 1) (some 3) = 5 := by
        rw [WEWay.Network.score_leaf]; norm_num [starState, WEWay.Network.pay]
      have adj3 : (WEWay.Network.star 4).Adj none (some 3) :=
        (WEWay.Network.star_adj_hub _).2 (by simp)
      intro v
      cases v with
      | none =>
        refine ⟨fun h => ?_, fun _ => ⟨some 3, adj3, ?_, ?_, rfl⟩⟩
        · have := h _ adj3
          rw [hub, last] at this; norm_num at this
        · rw [hub, last]; norm_num
        · intro w' hw'
          cases w' with
          | none => exact absurd rfl ((WEWay.Network.star_adj_hub _).1 hw')
          | some i => rw [last]; exact (leaf i).2
      | some i =>
        refine ⟨fun _ => rfl, ?_⟩
        rintro ⟨w, hw, hlt⟩
        rw [(WEWay.Network.star_adj_leaf i _).1 hw, hub] at hlt
        linarith [(leaf i).1])

/-- A ME hub with four WE people around it scores 20, they score -1, and everyone turns ME. -/
theorem me_hub_wins : ∀ v : Option (Fin 4), (fun _ => false : Option (Fin 4) → Bool) v = false :=
  WEWay.Network.me_hub_wins (k := 4) (b := 5) (c := 1) (by norm_num) (by norm_num)
    (s := starState false 4) (t := fun _ => false) rfl (by
      have hub : 0 ≤ WEWay.Network.score (WEWay.Network.star 4) 5 1 (starState false 4) none := by
        rw [WEWay.Network.score_hub]
        have : (0 : ℝ) ≤ (WEWay.Network.weCount (starState false 4) : ℝ) := Nat.cast_nonneg _
        simp only [starState]
        norm_num
      have leaf : ∀ i : Fin 4,
          WEWay.Network.score (WEWay.Network.star 4) 5 1 (starState false 4) (some i) = -1 := by
        intro i
        rw [WEWay.Network.score_leaf]
        fin_cases i <;> norm_num [starState, WEWay.Network.pay]
      intro v
      cases v with
      | none =>
        refine ⟨fun _ => rfl, ?_⟩
        rintro ⟨w, hw, hlt⟩
        cases w with
        | none => exact absurd rfl ((WEWay.Network.star_adj_hub _).1 hw)
        | some i => rw [leaf i] at hlt; linarith
      | some i =>
        have hadj : (WEWay.Network.star 4).Adj (some i) none :=
          (WEWay.Network.star_adj_leaf i _).2 rfl
        refine ⟨fun h => ?_, fun _ => ⟨none, hadj, ?_, ?_, rfl⟩⟩
        · have := h none hadj
          rw [leaf i] at this; linarith
        · rw [leaf i]; linarith
        · intro w' hw'
          rw [(WEWay.Network.star_adj_leaf i _).1 hw'])

/-- A line of three people: WE at one end and in the middle, ME at the other end. -/
def lineBefore : Option (Fin 2) → Bool
  | none => true
  | some i => decide (i = 0)

/-- The same line after the middle person has copied the ME end, who scored more. -/
def lineAfter : Option (Fin 2) → Bool
  | none => false
  | some i => decide (i = 0)

/-- One round changes the line, and it turns nobody WE. -/
theorem low_degree_no_spread :
    lineBefore ≠ lineAfter ∧ ∀ v, lineAfter v = true → lineBefore v = true :=
  ⟨fun h => absurd (congrFun h none) (by decide),
    WEWay.Network.low_degree_no_spread (WEWay.Network.star 2) (b := 3) (c := 1) (by norm_num)
      (by norm_num) (by norm_num) (by decide) (Relation.ReflTransGen.single (by
        intro v
        cases v with
        | none =>
          refine Or.inr ⟨some 1, (WEWay.Network.star_adj_hub _).2 (by simp), ?_, rfl⟩
          have hc : WEWay.Network.weCount lineBefore = 1 := by decide
          rw [WEWay.Network.score_hub, WEWay.Network.score_leaf, hc]
          norm_num [lineBefore, WEWay.Network.pay]
        | some i => exact Or.inl rfl))⟩

/-- Three people who all know each other; person 0 is ME and the others are WE. -/
def oneME (v : Fin 3) : Bool := decide (v ≠ 0)

/-- After one round all three are ME. -/
theorem me_takes_over_complete :
    ∀ v : Fin 3, (fun _ => false : Fin 3 → Bool) v = false :=
  WEWay.Network.me_takes_over_complete (b := 3) (c := 1) (by norm_num) (by norm_num) (by norm_num)
    (s := oneME) (t := fun _ => false) (by
      have e0 : oneME 0 = false := rfl
      have e1 : oneME 1 = true := rfl
      have e2 : oneME 2 = true := rfl
      have n0 : WEWay.Network.nbrs (⊤ : SimpleGraph (Fin 3)) 0 = {1, 2} := by decide
      have n1 : WEWay.Network.nbrs (⊤ : SimpleGraph (Fin 3)) 1 = {0, 2} := by decide
      have n2 : WEWay.Network.nbrs (⊤ : SimpleGraph (Fin 3)) 2 = {0, 1} := by decide
      have s0 : WEWay.Network.score (⊤ : SimpleGraph (Fin 3)) 3 1 oneME 0 = 6 := by
        rw [WEWay.Network.score, n0, Finset.sum_pair (by decide)]
        norm_num [e0, e1, e2, WEWay.Network.pay]
      have s1 : WEWay.Network.score (⊤ : SimpleGraph (Fin 3)) 3 1 oneME 1 = 1 := by
        rw [WEWay.Network.score, n1, Finset.sum_pair (by decide)]
        norm_num [e0, e1, e2, WEWay.Network.pay]
      have s2 : WEWay.Network.score (⊤ : SimpleGraph (Fin 3)) 3 1 oneME 2 = 1 := by
        rw [WEWay.Network.score, n2, Finset.sum_pair (by decide)]
        norm_num [e0, e1, e2, WEWay.Network.pay]
      have top : ∀ w, WEWay.Network.score (⊤ : SimpleGraph (Fin 3)) 3 1 oneME w ≤ 6 := by
        rw [Fin.forall_fin_succ, Fin.forall_fin_two]
        refine ⟨s0.le, ?_, ?_⟩
        · exact s1.le.trans (by norm_num)
        · exact s2.le.trans (by norm_num)
      have low : ∀ v, v ≠ 0 →
          WEWay.Network.score (⊤ : SimpleGraph (Fin 3)) 3 1 oneME v = 1 := by
        intro v hv
        fin_cases v
        · exact absurd rfl hv
        · exact s1
        · exact s2
      intro v
      by_cases hv : v = 0
      · subst hv
        refine ⟨fun _ => rfl, ?_⟩
        rintro ⟨w, _, hlt⟩
        rw [s0] at hlt; linarith [top w]
      · have hadj : (⊤ : SimpleGraph (Fin 3)).Adj v 0 := hv
        refine ⟨fun h => ?_, fun _ => ⟨0, hadj, ?_, ?_, rfl⟩⟩
        · have := h 0 hadj
          rw [s0, low v hv] at this; norm_num at this
        · rw [s0, low v hv]; norm_num
        · intro w' _; rw [s0]; exact top w') (m := 0) rfl

/-! ## Key holders (`WEWayKeyShare` 1 to 4)

`g` is the value of holding the secret alone, `p` the chance of an impostor, `L` the loss to one. -/

open WEWayKeyShare in
/-- g = 1, so the bar is 1/2. -/
theorem reveal_best_iff :
    (withholdPay (3 / 5) 1 ≤ revealPay (3 / 5)) ∧ ¬ (withholdPay (1 / 4) 1 ≤ revealPay (1 / 4)) :=
  ⟨(WEWayKeyShare.reveal_best_iff (by norm_num)).2 (by norm_num [revealBar]),
    fun h => absurd ((WEWayKeyShare.reveal_best_iff (by norm_num)).1 h) (by norm_num [revealBar])⟩

open WEWayKeyShare in
theorem both_reveal_nash_iff :
    BothRevealNash (3 / 5) (1 / 2) 1 ∧ ¬ BothRevealNash (3 / 5) (1 / 4) 1 :=
  ⟨(WEWayKeyShare.both_reveal_nash_iff (by norm_num)).2 (by norm_num [revealBar]),
    fun h => absurd ((WEWayKeyShare.both_reveal_nash_iff (by norm_num)).1 h)
      (by norm_num [revealBar])⟩

open WEWayKeyShare in
/-- b = 1, c = 2, so the bar is 1/2. -/
theorem upgrade_best_iff :
    (waitPay (3 / 5) ≤ upgradePay (3 / 5) 1 2) ∧ ¬ (waitPay (1 / 4) ≤ upgradePay (1 / 4) 1 2) :=
  ⟨(WEWayKeyShare.upgrade_best_iff (by norm_num)).2 (by norm_num),
    fun h => absurd ((WEWayKeyShare.upgrade_best_iff (by norm_num)).1 h) (by norm_num)⟩

open WEWayKeyShare in
/-- Three holders: all at 3/5 works; one at 1/4 breaks it. -/
theorem all_reveal_nash_iff :
    (∀ i : Fin 3, WEn (3 / 5) (holdOut i 1) i ≤ WEn (3 / 5) (allReveal 3) i) ∧
    ¬ (∀ i : Fin 3, WEn (![3 / 5, 3 / 5, 1 / 4] i) (holdOut i 1) i ≤
        WEn (![3 / 5, 3 / 5, 1 / 4] i) (allReveal 3) i) :=
  ⟨(WEWayKeyShare.all_reveal_nash_iff (by norm_num) (fun _ => 3 / 5) (by norm_num)).2
      (fun _ => by norm_num [revealBar]),
    fun h => absurd
      ((WEWayKeyShare.all_reveal_nash_iff (by norm_num) ![3 / 5, 3 / 5, 1 / 4] (by norm_num)).1 h 2)
      (show ¬ (revealBar 1 ≤ (1 / 4 : ℝ)) by norm_num [revealBar])⟩

open WEWayKeyShare in
theorem pure_we_exploitable : withholdF 1 (1 / 2) 1 ≤ revealF 1 (1 / 2) 10 :=
  WEWayKeyShare.pure_we_exploitable (by norm_num) 1 10

open WEWayKeyShare in
theorem me_refuses_big_risk : revealF (1 / 2) (1 / 2) 10 < withholdF (1 / 2) (1 / 2) 1 :=
  WEWayKeyShare.me_refuses_big_risk (by norm_num) (by norm_num) (by norm_num) (by norm_num)

open WEWayKeyShare in
/-- p = 1/2, g = 1/2, L = 10: the band runs from 1/3 to 21/23. Weight 1/2 is inside,
1/4 is below it and 1 is above it. -/
theorem safe_band_iff :
    SafeBand (1 / 2) (1 / 2) (1 / 2) 10 ∧ ¬ SafeBand (1 / 4) (1 / 2) (1 / 2) 10 ∧
      ¬ SafeBand 1 (1 / 2) (1 / 2) 10 :=
  ⟨(WEWayKeyShare.safe_band_iff (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
      (by norm_num [revealBar, impostorBar, stake]),
    fun h => absurd
      ((WEWayKeyShare.safe_band_iff (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 h)
      (by norm_num [revealBar, impostorBar, stake]),
    fun h => absurd
      ((WEWayKeyShare.safe_band_iff (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 h)
      (by norm_num [revealBar, impostorBar, stake])⟩

open WEWayKeyShare in
theorem safe_band_nonempty : revealBar (1 / 2) < impostorBar (1 / 2) (1 / 2) 10 :=
  WEWayKeyShare.safe_band_nonempty (by norm_num) (by norm_num) (by norm_num) (by norm_num)

open WEWayKeyShare in
theorem pure_we_not_safe : ¬ SafeBand 1 (1 / 2) (1 / 2) 10 :=
  WEWayKeyShare.pure_we_not_safe (by norm_num)

open WEWayKeyShare in
theorem pure_me_not_safe : ¬ SafeBand 0 (1 / 2) (1 / 2) 10 :=
  WEWayKeyShare.pure_me_not_safe (by norm_num)

open WEWayKeyShare in
/-- g = 1, L = 10, and a fake passes the check with chance 1/1000: the bar is 1009/2008,
just above 1/2. -/
theorem checked_reveal_iff :
    (withholdF (3 / 5) (1 / 1000) 1 ≤ revealF (3 / 5) (1 / 1000) 10) ∧
    ¬ (withholdF (1 / 2) (1 / 1000) 1 ≤ revealF (1 / 2) (1 / 1000) 10) :=
  ⟨(WEWayKeyShare.checked_reveal_iff (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
      (by norm_num [impostorBar, stake]),
    fun h => absurd
      ((WEWayKeyShare.checked_reveal_iff (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 h)
      (by norm_num [impostorBar, stake])⟩

open WEWayKeyShare in
theorem impostorBar_le : impostorBar (1 / 1000) 1 10 ≤ revealBar 1 + 2 * (1 / 1000) * 10 :=
  WEWayKeyShare.impostorBar_le (by norm_num) (by norm_num) (by norm_num) (by norm_num)

theorem irl_gap_tiny : 2 * ((((3 : ℕ) : ℝ) + 1) / 2 ^ 128) * 2 ^ 100 ≤ (1 : ℝ) / 2 ^ 19 :=
  WEWayKeyShare.irl_gap_tiny (d := 3) le_rfl (by norm_num) (by norm_num) le_rfl

open WEWayKeyShare in
theorem failed_refused : revealF (1 / 2) 1 1 < withholdF (1 / 2) 1 1 :=
  WEWayKeyShare.failed_refused (by norm_num) (by norm_num)

/-! ## The check's bound (`WEWayCheckBound`) -/

instance : Fact (Nat.Prime 5) := ⟨by norm_num⟩

/-- Five field elements, one secret symbol changed from 1 to 2: at most 2 points let it pass. -/
theorem amd_pass_count :
    #(univ.filter fun x : ZMod 5 =>
      WEWayCheckBound.tag ![2] (x + 0) = WEWayCheckBound.tag ![1] x + 0) ≤ 1 + 1 :=
  WEWayCheckBound.amd_pass_count (F := ZMod 5) (d := 1) (by decide) ![1] ![2] 0 0
    (fun h => absurd (congrFun h.1 0) (by decide))

theorem amd_pass_fraction :
    ((#(univ.filter fun x : ZMod 5 =>
      WEWayCheckBound.tag ![2] (x + 0) = WEWayCheckBound.tag ![1] x + 0) : ℕ) : ℝ) /
        (Fintype.card (ZMod 5) : ℝ) ≤ (((1 : ℕ) : ℝ) + 1) / (Fintype.card (ZMod 5) : ℝ) :=
  WEWayCheckBound.amd_pass_fraction (F := ZMod 5) (d := 1) (by decide) ![1] ![2] 0 0
    (fun h => absurd (congrFun h.1 0) (by decide))

open Classical in
/-- A field with 2^128 elements exists (Mathlib's `GaloisField 2 128`), so the bound speaks about
something: with one secret symbol changed from 0 to 1 the pass chance is at most 2/2^128. -/
theorem amd_pass_fraction_gf128 :
    letI : Fintype (GaloisField 2 128) := Fintype.ofFinite _
    ((#(univ.filter fun x : GaloisField 2 128 =>
      WEWayCheckBound.tag ![1] (x + 0) = WEWayCheckBound.tag ![0] x + 0) : ℕ) : ℝ) /
        (Fintype.card (GaloisField 2 128) : ℝ) ≤ (((1 : ℕ) : ℝ) + 1) / 2 ^ 128 := by
  let _ : Fintype (GaloisField 2 128) := Fintype.ofFinite _
  exact WEWayCheckBound.amd_pass_fraction_gf128 (F := GaloisField 2 128) (d := 1)
    (by rw [← Nat.card_eq_fintype_card]; exact GaloisField.card 2 128 (by norm_num))
    (by norm_num) ![0] ![1] 0 0
    (fun h => one_ne_zero (α := GaloisField 2 128) (by simpa using congrFun h.1 0))

/-! ## Upgrading together (`WEWayMigration`)

Upgrading costs c = 2, is worth b = 1 to me and e = 1 to each other organization: the bar is 1/2. -/

open WEWayMigration in
theorem migrate_iff : 0 ≤ gain (3 / 5) 1 2 1 ∧ ¬ 0 ≤ gain (1 / 4) 1 2 1 :=
  ⟨(WEWayMigration.migrate_iff (by norm_num) (by norm_num)).2 (by norm_num [bar]),
    fun h => absurd ((WEWayMigration.migrate_iff (by norm_num) (by norm_num)).1 h)
      (by norm_num [bar])⟩

open WEWayMigration in
theorem bar_same_benefit : bar 1 2 1 = 1 - 1 / 2 :=
  WEWayMigration.bar_same_benefit (by norm_num)

open WEWayMigration in
/-- Three organizations, none upgraded yet. -/
theorem n_migrate_iff :
    (WEn (3 / 5) (mat 1 2 1 (Function.update (fun _ : Fin 3 => false) 0 false)) 0 ≤
      WEn (3 / 5) (mat 1 2 1 (Function.update (fun _ : Fin 3 => false) 0 true)) 0) ∧
    ¬ (WEn (1 / 4) (mat 1 2 1 (Function.update (fun _ : Fin 3 => false) 0 false)) 0 ≤
      WEn (1 / 4) (mat 1 2 1 (Function.update (fun _ : Fin 3 => false) 0 true)) 0) :=
  ⟨(WEWayMigration.n_migrate_iff (by norm_num) (by norm_num) (by norm_num) _ 0).2
      (by norm_num [bar]),
    fun h => absurd
      ((WEWayMigration.n_migrate_iff (by norm_num) (by norm_num) (by norm_num) _ 0).1 h)
      (by norm_num [bar])⟩

open WEWayMigration in
theorem all_upgrade_nash_iff :
    (∀ i : Fin 3, WEn (3 / 5) (mat 1 2 1 (Function.update (fun _ => true) i false)) i ≤
      WEn (3 / 5) (mat 1 2 1 (fun _ => true)) i) ∧
    ¬ (∀ i : Fin 3,
      WEn (![3 / 5, 3 / 5, 1 / 4] i) (mat 1 2 1 (Function.update (fun _ => true) i false)) i ≤
        WEn (![3 / 5, 3 / 5, 1 / 4] i) (mat 1 2 1 (fun _ => true)) i) :=
  ⟨(WEWayMigration.all_upgrade_nash_iff (by norm_num) (by norm_num) (by norm_num)
      (fun _ => 3 / 5)).2 (fun _ => by norm_num [bar]),
    fun h => absurd
      ((WEWayMigration.all_upgrade_nash_iff (by norm_num) (by norm_num) (by norm_num)
        ![3 / 5, 3 / 5, 1 / 4]).1 h 2)
      (show ¬ (bar 1 2 1 ≤ (1 / 4 : ℝ)) by norm_num [bar])⟩

open WEWayMigration in
/-- Three organizations at α = 2/3: they upgrade when e = 1 (the group gains 1) and not when
e = 1/4 (the group loses 1/2). -/
theorem group_weight_iff :
    0 ≤ gain ((((3 : ℕ) : ℝ) - 1) / ((3 : ℕ) : ℝ)) 1 2 1 ∧
    ¬ 0 ≤ gain ((((3 : ℕ) : ℝ) - 1) / ((3 : ℕ) : ℝ)) 1 2 (1 / 4) :=
  ⟨(WEWayMigration.group_weight_iff (by norm_num) 1 2 1).2 (by norm_num),
    fun h => absurd ((WEWayMigration.group_weight_iff (by norm_num) 1 2 (1 / 4)).1 h)
      (by norm_num)⟩

open WEWayMigration in
theorem full_beats_partial : 1 / 2 * gain (3 / 5) 1 2 1 ≤ 1 * gain (3 / 5) 1 2 1 :=
  WEWayMigration.full_beats_partial (by norm_num) (by norm_num [gain, WE])

open WEWayMigration in
theorem none_beats_partial : 1 / 2 * gain (1 / 4) 1 2 1 ≤ 0 * gain (1 / 4) 1 2 1 :=
  WEWayMigration.none_beats_partial (by norm_num) (by norm_num [gain, WE])

end WEWayWitness
