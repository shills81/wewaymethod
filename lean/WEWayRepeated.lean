/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
WE > ME™ and The WE Way™ are trademarks; used here exactly as listed.

Open question 3: Offer before Ask over many rounds. In the repeated cooperate-or-betray
game, "cooperate first, then do what the other person did last time" is Offer before Ask
played over time. How much patience δ does it take to keep cooperating, as an exact
formula in both δ and the WE weight α?

Model. Payoffs T (betray a cooperator), R (both cooperate), P (both betray), S (cooperate
while betrayed). With WE weight α each round is scored by the WE payoff, so betraying a
cooperator is worth T' = (1 - α) T + α S and being betrayed is worth S' = (1 - α) S + α T.
The partner plays Offer before Ask: cooperate in round 0, then copy my last move. I may
play ANY sequence of moves, and future rounds count δ, δ², δ³, ...

Answer (proved below, `offer_before_ask_repeated`). Cooperating every round is my best
reply, against every possible sequence of moves, exactly when both hold:

  (A) (1 - δ) T' + δ P ≤ R          (betraying forever does not pay)
  (B) T' + δ S' ≤ (1 + δ) R         (taking turns betraying does not pay)

In words: δ ≥ (T' - R) / (T' - P) and δ ≥ (T' - R) / (R - S'). More WE means less
patience is needed (`more_we_less_patience`), and with enough WE (α at least the bar of
Theorem 1, up to 1/2) no patience is needed at all (`enough_we_no_patience_needed`).

Status: verified 2026-11-30. Compiles in Lean 4.33.1 with Mathlib (formal-conjectures, full
header); every theorem depends only on the standard axioms (propext, Classical.choice,
Quot.sound); no sorry.
-/
module

public import FormalConjecturesUtil

@[expose] public section

open Finset BigOperators Filter Topology

namespace WEWay.Repeated

/-- WE payoff of betraying a cooperator. -/
def Tw (α T S : ℝ) : ℝ := (1 - α) * T + α * S

/-- WE payoff of cooperating while betrayed. -/
def Sw (α T S : ℝ) : ℝ := (1 - α) * S + α * T

/-- One round's WE payoff to me, given my move `m` and the partner's move `o`
(`true` = cooperate, `false` = betray). -/
def stage (α T R P S : ℝ) (m o : Bool) : ℝ :=
  match m, o with
  | true, true => R
  | true, false => Sw α T S
  | false, true => Tw α T S
  | false, false => P

/-- Offer before Ask: the partner plays `s` in round 0 (`true` = they open by
cooperating), then copies my previous move. -/
def partner (s : Bool) (x : ℕ → Bool) : ℕ → Bool
  | 0 => s
  | t + 1 => x t

/-- My total (discounted) WE payoff from the sequence of moves `x`, when the partner's
round-0 move is `s`. -/
noncomputable def value (α T R P S δ : ℝ) (s : Bool) (x : ℕ → Bool) : ℝ :=
  ∑' t, δ ^ t * stage α T R P S (x t) (partner s x t)

section
variable (α T R P S δ : ℝ)

/-- A bound on every round's payoff. -/
noncomputable def bnd : ℝ := |R| + |P| + |Tw α T S| + |Sw α T S|

lemma abs_stage_le (m o : Bool) : |stage α T R P S m o| ≤ bnd α T R P S := by
  unfold bnd
  cases m <;> cases o <;> simp only [stage] <;>
    linarith [abs_nonneg R, abs_nonneg P, abs_nonneg (Tw α T S), abs_nonneg (Sw α T S)]

variable {δ}

lemma summable_value (h0 : 0 ≤ δ) (h1 : δ < 1) (s : Bool) (x : ℕ → Bool) :
    Summable fun t => δ ^ t * stage α T R P S (x t) (partner s x t) := by
  refine Summable.of_norm_bounded
    ((summable_geometric_of_lt_one h0 h1).mul_right (bnd α T R P S)) ?_
  intro t
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (pow_nonneg h0 t)]
  exact mul_le_mul_of_nonneg_left (abs_stage_le α T R P S _ _) (pow_nonneg h0 t)

