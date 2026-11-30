/-
Copyright 2026 Michelle Farkas (Shills). The WEWay Method is the original work of Michelle Farkas (Shills).
Planned home: WE Way Labs.

WE > ME™, The WE Way™, What's in it for WE?™, Turn ME into WE™, WE before ME™,
Energy Always Finds Its People™ and WE Reset™ are trademarks; used here exactly as listed.

Formal statements of the WEWay Method as mathematics, written in the style of
google-deepmind/formal-conjectures. Source write-up: paper/ in
https://github.com/shills81/wewaymethod

Status: verified 2026-11-29. Compiles in Lean 4 with Mathlib (formal-conjectures); every
theorem depends only on the standard axioms (propext, Classical.choice, Quot.sound); no sorry.
-/
module

public import FormalConjecturesUtil
public import FormalConjectures.Other.WEWayGrid

@[expose] public section

open Finset BigOperators

namespace WEWay

/-! ## Core definitions -/

/-- Two-person WE payoff: `(1 - α) · ME + α · WE`, where `me` is my own payoff,
`we` is the other person's, and `α` is my WE weight. -/
def wePayoff2 (α me we : ℝ) : ℝ := (1 - α) * me + α * we

/-- n-person WE payoff of person `i`: own payoff weighted `1 - α`, the average of
everyone else's weighted `α`. -/
noncomputable def wePayoff {n : ℕ} (α : ℝ) (u : Fin n → ℝ) (i : Fin n) : ℝ :=
  (1 - α) * u i + α / ((n : ℝ) - 1) * ∑ j ∈ univ.erase i, u j

/-! ## ME is WE upside down -/

/-- Flip the WE weight to `1 - α` and swap whose payoff is whose: nothing changes. -/
@[category test, AMS 91]
theorem me_is_we_upside_down (α me we : ℝ) :
    wePayoff2 α me we = wePayoff2 (1 - α) we me := by
  unfold wePayoff2; ring

/-- The only WE weight that is its own mirror image is the balance point `α = 1/2`. -/
@[category test, AMS 91]
theorem balance_point_unique (α : ℝ) :
    (∀ me we : ℝ, wePayoff2 α me we = wePayoff2 α we me) ↔ α = 1 / 2 := by
  constructor
  · intro h
    have h10 := h 1 0
    simp only [wePayoff2, mul_one, mul_zero, add_zero, zero_add] at h10
    linarith
  · rintro rfl me we
    simp only [wePayoff2]
    ring

/-! ## Theorem 1: WE > ME™ makes cooperation stable (Prisoner's Dilemma)

Payoffs `T > R > P > S`. Against a cooperator, cooperating gives WE payoff `R`;
betraying gives `(1 - α) T + α S`. -/

/-- Mutual cooperation is a WE equilibrium exactly when `α ≥ (T - R) / (T - S)`. -/
@[category test, AMS 91]
theorem pd_cooperation_stable_iff (T R S α : ℝ) (hTS : S < T) :
    (1 - α) * T + α * S ≤ R ↔ (T - R) / (T - S) ≤ α := by
  rw [div_le_iff₀ (sub_pos.mpr hTS),
    show (1 - α) * T + α * S = T - α * (T - S) by ring]
  constructor <;> intro h <;> linarith

/-- With the usual condition `2R ≥ T + S`, any WE weight `α ≥ 1/2` keeps cooperation stable. -/
@[category test, AMS 91]
theorem pd_cooperation_stable_of_half (T R S α : ℝ) (hTS : S < T)
    (h2R : T + S ≤ 2 * R) (hα : 1 / 2 ≤ α) :
    (1 - α) * T + α * S ≤ R := by
  have key := mul_le_mul_of_nonneg_right hα (sub_nonneg.mpr hTS.le)
  rw [show (1 - α) * T + α * S = T - α * (T - S) by ring]
  linarith

/-! ## Theorem 2: equal standing makes the group's best outcome stable -/

