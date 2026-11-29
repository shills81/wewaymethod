/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
WE > ME™ and The WE Way™ are trademarks; used here exactly as listed.

The WEWay master threshold: one equation underneath Theorem 1 (cooperation),
Theorem 5 (WE works even with ME intentions) and the shared-pot result.

  (1 - x) · grab + x · fallback ≤ together  ⟺  x ≥ (grab - together) / (grab - fallback)

Only the meaning of x changes: the WE weight in Theorem 1 and the shared pot,
patience (valuing the future) in Theorem 5.

Status: verified 2026-11-29. Compiles in Lean 4 with Mathlib (formal-conjectures); every
theorem depends only on the standard axioms (propext, Classical.choice, Quot.sound); no sorry.
Standalone file; it repeats the
statements of the earlier theorems so it does not depend on WEWayMethod.lean.
-/
module

public import FormalConjecturesUtil

@[expose] public section

namespace WEWay.Master

/-- The WEWay master threshold. Mixing `grab` and `fallback` with weight `x` stays at or
below `together` exactly when `x` clears `(grab - together) / (grab - fallback)`. -/
@[category test, AMS 91]
theorem weway_threshold (grab together fallback x : ℝ) (h : fallback < grab) :
    (1 - x) * grab + x * fallback ≤ together ↔
      (grab - together) / (grab - fallback) ≤ x := by
  rw [div_le_iff₀ (sub_pos.mpr h),
    show (1 - x) * grab + x * fallback = grab - x * (grab - fallback) by ring]
  constructor <;> intro hh <;> linarith

/-- Theorem 1 from the master theorem: x is the WE weight α. -/
@[category test, AMS 91]
theorem pd_cooperation_from_master (T R S α : ℝ) (hTS : S < T) :
    (1 - α) * T + α * S ≤ R ↔ (T - R) / (T - S) ≤ α :=
  weway_threshold T R S α hTS

/-- Theorem 5 from the master theorem: x is patience δ. -/
@[category test, AMS 91]
theorem we_way_works_for_me_from_master (T R P δ : ℝ) (hPT : P < T) :
    (1 - δ) * T + δ * P ≤ R ↔ (T - R) / (T - P) ≤ δ :=
  weway_threshold T R P δ hPT

/-- The shared-pot result from the master theorem: x is the WE weight α. -/
@[category test, AMS 91]
theorem shared_pot_from_master (n r α : ℝ) (hn : 0 < n) :
    (1 - α) * (1 + r * (n - 1) / n) + α * (r * (n - 1) / n) ≤ r ↔ 1 - r / n ≤ α := by
  rw [weway_threshold (1 + r * (n - 1) / n) r (r * (n - 1) / n) α (by linarith)]
  have e : (1 + r * (n - 1) / n - r) / (1 + r * (n - 1) / n - r * (n - 1) / n) =
      1 - r / n := by
    have hn0 : n ≠ 0 := hn.ne'
    rw [show 1 + r * (n - 1) / n - r * (n - 1) / n = 1 by ring, div_one]
    field_simp
    ring
  rw [e]

end WEWay.Master