lemma abs_value_le (h0 : 0 ≤ δ) (h1 : δ < 1) (s : Bool) (x : ℕ → Bool) :
    |value α T R P S δ s x| ≤ bnd α T R P S / (1 - δ) := by
  have hg := (hasSum_geometric_of_lt_one h0 h1).mul_right (bnd α T R P S)
  have key := tsum_of_norm_bounded hg (f := fun t => δ ^ t * stage α T R P S (x t) (partner s x t))
    (fun t => by
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (pow_nonneg h0 t)]
      exact mul_le_mul_of_nonneg_left (abs_stage_le α T R P S _ _) (pow_nonneg h0 t))
  rw [Real.norm_eq_abs] at key
  unfold value
  rw [div_eq_mul_inv, mul_comm]
  exact key

/-- One round, then the rest: my value is this round's payoff plus δ times the value of
the remaining rounds, where the partner now opens with my move from this round. -/
lemma value_step (h0 : 0 ≤ δ) (h1 : δ < 1) (s : Bool) (x : ℕ → Bool) :
    value α T R P S δ s x =
      stage α T R P S (x 0) s + δ * value α T R P S δ (x 0) (fun t => x (t + 1)) := by
  have hp : ∀ t, partner s x (t + 1) = partner (x 0) (fun t => x (t + 1)) t := by
    intro t; cases t <;> rfl
  unfold value
  rw [(summable_value α T R P S h0 h1 s x).tsum_eq_zero_add]
  congr 1
  · simp [partner]
  · rw [← tsum_mul_left]
    congr 1
    funext t
    rw [hp t, pow_succ]
    ring

end

/-! ### Three ways to play against Offer before Ask -/

/-- Always cooperate. -/
def allC : ℕ → Bool := fun _ => true

/-- Always betray. -/
def allD : ℕ → Bool := fun _ => false

/-- Take turns: betray in even rounds, cooperate in odd rounds. -/
def alt : ℕ → Bool := fun t => decide (t % 2 = 1)

section
variable {α T R P S δ : ℝ}

lemma value_allC (h0 : 0 ≤ δ) (h1 : δ < 1) :
    value α T R P S δ true allC = R / (1 - δ) := by
  have h : value α T R P S δ true allC = R + δ * value α T R P S δ true allC :=
    value_step α T R P S h0 h1 true allC
  rw [eq_div_iff (by linarith)]
  linarith

lemma value_allD_false (h0 : 0 ≤ δ) (h1 : δ < 1) :
    value α T R P S δ false allD = P / (1 - δ) := by
  have h : value α T R P S δ false allD = P + δ * value α T R P S δ false allD :=
    value_step α T R P S h0 h1 false allD
  rw [eq_div_iff (by linarith)]
  linarith

lemma value_allD (h0 : 0 ≤ δ) (h1 : δ < 1) :
    value α T R P S δ true allD = Tw α T S + δ * P / (1 - δ) := by
  have h : value α T R P S δ true allD = Tw α T S + δ * value α T R P S δ false allD :=
    value_step α T R P S h0 h1 true allD
  rw [h, value_allD_false h0 h1]
  ring

/-- Take turns, starting from the cooperating half: cooperate in even rounds. -/
def alt' : ℕ → Bool := fun t => alt (t + 1)

