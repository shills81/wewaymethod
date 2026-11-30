/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
WE > ME™ and The WE Way™ are trademarks; used here exactly as listed.

Open question 1: which games does Expand the Circle always help? Answered here for every
SYMMETRIC two-person, two-action game (both people face the same payoffs).

Model. Each person picks action 0 or 1. My ME payoff is `a` if we both play 0, `b` if I play
0 and you play 1, `c` if I play 1 and you play 0, `d` if we both play 1; you get the mirror
image. Each person scores outcomes by their WE payoff with weight α. "Expand the Circle
always helps" means: as α rises anywhere within [0, 1/2], the worst stable outcome's group
total never goes down.

Answer (`expand_circle_symmetric_iff`). It fails in exactly two families of games, which
are the same family with the two actions renamed:

  (I)  c > a, b + c ≤ 2a, b < d and a < d,
  (II) b > d, b + c ≤ 2d, c < a and d < a.

In every other symmetric game, Expand the Circle always helps. In words, for (I): both
playing 1 is the best outcome and the only stable one at α = 0, while both playing 0 is
worse; as WE grows, both playing 0 also becomes stable (by the time α reaches 1/2), and
the worst stable total drops from 2d to 2a. The earlier counterexample
(a, b, c, d) = (4, 1, 5, 8) is in family (I).

Key fact used: in a symmetric game the stability of each outcome is governed by two lines
in α, p(α) and q(α), with opposite slopes: (0,0) is stable iff p ≤ 0, (1,1) iff q ≤ 0,
and the mixed outcomes iff p ≥ 0 and q ≥ 0. So a stable outcome always exists.

Status: verified 2026-11-30. Compiles in Lean 4.33.1 with Mathlib (formal-conjectures, full
header); every theorem depends only on the standard axioms (propext, Classical.choice,
Quot.sound); no sorry. The two-family formula was first found by hand and checked by
computer on all 4,096 games with payoffs from -3 to 4; the proof below covers all real
payoffs.
-/
module

public import FormalConjecturesUtil

@[expose] public section

namespace WEWay.Circle

