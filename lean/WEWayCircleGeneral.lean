/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
WE > ME™, The WE Way™ and Turn ME into WE™ are trademarks; used here exactly as listed.

Expand the Circle in ALL two-person games (the two people may have different payoffs):
structure results. The full list of games where Expand the Circle always helps is still
open when the payoffs differ; a computer search on 20,000 random 2x2 games with payoffs
from -4 to 4 found it fails in about 1 in 4, and no short rule like the symmetric one
(WEWayCircle.lean) fits them all. What does hold in every game:

  * Turn ME into WE™, one way only (`we_choice_sticks`). Compare two outcomes that one
    person can switch between on their own. If at some WE weight α ≤ 1/2 that person
    already prefers the one that is better for the group, they still prefer it at every
    higher weight up to 1/2. As WE grows, each choice converts at most once, from the ME
    choice to the WE choice, and never back.
  * One unbroken stretch (`stable_on_interval`). Each outcome is stable on one unbroken
    stretch of weights: if it is stable at α₁ and at α₃, it is stable at every α₂ between.
  * At 50/50, every person scores outcomes by the group total (`fifty_fifty_is_welfare`).

The actions can be any sets, not only two choices each.

Status: verified 2026-11-30. Compiles in Lean 4.33.1 with Mathlib (formal-conjectures, full
header); every theorem depends only on the standard axioms (propext, Classical.choice,
Quot.sound); no sorry.
-/
module

public import FormalConjecturesUtil

@[expose] public section

namespace WEWay.CircleGeneral

variable {A B : Type*}

/-- WE payoff in a two-person game with action sets `A` and `B`; `u i x` is person `i`'s
ME payoff at the action pair `x`. -/
def W2 (α : ℝ) (u : Fin 2 → A × B → ℝ) (i : Fin 2) (x : A × B) : ℝ :=
  (1 - α) * u i x + α * u (if i = 0 then 1 else 0) x

def welfare (u : Fin 2 → A × B → ℝ) (x : A × B) : ℝ := u 0 x + u 1 x

/-- `x` is stable: neither person can raise their own WE payoff by changing only their own
action. -/
def IsWENash (α : ℝ) (u : Fin 2 → A × B → ℝ) (x : A × B) : Prop :=
  (∀ a : A, W2 α u 0 (a, x.2) ≤ W2 α u 0 x) ∧
  (∀ b : B, W2 α u 1 (x.1, b) ≤ W2 α u 1 x)

/-- The key fact: the WE payoff is a straight line in α. -/
lemma W2_line (u : Fin 2 → A × B → ℝ) (i : Fin 2) (x : A × B) (α : ℝ) :
    W2 α u i x = u i x + α * (u (if i = 0 then 1 else 0) x - u i x) := by
  unfold W2; ring

/-- A line that is `≤ 0` at two points is `≤ 0` everywhere between them. -/
lemma line_le_zero_between (c m α₁ α₂ α₃ : ℝ) (h12 : α₁ ≤ α₂) (h23 : α₂ ≤ α₃)
    (h1 : c + α₁ * m ≤ 0) (h3 : c + α₃ * m ≤ 0) : c + α₂ * m ≤ 0 := by
  rcases le_total 0 m with hm | hm
  · nlinarith [mul_le_mul_of_nonneg_right h23 hm]
  · nlinarith [mul_le_mul_of_nonpos_right h12 hm]

/-- One person's preference between two outcomes, at two weights, carries to every weight
in between. -/
lemma pref_between (u : Fin 2 → A × B → ℝ) (i : Fin 2) (x y : A × B) {α₁ α₂ α₃ : ℝ}
    (h12 : α₁ ≤ α₂) (h23 : α₂ ≤ α₃)
    (h1 : W2 α₁ u i y ≤ W2 α₁ u i x) (h3 : W2 α₃ u i y ≤ W2 α₃ u i x) :
    W2 α₂ u i y ≤ W2 α₂ u i x := by
  rw [W2_line, W2_line] at h1 h3 ⊢
  have := line_le_zero_between (u i y - u i x)
    ((u (if i = 0 then 1 else 0) y - u i y) - (u (if i = 0 then 1 else 0) x - u i x))
    α₁ α₂ α₃ h12 h23 (by linarith) (by linarith)
  linarith

/-- At 50/50 every person's WE payoff is half the group total. -/
@[category research solved, AMS 91]
theorem fifty_fifty_is_welfare (u : Fin 2 → A × B → ℝ) (i : Fin 2) (x : A × B) :
    W2 (1 / 2) u i x = welfare u x / 2 := by
  unfold W2 welfare
  fin_cases i <;> simp <;> ring

/-- **Turn ME into WE™, one way only.** If outcome `x` is at least as good for the group as
`y`, and at weight `α ≤ 1/2` person `i` already prefers `x`, then person `i` still prefers
`x` at every higher weight up to 1/2. Growing WE never turns a WE choice back into a ME
choice. -/
@[category research solved, AMS 91]
theorem we_choice_sticks (u : Fin 2 → A × B → ℝ) (i : Fin 2) (x y : A × B)
    (hw : welfare u y ≤ welfare u x) {α α' : ℝ} (hα : α ≤ α') (hα' : α' ≤ 1 / 2)
    (h : W2 α u i y ≤ W2 α u i x) : W2 α' u i y ≤ W2 α' u i x := by
  refine pref_between u i x y hα hα' h ?_
  rw [fifty_fifty_is_welfare, fifty_fifty_is_welfare]
  linarith

/-- **One unbroken stretch.** If an outcome is stable at weights `α₁` and `α₃`, it is stable
at every weight in between. So as WE grows, each outcome becomes stable at most once and
stops being stable at most once. -/
@[category research solved, AMS 91]
theorem stable_on_interval (u : Fin 2 → A × B → ℝ) (x : A × B) {α₁ α₂ α₃ : ℝ}
    (h12 : α₁ ≤ α₂) (h23 : α₂ ≤ α₃) (h1 : IsWENash α₁ u x) (h3 : IsWENash α₃ u x) :
    IsWENash α₂ u x :=
  ⟨fun a => pref_between u 0 x (a, x.2) h12 h23 (h1.1 a) (h3.1 a),
   fun b => pref_between u 1 x (x.1, b) h12 h23 (h1.2 b) (h3.2 b)⟩

/-- At 50/50 the group's best outcome is always stable, in every game (any action sets). -/
@[category research solved, AMS 91]
theorem best_is_stable_at_fifty_fifty (u : Fin 2 → A × B → ℝ) (x : A × B)
    (hmax : ∀ y, welfare u y ≤ welfare u x) : IsWENash (1 / 2) u x := by
  constructor
  · intro a
    rw [fifty_fifty_is_welfare, fifty_fifty_is_welfare]
    linarith [hmax (a, x.2)]
  · intro b
    rw [fifty_fifty_is_welfare, fifty_fifty_is_welfare]
    linarith [hmax (x.1, b)]

end WEWay.CircleGeneral