lemma value_alt (h0 : 0 ≤ δ) (h1 : δ < 1) :
    value α T R P S δ true alt = (Tw α T S + δ * Sw α T S) / (1 - δ ^ 2) := by
  have e3 : (fun t => alt' (t + 1)) = alt := by
    funext t
    show decide ((t + 1 + 1) % 2 = 1) = decide (t % 2 = 1)
    rw [show (t + 1 + 1) % 2 = t % 2 by omega]
  have hA : value α T R P S δ true alt = Tw α T S + δ * value α T R P S δ false alt' :=
    value_step α T R P S h0 h1 true alt
  have hB : value α T R P S δ false alt' =
      Sw α T S + δ * value α T R P S δ true (fun t => alt' (t + 1)) :=
    value_step α T R P S h0 h1 false alt'
  rw [e3] at hB
  have hd : 1 - δ ^ 2 ≠ 0 := by nlinarith
  rw [eq_div_iff hd]
  rw [hB] at hA
  linarith [hA]

end

/-! ### The exact answer -/

section
variable {α T R P S δ : ℝ}

/-- The best I can do from each starting point, when (A) and (B) hold: `R / (1 - δ)` when
the partner opens with cooperation, and when they open with betrayal the better of
"cooperate now, then keep cooperating" and "betray forever". -/
noncomputable def best (α T R P S δ : ℝ) : Bool → ℝ
  | true => R / (1 - δ)
  | false => max (Sw α T S + δ * (R / (1 - δ))) (P / (1 - δ))

/-- Under (A) and (B), no single round can beat `best`: this round's payoff plus δ times
`best` afterwards is never more than `best` now. -/
lemma best_step (h0 : 0 ≤ δ) (h1 : δ < 1)
    (hA : (1 - δ) * Tw α T S + δ * P ≤ R) (hB : Tw α T S + δ * Sw α T S ≤ (1 + δ) * R)
    (s m : Bool) :
    stage α T R P S m s + δ * best α T R P S δ m ≤ best α T R P S δ s := by
  have hd : 0 < 1 - δ := by linarith
  cases s <;> cases m <;> simp only [stage, best]
  · -- partner betrays, I betray
    have : P + δ * (P / (1 - δ)) = P / (1 - δ) := by field_simp; ring
    have hmax := le_max_right (Sw α T S + δ * (R / (1 - δ))) (P / (1 - δ))
    rcases le_total (Sw α T S + δ * (R / (1 - δ))) (P / (1 - δ)) with hle | hle
    · rw [max_eq_right hle]; linarith
    · rw [max_eq_left hle]
      have := mul_le_mul_of_nonneg_left hle h0
      nlinarith
  · -- partner betrays, I cooperate
    exact le_max_left _ _
  · -- partner cooperates, I betray
    rcases le_total (Sw α T S + δ * (R / (1 - δ))) (P / (1 - δ)) with hle | hle
    · rw [max_eq_right hle]
      rw [← sub_nonneg]
      have : R / (1 - δ) - (Tw α T S + δ * (P / (1 - δ))) =
          (R - ((1 - δ) * Tw α T S + δ * P)) / (1 - δ) := by
        field_simp
        try ring
      rw [this]; exact div_nonneg (by linarith) hd.le
    · rw [max_eq_left hle]
      rw [← sub_nonneg]
      have : R / (1 - δ) - (Tw α T S + δ * (Sw α T S + δ * (R / (1 - δ)))) =
          ((1 + δ) * R - (Tw α T S + δ * Sw α T S)) := by
        field_simp; ring
      rw [this]; linarith
  · -- partner cooperates, I cooperate
    have : R + δ * (R / (1 - δ)) = R / (1 - δ) := by field_simp; ring
    linarith

/-- Under (A) and (B), no sequence of moves beats `best`. -/
lemma value_le_best (h0 : 0 ≤ δ) (h1 : δ < 1)
    (hA : (1 - δ) * Tw α T S + δ * P ≤ R) (hB : Tw α T S + δ * Sw α T S ≤ (1 + δ) * R)
    (s : Bool) (x : ℕ → Bool) :
    value α T R P S δ s x ≤ best α T R P S δ s := by
  -- K bounds every gap `value - best`
  set K := bnd α T R P S / (1 - δ) + |best α T R P S δ true| + |best α T R P S δ false|
  have hgap : ∀ s x, value α T R P S δ s x - best α T R P S δ s ≤ K := by
    intro s x
    have := abs_value_le α T R P S h0 h1 s x
    rw [abs_le] at this
    cases s
    · linarith [neg_abs_le (best α T R P S δ false), abs_nonneg (best α T R P S δ true)]
    · linarith [neg_abs_le (best α T R P S δ true), abs_nonneg (best α T R P S δ false)]
  -- each round shrinks the bound by a factor δ
  have shrink : ∀ N : ℕ, ∀ s x,
      value α T R P S δ s x - best α T R P S δ s ≤ δ ^ N * K := by
    intro N
    induction N with
    | zero => intro s x; simpa using hgap s x
    | succ N ih =>
      intro s x
      have hstep := value_step α T R P S h0 h1 s x
      have hb := best_step h0 h1 hA hB s (x 0)
      have hi := ih (x 0) (fun t => x (t + 1))
      have := mul_le_mul_of_nonneg_left hi h0
      rw [pow_succ]
      nlinarith
  by_contra hcon
  push Not at hcon
  have hpos : 0 < value α T R P S δ s x - best α T R P S δ s := by linarith
  have hK : 0 ≤ K := le_trans hpos.le (hgap s x)
  -- δ^N · K eventually drops below the gap
  have ht : Tendsto (fun N : ℕ => δ ^ N * K) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one h0 h1).mul_const K
  obtain ⟨N, hN⟩ := (ht.eventually (gt_mem_nhds hpos)).exists
  linarith [shrink N s x]

/-- **Offer before Ask over many rounds: the exact answer.** Against a partner who
cooperates first and then copies my last move, cooperating every round is my best reply
(no sequence of moves at all does better) exactly when (A) and (B) hold. -/
@[category research solved, AMS 91]
theorem offer_before_ask_repeated (h0 : 0 ≤ δ) (h1 : δ < 1) :
    (∀ x : ℕ → Bool, value α T R P S δ true x ≤ value α T R P S δ true allC) ↔
      ((1 - δ) * Tw α T S + δ * P ≤ R ∧ Tw α T S + δ * Sw α T S ≤ (1 + δ) * R) := by
  have hd : 0 < 1 - δ := by linarith
  constructor
  · intro h
    constructor
    · have := h allD
      rw [value_allD h0 h1, value_allC h0 h1] at this
      have e : Tw α T S + δ * P / (1 - δ) = ((1 - δ) * Tw α T S + δ * P) / (1 - δ) := by
        field_simp
      rw [e, div_le_div_iff_of_pos_right hd] at this
      exact this
    · have := h alt
      rw [value_alt h0 h1, value_allC h0 h1] at this
      have hd2 : 0 < 1 - δ ^ 2 := by nlinarith
      have e : R / (1 - δ) = ((1 + δ) * R) / (1 - δ ^ 2) := by
        field_simp; ring
      rw [e, div_le_div_iff_of_pos_right hd2] at this
      exact this
  · rintro ⟨hA, hB⟩ x
    rw [value_allC h0 h1]
    exact value_le_best h0 h1 hA hB true x

/-- The same answer as patience thresholds: when `T' > P` and `R > S'`, cooperating is best
exactly when `δ ≥ (T' - R)/(T' - P)` and `δ ≥ (T' - R)/(R - S')`. -/
@[category research solved, AMS 91]
theorem offer_before_ask_repeated_thresholds (h0 : 0 ≤ δ) (h1 : δ < 1)
    (hTP : P < Tw α T S) (hRS : Sw α T S < R) :
    (∀ x : ℕ → Bool, value α T R P S δ true x ≤ value α T R P S δ true allC) ↔
      ((Tw α T S - R) / (Tw α T S - P) ≤ δ ∧ (Tw α T S - R) / (R - Sw α T S) ≤ δ) := by
  rw [offer_before_ask_repeated h0 h1, div_le_iff₀ (sub_pos.mpr hTP),
    div_le_iff₀ (sub_pos.mpr hRS)]
  constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith

/-- More WE means less patience is needed: if cooperating is best at WE weight `α`, it is
still best at any higher weight `α' ≥ α` (for `T ≥ S`). -/
@[category research solved, AMS 91]
theorem more_we_less_patience {α' : ℝ} (h0 : 0 ≤ δ) (h1 : δ < 1) (hST : S ≤ T)
    (hα : α ≤ α')
    (h : ∀ x : ℕ → Bool, value α T R P S δ true x ≤ value α T R P S δ true allC) :
    ∀ x : ℕ → Bool, value α' T R P S δ true x ≤ value α' T R P S δ true allC := by
  rw [offer_before_ask_repeated h0 h1] at h ⊢
  obtain ⟨hA, hB⟩ := h
  have hd : 0 ≤ 1 - δ := by linarith
  have k1 := mul_le_mul_of_nonneg_right hα (sub_nonneg.mpr hST)
  have k2 := mul_le_mul_of_nonneg_left k1 hd
  simp only [Tw, Sw] at hA hB ⊢
  constructor <;> nlinarith

/-- With enough WE, no patience is needed: if `α` clears the bar of Theorem 1
(`(1 - α) T + α S ≤ R`), `α ≤ 1/2`, `P ≤ R` and `T + S ≤ 2R`, then cooperating is best for
every patience `δ`, even `δ = 0`. -/
@[category research solved, AMS 91]
theorem enough_we_no_patience_needed (h0 : 0 ≤ δ) (h1 : δ < 1) (hST : S ≤ T)
    (hbar : Tw α T S ≤ R) (hα : α ≤ 1 / 2) (hPR : P ≤ R) (h2R : T + S ≤ 2 * R) :
    ∀ x : ℕ → Bool, value α T R P S δ true x ≤ value α T R P S δ true allC := by
  rw [offer_before_ask_repeated h0 h1]
  have hS : Sw α T S ≤ R := by
    have := mul_le_mul_of_nonneg_right hα (sub_nonneg.mpr hST)
    simp only [Sw]; nlinarith
  constructor
  · nlinarith
  · nlinarith

end

end WEWay.Repeated
