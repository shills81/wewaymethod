/-
The WEWay Method is the original work of Michelle L. Clark (Shills). Planned home: WE Way Labs.

ME is WE upside down, as letters (Michelle L. Clark (Shills), 11/29/2026).

The letters are drawn on a grid of height 2 as straight strokes (lists of corner points):

  M: up the left side, down to the middle, up, down the right side.
  W: the same corners in the mirrored order.
  E: a spine (in two halves), a top bar, a middle bar and a bottom bar.

`flip` reflects the picture top to bottom, across the middle line y = 1. We prove:

  * flip turns M into W and W into M,
  * flip turns E into itself (it swaps the top and bottom bars and the two halves of
    the spine, and leaves the middle bar where it is),
  * so flip turns the word ME into the word WE, and WE back into ME,
  * flip undone is the identity, and it keeps every distance, so M and W are the same
    shape (congruent): ME and WE are the same picture, mirrored.

The middle line y = 1 is fixed point by point; the middle corner of M and the middle bar
of E sit on it. This is the 50/50 line of the WEWay model (balance_point_unique).

Status: verified 2026-11-29. Compiles in Lean 4 with Mathlib (formal-conjectures); every
theorem depends only on the standard axioms or fewer; no sorry. This is true in the model: the
letters are drawn in this simple block style. Other fonts draw M and W differently.
-/
module

public import FormalConjecturesUtil

@[expose] public section

namespace WEWay.Letters

/-- Reflect top to bottom across the middle line y = 1. -/
def flip (p : ℤ × ℤ) : ℤ × ℤ := (p.1, 2 - p.2)

/-- A stroke is a list of corner points joined by straight lines; a drawing is a list of
strokes. -/
abbrev Stroke := List (ℤ × ℤ)
abbrev Drawing := List Stroke

def flipDrawing (d : Drawing) : Drawing := d.map (fun s => s.map flip)

def M : Stroke := [(0, 0), (0, 2), (1, 1), (2, 2), (2, 0)]
def W : Stroke := [(0, 2), (0, 0), (1, 1), (2, 0), (2, 2)]

/-- E, drawn to the right of the first letter (x from 3 to 5). -/
def E : Drawing :=
  [ [(3, 0), (5, 0)],   -- bottom bar
    [(3, 2), (5, 2)],   -- top bar
    [(3, 1), (4, 1)],   -- middle bar
    [(3, 0), (3, 1)],   -- lower half of the spine
    [(3, 2), (3, 1)] ]  -- upper half of the spine

def ME : Drawing := M :: E
def WE : Drawing := W :: E

/-- Flipping twice changes nothing. -/
@[category test, AMS 51]
theorem flip_flip (p : ℤ × ℤ) : flip (flip p) = p := by
  obtain ⟨x, y⟩ := p
  simp [flip]

/-- Flipping keeps every distance (squared distance on the grid). -/
@[category test, AMS 51]
theorem flip_keeps_distance (p q : ℤ × ℤ) :
    ((flip p).1 - (flip q).1) ^ 2 + ((flip p).2 - (flip q).2) ^ 2 =
      (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2 := by
  obtain ⟨a, b⟩ := p
  obtain ⟨c, d⟩ := q
  simp only [flip]
  ring

/-- The middle line is the mirror: every point on y = 1 stays put. -/
@[category test, AMS 51]
theorem flip_fixes_middle (x : ℤ) : flip (x, 1) = (x, 1) := by
  simp [flip]

/-- M upside down is W. -/
@[category test, AMS 51]
theorem flip_M : M.map flip = W := by decide

/-- W upside down is M. -/
@[category test, AMS 51]
theorem flip_W : W.map flip = M := by decide

/-- E upside down is E: the same strokes, only listed in a different order. -/
@[category test, AMS 51]
theorem flip_E : (flipDrawing E).Perm E := by decide

/-- ME upside down is WE. -/
@[category test, AMS 51]
theorem me_upside_down_is_we : (flipDrawing ME).Perm WE := by decide

/-- WE upside down is ME. -/
@[category test, AMS 51]
theorem we_upside_down_is_me : (flipDrawing WE).Perm ME := by decide

end WEWay.Letters