/-- WE payoff in a 2x2 game; `u i x` is person `i`'s ME payoff at action pair `x`. -/
def W2 (α : ℝ) (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (i : Fin 2) (x : Fin 2 × Fin 2) : ℝ :=
  (1 - α) * u i x + α * u (if i = 0 then 1 else 0) x

/-- `x` is a WE equilibrium: neither person can raise their own WE payoff alone. -/
def IsWENash (α : ℝ) (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (x : Fin 2 × Fin 2) : Prop :=
  (∀ x1 : Fin 2, W2 α u 0 (x1, x.2) ≤ W2 α u 0 x) ∧
  (∀ x2 : Fin 2, W2 α u 1 (x.1, x2) ≤ W2 α u 1 x)

def welfare (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (x : Fin 2 × Fin 2) : ℝ := u 0 x + u 1 x

/-- My ME payoff when I play `x.1` and you play `x.2`. -/
def f (a b c d : ℝ) (x : Fin 2 × Fin 2) : ℝ :=
  if x.1 = 0 then (if x.2 = 0 then a else b) else (if x.2 = 0 then c else d)

/-- The symmetric game: person 0 gets `f x`, person 1 gets the mirror image. -/
def symGame (a b c d : ℝ) (i : Fin 2) (x : Fin 2 × Fin 2) : ℝ :=
  if i = 0 then f a b c d x else f a b c d (x.2, x.1)

/-- "Expand the Circle always helps" for the game `u`. -/
def ExpandHelps (u : Fin 2 → Fin 2 × Fin 2 → ℝ) : Prop :=
  ∀ α α' : ℝ, 0 ≤ α → α ≤ α' → α' ≤ 1 / 2 →
    ∀ x, IsWENash α' u x → ∃ y, IsWENash α u y ∧ welfare u y ≤ welfare u x

/-- The first failing family. -/
def BadI (a b c d : ℝ) : Prop := a < c ∧ b + c ≤ 2 * a ∧ b < d ∧ a < d

/-- The second failing family: the first with the actions renamed. -/
def BadII (a b c d : ℝ) : Prop := d < b ∧ b + c ≤ 2 * d ∧ c < a ∧ d < a

/-- The line for (0,0): positive when leaving (0,0) pays. -/
def p (a b c α : ℝ) : ℝ := (1 - α) * (c - a) + α * (b - a)

/-- The line for (1,1): positive when leaving (1,1) pays. -/
def q (b c d α : ℝ) : ℝ := (1 - α) * (b - d) + α * (c - d)

lemma cases4 (y : Fin 2 × Fin 2) : y = (0, 0) ∨ y = (0, 1) ∨ y = (1, 0) ∨ y = (1, 1) := by
  revert y; decide

section
variable (a b c d α : ℝ)

lemma nash00 : IsWENash α (symGame a b c d) (0, 0) ↔ p a b c α ≤ 0 := by
  simp only [IsWENash, Fin.forall_fin_two, W2, symGame, f, p]
  norm_num
  constructor
  · intro h; linarith
  · intro h; linarith

lemma nash11 : IsWENash α (symGame a b c d) (1, 1) ↔ q b c d α ≤ 0 := by
  simp only [IsWENash, Fin.forall_fin_two, W2, symGame, f, q]
  norm_num
  constructor
  · intro h; linarith
  · intro h; linarith

lemma nash01 : IsWENash α (symGame a b c d) (0, 1) ↔ 0 ≤ p a b c α ∧ 0 ≤ q b c d α := by
  simp only [IsWENash, Fin.forall_fin_two, W2, symGame, f, p, q]
  norm_num
  constructor
  · intro h; exact ⟨by linarith [h.1, h.2], by linarith [h.1, h.2]⟩
  · intro h; exact ⟨by linarith, by linarith⟩

lemma nash10 : IsWENash α (symGame a b c d) (1, 0) ↔ 0 ≤ p a b c α ∧ 0 ≤ q b c d α := by
  simp only [IsWENash, Fin.forall_fin_two, W2, symGame, f, p, q]
  norm_num
  constructor
  · intro h; exact ⟨by linarith [h.1, h.2], by linarith [h.1, h.2]⟩
  · intro h; exact ⟨by linarith, by linarith⟩

lemma w00 : welfare (symGame a b c d) (0, 0) = 2 * a := by
  simp [welfare, symGame, f]; ring
lemma w11 : welfare (symGame a b c d) (1, 1) = 2 * d := by
  simp [welfare, symGame, f]; ring
lemma w01 : welfare (symGame a b c d) (0, 1) = b + c := by
  simp [welfare, symGame, f]
lemma w10 : welfare (symGame a b c d) (1, 0) = b + c := by
  simp [welfare, symGame, f]; ring

end

/-- Some outcome is always stable in a symmetric 2x2 game. -/
@[category research solved, AMS 91]
theorem symmetric_has_stable (a b c d α : ℝ) : ∃ x, IsWENash α (symGame a b c d) x := by
  by_cases hp : p a b c α ≤ 0
  · exact ⟨(0, 0), (nash00 a b c d α).2 hp⟩
  by_cases hq : q b c d α ≤ 0
  · exact ⟨(1, 1), (nash11 a b c d α).2 hq⟩
  push Not at hp hq
  exact ⟨(0, 1), (nash01 a b c d α).2 ⟨hp.le, hq.le⟩⟩

/-- **Expand the Circle in symmetric games: the exact answer.** Raising the WE weight within
[0, 1/2] never lowers the worst stable group total, except in the two families (I) and (II)
(which are one family with the actions renamed). -/
@[category research solved, AMS 91]
theorem expand_circle_symmetric_iff (a b c d : ℝ) :
    ExpandHelps (symGame a b c d) ↔ ¬ (BadI a b c d ∨ BadII a b c d) := by
  constructor
  · -- in a failing family, a worse outcome becomes stable as α rises
    intro h hbad
    rcases hbad with ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩
    · -- (I): at α' = (c - a)/(c - b), (0,0) is stable; at α = 0 only (1,1) is
      have hcb : 0 < c - b := by linarith
      set α' := (c - a) / (c - b) with hα'
      have hα'0 : 0 ≤ α' := div_nonneg (by linarith) hcb.le
      have hα'h : α' ≤ 1 / 2 := by
        rw [div_le_iff₀ hcb]; linarith
      have hp0 : p a b c α' ≤ 0 := by
        have : p a b c α' = (c - a) - α' * (c - b) := by unfold p; ring
        rw [this, hα', div_mul_cancel₀ _ hcb.ne']; simp
      obtain ⟨y, hy, hw⟩ := h 0 α' le_rfl hα'0 hα'h (0, 0) ((nash00 a b c d α').2 hp0)
      rw [w00] at hw
      rcases cases4 y with rfl | rfl | rfl | rfl
      · rw [nash00] at hy; simp [p] at hy; linarith
      · rw [nash01] at hy; simp [q] at hy; linarith [hy.2]
      · rw [nash10] at hy; simp [q] at hy; linarith [hy.2]
      · rw [w11] at hw; linarith
    · -- (II): the same with the actions renamed
      have hbc : 0 < b - c := by linarith
      set α' := (b - d) / (b - c) with hα'
      have hα'0 : 0 ≤ α' := div_nonneg (by linarith) hbc.le
      have hα'h : α' ≤ 1 / 2 := by
        rw [div_le_iff₀ hbc]; linarith
      have hq0 : q b c d α' ≤ 0 := by
        have : q b c d α' = (b - d) - α' * (b - c) := by unfold q; ring
        rw [this, hα', div_mul_cancel₀ _ hbc.ne']; simp
      obtain ⟨y, hy, hw⟩ := h 0 α' le_rfl hα'0 hα'h (1, 1) ((nash11 a b c d α').2 hq0)
      rw [w11] at hw
      rcases cases4 y with rfl | rfl | rfl | rfl
      · rw [w00] at hw; linarith
      · rw [nash01] at hy; simp [p] at hy; linarith [hy.1]
      · rw [nash10] at hy; simp [p] at hy; linarith [hy.1]
      · rw [nash11] at hy; simp [q] at hy; linarith
  · -- outside the failing families, it always helps
    intro hgood α α' h0 hαα' hα' x hx
    have hnI : ¬ BadI a b c d := fun h => hgood (Or.inl h)
    have hnII : ¬ BadII a b c d := fun h => hgood (Or.inr h)
    unfold BadI at hnI
    unfold BadII at hnII
    -- how the two lines move between α and α', and out to 0 and 1/2
    have hpd : p a b c α' - p a b c α = (α' - α) * (b - c) := by unfold p; ring
    have hqd : q b c d α' - q b c d α = (α' - α) * (c - b) := by unfold q; ring
    have hp0 : p a b c α - p a b c 0 = α * (b - c) := by unfold p; ring
    have hq0 : q b c d α - q b c d 0 = α * (c - b) := by unfold q; ring
    have hph : p a b c (1 / 2) - p a b c α' = (1 / 2 - α') * (b - c) := by unfold p; ring
    have hqh : q b c d (1 / 2) - q b c d α' = (1 / 2 - α') * (c - b) := by unfold q; ring
    have hp00 : p a b c 0 = c - a := by unfold p; ring
    have hq00 : q b c d 0 = b - d := by unfold q; ring
    have hp12 : p a b c (1 / 2) = (b + c) / 2 - a := by unfold p; ring
    have hq12 : q b c d (1 / 2) = (b + c) / 2 - d := by unfold q; ring
    have hd : 0 ≤ α' - α := by linarith
    have hh : 0 ≤ 1 / 2 - α' := by linarith
    -- the cases
    have key : ∀ x, IsWENash α' (symGame a b c d) x →
        ∃ y, IsWENash α (symGame a b c d) y ∧
          welfare (symGame a b c d) y ≤ welfare (symGame a b c d) x := by
      intro x hx
      rcases cases4 x with rfl | rfl | rfl | rfl
      · -- x = (0,0)
        rw [nash00] at hx
        simp only [w00]
        by_cases hpa : p a b c α ≤ 0
        · exact ⟨(0, 0), (nash00 a b c d α).2 hpa, by rw [w00]⟩
        push Not at hpa
        -- p fell from positive to ≤ 0, so b < c
        have hbc : b < c := by
          by_contra hcon; push Not at hcon
          linarith [mul_nonneg hd (sub_nonneg.mpr hcon)]
        have hsum : b + c ≤ 2 * a := by
          linarith [mul_nonneg hh (sub_nonneg.mpr hbc.le)]
        by_cases hqa : 0 ≤ q b c d α
        · exact ⟨(0, 1), (nash01 a b c d α).2 ⟨hpa.le, hqa⟩, by rw [w01]; linarith⟩
        push Not at hqa
        refine ⟨(1, 1), (nash11 a b c d α).2 hqa.le, ?_⟩
        rw [w11]
        have hca : a < c := by linarith [mul_nonneg h0 (sub_nonneg.mpr hbc.le)]
        have hbd : b < d := by linarith [mul_nonneg h0 (sub_nonneg.mpr hbc.le)]
        by_contra hcon; push Not at hcon
        exact hnI ⟨hca, hsum, hbd, by linarith⟩
      · -- x = (0,1)
        rw [nash01] at hx
        simp only [w01]
        by_cases hpa : 0 ≤ p a b c α
        · by_cases hqa : 0 ≤ q b c d α
          · exact ⟨(0, 1), (nash01 a b c d α).2 ⟨hpa, hqa⟩, by rw [w01]⟩
          push Not at hqa
          -- q rose from negative to ≥ 0, so c > b
          have hbc : b < c := by
            by_contra hcon; push Not at hcon
            linarith [mul_nonneg hd (sub_nonneg.mpr hcon)]
          refine ⟨(1, 1), (nash11 a b c d α).2 hqa.le, ?_⟩
          rw [w11]
          linarith [mul_nonneg hh (sub_nonneg.mpr hbc.le)]
        push Not at hpa
        have hcb : c < b := by
          by_contra hcon; push Not at hcon
          linarith [mul_nonneg hd (sub_nonneg.mpr hcon)]
        refine ⟨(0, 0), (nash00 a b c d α).2 hpa.le, ?_⟩
        rw [w00]
        linarith [mul_nonneg hh (sub_nonneg.mpr hcb.le)]
      · -- x = (1,0)
        rw [nash10] at hx
        simp only [w10]
        by_cases hpa : 0 ≤ p a b c α
        · by_cases hqa : 0 ≤ q b c d α
          · exact ⟨(0, 1), (nash01 a b c d α).2 ⟨hpa, hqa⟩, by rw [w01]⟩
          push Not at hqa
          have hbc : b < c := by
            by_contra hcon; push Not at hcon
            linarith [mul_nonneg hd (sub_nonneg.mpr hcon)]
          refine ⟨(1, 1), (nash11 a b c d α).2 hqa.le, ?_⟩
          rw [w11]
          linarith [mul_nonneg hh (sub_nonneg.mpr hbc.le)]
        push Not at hpa
        have hcb : c < b := by
          by_contra hcon; push Not at hcon
          linarith [mul_nonneg hd (sub_nonneg.mpr hcon)]
        refine ⟨(0, 0), (nash00 a b c d α).2 hpa.le, ?_⟩
        rw [w00]
        linarith [mul_nonneg hh (sub_nonneg.mpr hcb.le)]
      · -- x = (1,1)
        rw [nash11] at hx
        simp only [w11]
        by_cases hqa : q b c d α ≤ 0
        · exact ⟨(1, 1), (nash11 a b c d α).2 hqa, by rw [w11]⟩
        push Not at hqa
        have hcb : c < b := by
          by_contra hcon; push Not at hcon
          linarith [mul_nonneg hd (sub_nonneg.mpr hcon)]
        have hsum : b + c ≤ 2 * d := by
          linarith [mul_nonneg hh (sub_nonneg.mpr hcb.le)]
        by_cases hpa : 0 ≤ p a b c α
        · exact ⟨(0, 1), (nash01 a b c d α).2 ⟨hpa, hqa.le⟩, by rw [w01]; linarith⟩
        push Not at hpa
        refine ⟨(0, 0), (nash00 a b c d α).2 hpa.le, ?_⟩
        rw [w00]
        have hdb : d < b := by linarith [mul_nonneg h0 (sub_nonneg.mpr hcb.le)]
        have hca : c < a := by linarith [mul_nonneg h0 (sub_nonneg.mpr hcb.le)]
        by_contra hcon; push Not at hcon
        exact hnII ⟨hdb, hsum, hca, by linarith⟩
    exact key x hx

/-- The earlier symmetric counterexample (4, 1, 5, 8) is in family (I). -/
@[category test, AMS 91]
theorem old_counterexample_in_family_I : BadI 4 1 5 8 := by
  unfold BadI; norm_num

/-- The cooperate-or-betray game (Prisoner's Dilemma, actions 0 = cooperate, 1 = betray,
`a = R`, `b = S`, `c = T`, `d = P` with `T > R > P > S`) is in neither family, so Expand the
Circle always helps there. -/
@[category research solved, AMS 91]
theorem expand_circle_helps_pd (T R P S : ℝ) (_h1 : R < T) (h2 : P < R) (h3 : S < P) :
    ExpandHelps (symGame R S T P) := by
  rw [expand_circle_symmetric_iff]
  rintro (⟨_, _, _, h⟩ | ⟨h, _, _, _⟩) <;> linarith

end WEWay.Circle
