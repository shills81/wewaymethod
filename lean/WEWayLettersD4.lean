/-
The WEWay Method is the original work of Michelle L. Clark (Shills). Planned home: WE Way Labs.

All the letters fit (Michelle L. Clark (Shills), 11/29/2026): "turn all the letters of WE
and ME ... depending on the hand writing, you'll find all the letters fit", and
"WE and ME, E on E or W on M".

Model. Each letter is drawn on a 3 × 3 grid of points (x to the right, y up, both 0, 1, 2)
as a set of unit strokes between neighbouring points (straight or diagonal). Two drawings
are the same picture (`Same`) when they have exactly the same strokes, in any order and
either direction. The 8 symmetries of the square (the dihedral group D4) act on the grid:
four quarter turns, the top-to-bottom flip, the left-to-right mirror and the two diagonal
flips.

Hands (handwriting variants) used here:
  * block M and block W: two sides and a pointed middle at the centre (as in WEWayLetters),
  * Σ (sigma) and its mirror Ʃ: top bar, bottom bar, and a point at the centre,
  * E with a full middle bar, and E with a short middle bar (half length),
  * square W (Ш: three prongs up on a bottom bar) and square M (three prongs down from a
    top bar), each with a full or a short middle prong.

What is proved (true in the model; other fonts and hands can differ):
  1. E on E, W on M: flipping top to bottom sends ME onto WE letter by letter
     (M onto W, E onto E), in both E hands.
  2. Σ turned a quarter turn is W, turned the other way it is M; Σ mirrored is Ʃ.
     So M, W, Σ and Ʃ are one shape, turned (Shills' notation: M and W turned sideways
     become Σ).
  3. E turned a quarter turn is the square W (Ш), turned the other way the square M.
     With the short middle bar it gives the W/M with a short middle prong.
  4. Honest limits: the block E never becomes the block W, and Σ never becomes E, under
     any of the 8 symmetries. So the fit E → W needs the square hand for W, and the fit
     Σ → W needs the pointed hand. Which letters fit depends on the hand.

Status: verified 2026-11-29. Compiles in Lean 4 with Mathlib (formal-conjectures); every
theorem depends only on the standard axioms (propext, Classical.choice, Quot.sound); no sorry.
All checks are finite (`decide`).
-/
module

public import FormalConjecturesUtil

@[expose] public section

namespace WEWay.LettersD4

/-- A point on the 3 × 3 grid. -/
abbrev P := Fin 3 × Fin 3

/-- A drawing: a list of unit strokes (pairs of points). -/
abbrev Drawing := List (P × P)

/-- All 9 grid points. -/
def allP : List P :=
  [(0, 0), (0, 1), (0, 2), (1, 0), (1, 1), (1, 2), (2, 0), (2, 1), (2, 2)]

/-- The drawing has a stroke between `p` and `q` (either direction). -/
def has (D : Drawing) (p q : P) : Prop := (p, q) ∈ D ∨ (q, p) ∈ D

instance (D : Drawing) (p q : P) : Decidable (has D p q) :=
  inferInstanceAs (Decidable ((p, q) ∈ D ∨ (q, p) ∈ D))

/-- Same picture: exactly the same strokes. -/
def Same (D D' : Drawing) : Prop := ∀ p ∈ allP, ∀ q ∈ allP, (has D p q ↔ has D' p q)