/-- With `α = (n - 1)/n`, every person's WE payoff is the group total divided by `n`. -/
@[category test, AMS 91]
theorem equal_standing_is_average {n : ℕ} (hn : 2 ≤ n) (u : Fin n → ℝ) (i : Fin n) :
    wePayoff (((n : ℝ) - 1) / n) u i = (∑ j, u j) / n := by
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (n : ℝ) ≠ 0 := (by linarith : (0 : ℝ) < n).ne'
  have hn1 : (n : ℝ) - 1 ≠ 0 := by
    intro h; linarith
  rw [wePayoff, ← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
  field_simp
  ring

/-- If an outcome maximises the group total, nobody can raise the group total by
changing only their own action. -/
@[category test, AMS 91]
theorem welfare_max_is_stable {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : ι → Type*} (u : ((i : ι) → A i) → ι → ℝ) (a : (i : ι) → A i)
    (hmax : ∀ b, ∑ j, u b j ≤ ∑ j, u a j) :
    ∀ i (x : A i), ∑ j, u (Function.update a i x) j ≤ ∑ j, u a j :=
  fun _ _ => hmax _

/-! ## Shared-pot (public goods) game

Each of `n` people has 1 unit. Contributions are multiplied by `r` and shared
equally. If everyone contributes, everyone gets `r`. If one person keeps their
unit, they get `1 + r(n-1)/n` and each other person gets `r(n-1)/n`. -/

/-- Everyone contributing is stable exactly when `α ≥ 1 - r/n`. -/
@[category test, AMS 91]
theorem shared_pot_threshold (n r α : ℝ) (hn : 0 < n) :
    (1 - α) * (1 + r * (n - 1) / n) + α * (r * (n - 1) / n) ≤ r ↔ 1 - r / n ≤ α := by
  have h : r * (n - 1) / n = r - r / n := by
    field_simp
  rw [h, show (1 - α) * (1 + (r - r / n)) + α * (r - r / n) = 1 + r - r / n - α by ring]
  constructor <;> intro hh <;> linarith

/-! ## Theorem 3: Offer before Ask

B's WE weight responds to what B receives: `α_B = α₀ + β · b`. B says yes when
`α_B` reaches the request's threshold `αStar`. -/

@[category test, AMS 91]
theorem offer_before_ask (α₀ β αStar b : ℝ) (hβ : 0 < β) :
    αStar ≤ α₀ + β * b ↔ (αStar - α₀) / β ≤ b := by
  rw [div_le_iff₀ hβ, mul_comm b β]
  constructor <;> intro h <;> linarith

/-! ## Theorem 4: When you achieve WE, the ME converts

Each round WE is reached, `α` moves toward 1 by a fraction `γ` of the distance left.
Starting at or above a threshold `θ`, nobody ever drops back below it, `α` never
passes 1, and `α` rises every round. -/

@[category test, AMS 91]
theorem one_way_door (α : ℕ → ℝ) (γ θ : ℝ) (hγ : 0 ≤ γ) (hγ1 : γ ≤ 1)
    (hstep : ∀ t, α (t + 1) = α t + γ * (1 - α t))
    (h0 : θ ≤ α 0) (h1 : α 0 ≤ 1) :
    ∀ t, θ ≤ α t ∧ α t ≤ 1 ∧ α t ≤ α (t + 1) := by
  have bound : ∀ t, α t ≤ 1 := by
    intro t
    induction t with
    | zero => exact h1
    | succ k ih =>
      rw [hstep k]
      nlinarith [mul_nonneg (sub_nonneg.mpr hγ1) (sub_nonneg.mpr ih)]
  have mono : ∀ t, α t ≤ α (t + 1) := by
    intro t
    rw [hstep t]
    nlinarith [mul_nonneg hγ (sub_nonneg.mpr (bound t))]
  have above : ∀ t, θ ≤ α t := by
    intro t
    induction t with
    | zero => exact h0
    | succ k ih => exact le_trans ih (mono k)
  exact fun t => ⟨above t, bound t, mono t⟩

/-! ## Theorem 5: The WE Way works even with ME intentions

A purely selfish person (α = 0) in a repeated relationship, valuing the future by a
factor δ each round (0 ≤ δ < 1). Cooperating forever is worth R / (1 - δ). Betraying
once gives T now, then the other person stops cooperating: worth T + δ P / (1 - δ).
Multiplying both by (1 - δ), cooperating wins exactly when R ≥ (1 - δ) T + δ P,
which is the same shape as Theorem 1 with patience δ in the place of the WE weight α. -/

@[category test, AMS 91]
theorem we_way_works_for_me (T R P δ : ℝ) (hPT : P < T) :
    (1 - δ) * T + δ * P ≤ R ↔ (T - R) / (T - P) ≤ δ := by
  rw [div_le_iff₀ (sub_pos.mpr hPT),
    show (1 - δ) * T + δ * P = T - δ * (T - P) by ring]
  constructor <;> intro h <;> linarith

/-! ## Theorem 6: Only the 50/50 split works (Shills)

One person chooses between two options; each option gives a ME payoff and a WE payoff
(to the other person). Only at α = 1/2 is the option that is best for the pair together
ALWAYS the one the person chooses. With more ME (α < 1/2) the person can grab and shrink
the total; with more WE (α > 1/2) the person can over-give and shrink the total. -/

@[category test, AMS 91]
theorem only_fifty_fifty (α : ℝ) :
    (∀ (me we : Fin 2 → ℝ) (o : Fin 2), (∀ o', me o' + we o' ≤ me o + we o) →
      ∀ o', wePayoff2 α (me o') (we o') ≤ wePayoff2 α (me o) (we o)) ↔ α = 1 / 2 := by
  constructor
  · intro h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · -- more ME: grabbing 1/(2(1-α)) for yourself beats giving 1 to the other
      have h1 : 0 < 1 - α := by linarith
      have ht : 1 / (2 * (1 - α)) ≤ 1 := by
        rw [div_le_one (by linarith)]; linarith
      have key := h ![0, 1 / (2 * (1 - α))] ![1, 0] 0 (by
        rw [Fin.forall_fin_two]
        simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
        constructor <;> linarith [ht]) 1
      simp only [wePayoff2, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.head_cons] at key
      have e : (1 - α) * (1 / (2 * (1 - α))) = 1 / 2 := by
        field_simp <;> ring
      linarith
    · -- more WE: giving 1/(2α) away beats keeping 1 for yourself
      have h1 : 0 < α := by linarith
      have ht : 1 / (2 * α) ≤ 1 := by
        rw [div_le_one (by linarith)]; linarith
      have key := h ![1, 0] ![0, 1 / (2 * α)] 0 (by
        rw [Fin.forall_fin_two]
        simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
        constructor <;> linarith [ht]) 1
      simp only [wePayoff2, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.head_cons] at key
      have e : α * (1 / (2 * α)) = 1 / 2 := by
        field_simp <;> ring
      linarith
  · rintro rfl me we o hmax o'
    have := hmax o'
    simp only [wePayoff2]
    linarith

/-! ## Conjecture 1: Expand the Circle in two-person, two-action games

Question: as the WE weight rises from α to α' ≤ 1/2, can the worst stable outcome's
group total go down? A random search (2026-11-29) found that YES, it can, so the
naive "never hurts" statement is false. Counterexample below, with α = 1/10 → 1/4. -/

/-- WE payoff in a 2x2 game; `u i a` is person `i`'s ME payoff at action pair `a`. -/
def W2 (α : ℝ) (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (i : Fin 2) (a : Fin 2 × Fin 2) : ℝ :=
  (1 - α) * u i a + α * u (if i = 0 then 1 else 0) a

/-- `a` is a WE equilibrium: neither person can raise their own WE payoff alone. -/
def IsWENash (α : ℝ) (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (a : Fin 2 × Fin 2) : Prop :=
  (∀ x : Fin 2, W2 α u 0 (x, a.2) ≤ W2 α u 0 a) ∧
  (∀ y : Fin 2, W2 α u 1 (a.1, y) ≤ W2 α u 1 a)

def welfare (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (a : Fin 2 × Fin 2) : ℝ := u 0 a + u 1 a

/-- The counterexample game. Person 0: 8, 8, 9, 9; person 1: 5, 7, 9, 0
at action pairs (0,0), (0,1), (1,0), (1,1). -/
def cexU (i : Fin 2) (a : Fin 2 × Fin 2) : ℝ :=
  if i = 0 then (if a = (0, 0) then 8 else if a = (0, 1) then 8 else 9)
  else (if a = (0, 0) then 5 else if a = (0, 1) then 7 else if a = (1, 0) then 9 else 0)

/-- Naive Expand the Circle is false: at α = 1/10 the only stable outcome has total 18,
but at α = 1/4 a stable outcome with total 15 appears. -/
@[category research solved, AMS 91]
theorem expand_circle_naive_false :
    ¬ (∀ (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (α α' : ℝ), 0 ≤ α → α ≤ α' → α' ≤ 1 / 2 →
      ∀ b, IsWENash α' u b → ∃ a, IsWENash α u a ∧ welfare u a ≤ welfare u b) := by
  intro h
  have hb : IsWENash (1 / 4) cexU (0, 1) := by
    constructor
    · intro x; fin_cases x <;> norm_num [W2, cexU]
    · intro y; fin_cases y <;> norm_num [W2, cexU]
  obtain ⟨⟨a1, a2⟩, ha, hw⟩ :=
    h cexU (1 / 10) (1 / 4) (by norm_num) (by norm_num) (by norm_num) (0, 1) hb
  fin_cases a1 <;> fin_cases a2 <;> revert ha hw <;>
    norm_num [IsWENash, W2, welfare, cexU, Fin.forall_fin_two]

/-- A symmetric counterexample game. Person 0 gets 4, 1, 5, 8 at action pairs
(0,0), (0,1), (1,0), (1,1); person 1 gets the mirror image. Group totals: 8, 6, 6, 16. -/
def symCexU (i : Fin 2) (a : Fin 2 × Fin 2) : ℝ :=
  let b : Fin 2 × Fin 2 := if i = 0 then a else (a.2, a.1)
  if b = (0, 0) then 4 else if b = (0, 1) then 1 else if b = (1, 0) then 5 else 8

/-- The answer to `expand_circle_symmetric` is NO, even for symmetric games: at α = 0 the
only stable outcome is (1,1) with total 16, but at α = 1/4 the outcome (0,0) with total 8
is also stable. -/
@[category research solved, AMS 91]
theorem expand_circle_symmetric_false :
    ¬ (∀ (u : Fin 2 → Fin 2 × Fin 2 → ℝ),
      (∀ x y, u 1 (x, y) = u 0 (y, x)) →
      ∀ (α α' : ℝ), 0 ≤ α → α ≤ α' → α' ≤ 1 / 2 →
      ∀ b, IsWENash α' u b → ∃ a, IsWENash α u a ∧ welfare u a ≤ welfare u b) := by
  intro h
  have hsym : ∀ x y, symCexU 1 (x, y) = symCexU 0 (y, x) := by
    intro x y; fin_cases x <;> fin_cases y <;> simp [symCexU]
  have hb : IsWENash (1 / 4) symCexU (0, 0) := by
    constructor
    · intro x; fin_cases x <;> norm_num [W2, symCexU]
    · intro y; fin_cases y <;> norm_num [W2, symCexU]
  obtain ⟨⟨a1, a2⟩, ha, hw⟩ :=
    h symCexU hsym 0 (1 / 4) (by norm_num) (by norm_num) (by norm_num) (0, 0) hb
  fin_cases a1 <;> fin_cases a2 <;> revert ha hw <;>
    norm_num [IsWENash, W2, welfare, symCexU, Fin.forall_fin_two]

/-- The question: characterise the 2x2 games for which raising α (up to 1/2) never lowers
the worst stable group total. Is it true for all symmetric 2x2 games
(u 1 (x, y) = u 0 (y, x))? Answered NO (2026-11-29), so following the repository's
convention for a yes-or-no question the statement is now negated with `¬`; the original
question is the statement inside the `¬`. -/
@[category research solved, question, AMS 91]
theorem expand_circle_symmetric :
    ¬ (∀ (u : Fin 2 → Fin 2 × Fin 2 → ℝ),
      (∀ x y, u 1 (x, y) = u 0 (y, x)) →
      ∀ (α α' : ℝ), 0 ≤ α → α ≤ α' → α' ≤ 1 / 2 →
      ∀ b, IsWENash α' u b → ∃ a, IsWENash α u a ∧ welfare u a ≤ welfare u b) :=
  expand_circle_symmetric_false

/-! ## Conjecture 2: Energy Always Finds Its People™ on a grid

People on an n × n grid. A person turns WE once at least 2 of their (up to 4)
neighbours have. The smallest starting group that turns the whole grid WE has
exactly n people. (Known as 2-neighbour bootstrap percolation; believed not yet
in Mathlib.) -/

def gridNbrs (n : ℕ) (v : Fin n × Fin n) : Finset (Fin n × Fin n) :=
  univ.filter fun w =>
    (v.1 = w.1 ∧ (v.2.val + 1 = w.2.val ∨ w.2.val + 1 = v.2.val)) ∨
    (v.2 = w.2 ∧ (v.1.val + 1 = w.1.val ∨ w.1.val + 1 = v.1.val))

def spreadStep (n : ℕ) (S : Finset (Fin n × Fin n)) : Finset (Fin n × Fin n) :=
  S ∪ univ.filter fun v => 2 ≤ (gridNbrs n v ∩ S).card

def Percolates (n : ℕ) (S : Finset (Fin n × Fin n)) : Prop :=
  (spreadStep n)^[n * n] S = univ

/-- On an `n × n` grid with the 2-neighbour rule, the smallest starting group that
turns the whole grid WE has exactly `n` people. -/
@[category research solved, AMS 5 60]
theorem energy_finds_its_people_grid (n : ℕ) (hn : 1 ≤ n) :
    (∃ S, S.card = n ∧ Percolates n S) ∧ ∀ S, Percolates n S → n ≤ S.card :=
  -- proved step by step in WEWayGrid.lean; the definitions there are identical
  WEWay.Grid.energy_finds_its_people_grid n hn

end WEWay