instance (D D' : Drawing) : Decidable (Same D D') :=
  inferInstanceAs (Decidable (∀ p ∈ allP, ∀ q ∈ allP, (has D p q ↔ has D' p q)))

/-- `allP` really is every point. -/
@[category test, AMS 51]
theorem mem_allP (p : P) : p ∈ allP := by
  revert p; decide

/-! ## The symmetries of the square -/

/-- Quarter turn counterclockwise about the centre (1, 1). -/
def rot (p : P) : P := (p.2.rev, p.1)
/-- Flip top to bottom across the middle line y = 1 (the 50/50 line). -/
def flipTB (p : P) : P := (p.1, p.2.rev)
/-- Mirror left to right across the middle line x = 1. -/
def mirrorLR (p : P) : P := (p.1.rev, p.2)
def diagFlip (p : P) : P := (p.2, p.1)
def antiFlip (p : P) : P := (p.2.rev, p.1.rev)

/-- The 8 symmetries of the square. -/
def D4 : List (P → P) :=
  [id, rot, rot ∘ rot, rot ∘ rot ∘ rot, flipTB, mirrorLR, diagFlip, antiFlip]

/-- Apply a symmetry to every stroke of a drawing. -/
def turn (g : P → P) (D : Drawing) : Drawing := D.map fun e => (g e.1, g e.2)

/-! ## The letters -/

/-- Block M: up the left side, down to the centre, up, down the right side. -/
def M : Drawing :=
  [((0,0),(0,1)), ((0,1),(0,2)), ((0,2),(1,1)), ((1,1),(2,2)), ((2,2),(2,1)), ((2,1),(2,0))]

/-- Block W: the same with the point at the centre facing up. -/
def W : Drawing :=
  [((0,2),(0,1)), ((0,1),(0,0)), ((0,0),(1,1)), ((1,1),(2,0)), ((2,0),(2,1)), ((2,1),(2,2))]

/-- Σ: top bar, in to the centre, out to the bottom, bottom bar. -/
def Sig : Drawing :=
  [((0,2),(1,2)), ((1,2),(2,2)), ((0,2),(1,1)), ((1,1),(0,0)), ((0,0),(1,0)), ((1,0),(2,0))]

/-- Ʃ: Σ mirrored (the first sigma of the sign). -/
def SigM : Drawing :=
  [((2,2),(1,2)), ((1,2),(0,2)), ((2,2),(1,1)), ((1,1),(2,0)), ((2,0),(1,0)), ((1,0),(0,0))]

/-- E with a full middle bar. -/
def E : Drawing :=
  [((0,0),(0,1)), ((0,1),(0,2)),            -- spine
   ((0,2),(1,2)), ((1,2),(2,2)),            -- top bar
   ((0,1),(1,1)), ((1,1),(2,1)),            -- middle bar
   ((0,0),(1,0)), ((1,0),(2,0))]            -- bottom bar

/-- E with a short middle bar (half length). -/
def Eshort : Drawing :=
  [((0,0),(0,1)), ((0,1),(0,2)), ((0,2),(1,2)), ((1,2),(2,2)),
   ((0,1),(1,1)), ((0,0),(1,0)), ((1,0),(2,0))]

/-- Square W (Ш): a bottom bar and three prongs up. -/
def Wsq : Drawing :=
  [((0,0),(1,0)), ((1,0),(2,0)),
   ((0,0),(0,1)), ((0,1),(0,2)), ((1,0),(1,1)), ((1,1),(1,2)), ((2,0),(2,1)), ((2,1),(2,2))]

/-- Square W with a short middle prong. -/
def WsqShort : Drawing :=
  [((0,0),(1,0)), ((1,0),(2,0)),
   ((0,0),(0,1)), ((0,1),(0,2)), ((1,0),(1,1)), ((2,0),(2,1)), ((2,1),(2,2))]

/-- Square M: a top bar and three prongs down. -/
def Msq : Drawing :=
  [((0,2),(1,2)), ((1,2),(2,2)),
   ((0,2),(0,1)), ((0,1),(0,0)), ((1,2),(1,1)), ((1,1),(1,0)), ((2,2),(2,1)), ((2,1),(2,0))]

/-- Square M with a short middle prong. -/
def MsqShort : Drawing :=
  [((0,2),(1,2)), ((1,2),(2,2)),
   ((0,2),(0,1)), ((0,1),(0,0)), ((1,2),(1,1)), ((2,2),(2,1)), ((2,1),(2,0))]

/-! ## 1. E on E, W on M -/

@[category test, AMS 51]
theorem flip_M_is_W : Same (turn flipTB M) W := by decide

@[category test, AMS 51]
theorem flip_E_is_E : Same (turn flipTB E) E := by decide

@[category test, AMS 51]
theorem flip_Eshort_is_Eshort : Same (turn flipTB Eshort) Eshort := by decide

/-- E on E or W on M (Shills): laid across the 50/50 line, ME lands on WE letter by
letter, M on W and E on E. -/
@[category test, AMS 51]
theorem me_lands_on_we :
    List.Forall₂ Same ([M, E].map (turn flipTB)) [W, E] ∧
      List.Forall₂ Same ([M, Eshort].map (turn flipTB)) [W, Eshort] := by
  decide

/-! ## 2. M, W, Σ and Ʃ are one shape, turned -/

@[category test, AMS 51]
theorem sigma_quarter_turn_is_W : Same (turn rot Sig) W := by decide

@[category test, AMS 51]
theorem sigma_three_quarter_turn_is_M : Same (turn (rot ∘ rot ∘ rot) Sig) M := by decide

@[category test, AMS 51]
theorem sigma_mirror_is_mirrored_sigma : Same (turn mirrorLR Sig) SigM := by decide

@[category test, AMS 51]
theorem mirrored_sigma_turns_to_M_and_W :
    Same (turn rot SigM) M ∧ Same (turn (rot ∘ rot ∘ rot) SigM) W := by decide

/-! ## 3. E turns into the square W and M -/

@[category test, AMS 51]
theorem E_quarter_turn_is_square_W : Same (turn rot E) Wsq := by decide

@[category test, AMS 51]
theorem E_three_quarter_turn_is_square_M : Same (turn (rot ∘ rot ∘ rot) E) Msq := by decide

@[category test, AMS 51]
theorem Eshort_turns_to_short_prong_W_and_M :
    Same (turn rot Eshort) WsqShort ∧ Same (turn (rot ∘ rot ∘ rot) Eshort) MsqShort := by
  decide

@[category test, AMS 51]
theorem flip_square_M_is_square_W : Same (turn flipTB Msq) Wsq := by decide

/-! ## 4. Honest limits: the fit depends on the hand -/

/-- The block E never becomes the block W, whichever way it is turned or flipped. -/
@[category test, AMS 51]
theorem E_never_block_W : ∀ g ∈ D4, ¬ Same (turn g E) W ∧ ¬ Same (turn g Eshort) W := by
  intro g hg
  simp only [D4, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- Σ never becomes E (Σ has a point at the centre; E has none). -/
@[category test, AMS 51]
theorem sigma_never_E : ∀ g ∈ D4, ¬ Same (turn g Sig) E ∧ ¬ Same (turn g Sig) Eshort := by
  intro g hg
  simp only [D4, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- Σ never becomes the square W: the fit Σ → W needs the pointed hand. -/
@[category test, AMS 51]
theorem sigma_never_square_W : ∀ g ∈ D4, ¬ Same (turn g Sig) Wsq := by
  intro g hg
  simp only [D4, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

end WEWay.LettersD4
