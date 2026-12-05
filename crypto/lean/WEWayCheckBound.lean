import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.CharP.Defs
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.GCongr

/-!
# The fake-pass bound of an AMD check, proved again with Mathlib

The WE Way™ method by Michelle Farkas (Shills). © 2026 Michelle Farkas (Shills).
AI-drafted by Claude (statements and proofs), 4 December 2026, for Shills' review.

An independent proof of the bound that irl-formal (IRL, github.com/1800bobrossdotcom-byte/irl-formal,
`amd_offset_root_bound`, `amd_tamper_security_gcm`) proves in its own Lean without Mathlib. Nothing of IRL's
code is used here; only the construction (Cramer, Dodis, Fehr, Padró and Wichs, 2008) is the same.

The tag of a secret `s = s₀ … s_{d-1}` under a secret point `x` is
`tag s x = x^(d+2) + s₀·x + s₁·x² + … + s_{d-1}·x^d`.
Someone who changes the stored data without knowing `x` shifts the secret to `s'`, the point by `a` and the
tag by `c`. The change passes the check at `x` when `tag s' (x + a) = tag s x + c`.

Results: unless nothing changed, at most `d + 1` points `x` let a change pass (`amd_pass_count`), so with `x`
uniform the pass chance is at most `(d+1)/|F|` (`amd_pass_fraction`). The one condition is `(d+2) ≠ 0` in the
field, which holds in characteristic 2 when `d` is odd (`two_char_odd`); over GF(2^128) that is `(d+1)/2^128`.
Facts about this model only, not about any code.
-/

open Polynomial Finset

namespace WEWayCheckBound

variable {F : Type*} [Field F]

/-- The AMD tag. -/
def tag {d : ℕ} (s : Fin d → F) (x : F) : F :=
  x ^ (d + 2) + ∑ i : Fin d, s i * x ^ ((i : ℕ) + 1)

/-- The check's failure as a polynomial in `x`. -/
noncomputable def passPoly {d : ℕ} (s s' : Fin d → F) (a c : F) : F[X] :=
  ((X + C a) ^ (d + 2) + ∑ i : Fin d, C (s' i) * (X + C a) ^ ((i : ℕ) + 1))
    - (X ^ (d + 2) + ∑ i : Fin d, C (s i) * X ^ ((i : ℕ) + 1)) - C c

theorem eval_passPoly {d : ℕ} (s s' : Fin d → F) (a c x : F) :
    (passPoly s s' a c).eval x = tag s' (x + a) - tag s x - c := by
  simp [passPoly, tag, eval_finsetSum]

theorem coeff_passPoly {d : ℕ} (s s' : Fin d → F) (a c : F) (N : ℕ) :
    (passPoly s s' a c).coeff N =
      (a ^ (d + 2 - N) * ((d + 2).choose N : F)
        + ∑ i : Fin d, s' i * (a ^ ((i : ℕ) + 1 - N) * (((i : ℕ) + 1).choose N : F)))
      - ((if N = d + 2 then 1 else 0) + ∑ i : Fin d, s i * (if N = (i : ℕ) + 1 then 1 else 0))
      - (if N = 0 then c else 0) := by
  simp only [passPoly, coeff_sub, coeff_add, finsetSum_coeff, coeff_C_mul, coeff_X_add_C_pow,
    coeff_X_pow, coeff_C]

/-- The polynomial has degree at most `d + 1`: the leading `x^(d+2)` cancels. -/
theorem natDegree_passPoly_le {d : ℕ} (s s' : Fin d → F) (a c : F) :
    (passPoly s s' a c).natDegree ≤ d + 1 := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro N hN
  rw [coeff_passPoly]
  have h1 : ∀ i : Fin d, ((i : ℕ) + 1).choose N = 0 := fun i => Nat.choose_eq_zero_of_lt (by omega)
  have h2 : ∀ i : Fin d, N ≠ (i : ℕ) + 1 := fun i => by omega
  have h3 : N ≠ 0 := by omega
  simp only [h1, h2, h3, Nat.cast_zero, mul_zero, Finset.sum_const_zero, add_zero, if_false]
  by_cases hd : N = d + 2
  · subst hd; simp
  · rw [Nat.choose_eq_zero_of_lt (by omega)]; simp [hd]

/-- The coefficient of `x^(d+1)` is `(d+2)·a`. -/
theorem coeff_top {d : ℕ} (s s' : Fin d → F) (a c : F) :
    (passPoly s s' a c).coeff (d + 1) = ((d : F) + 2) * a := by
  rw [coeff_passPoly]
  have h1 : ∀ i : Fin d, ((i : ℕ) + 1).choose (d + 1) = 0 :=
    fun i => Nat.choose_eq_zero_of_lt (by omega)
  have h2 : ∀ i : Fin d, d + 1 ≠ (i : ℕ) + 1 := fun i => by omega
  simp only [h1, h2, Nat.cast_zero, mul_zero, Finset.sum_const_zero, add_zero, if_false,
    show d + 1 ≠ d + 2 by omega, show d + 1 ≠ 0 by omega, show d + 2 - (d + 1) = 1 by omega,
    pow_one, Nat.choose_succ_self_right, sub_zero]
  push_cast; ring

/-- With no shift of the point, the coefficient of `x^(j+1)` is the change in secret byte `j`. -/
theorem coeff_shift_zero {d : ℕ} (s s' : Fin d → F) (c : F) (j : Fin d) :
    (passPoly s s' 0 c).coeff ((j : ℕ) + 1) = s' j - s j := by
  rw [coeff_passPoly]
  have hj : ∀ i : Fin d, ((0 : F) ^ ((i : ℕ) + 1 - ((j : ℕ) + 1)) * ((((i : ℕ) + 1).choose ((j : ℕ) + 1) : ℕ) : F))
      = if i = j then 1 else 0 := by
    intro i
    by_cases h : i = j
    · subst h; simp
    · rcases lt_or_gt_of_ne (Fin.val_ne_of_ne h) with hl | hl
      · rw [Nat.choose_eq_zero_of_lt (by omega)]; simp [h]
      · rw [zero_pow (by omega)]; simp [h]
  have hk : ∀ i : Fin d, (if (j : ℕ) + 1 = (i : ℕ) + 1 then (1 : F) else 0) = if i = j then 1 else 0 := by
    intro i; refine if_congr ?_ rfl rfl; constructor
    · intro h; exact Fin.ext (by omega)
    · intro h; subst h; rfl
  simp only [hj, hk, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true,
    show (j : ℕ) + 1 ≠ d + 2 by omega, show (j : ℕ) + 1 ≠ 0 by omega, if_false,
    zero_pow (show d + 2 - ((j : ℕ) + 1) ≠ 0 by omega), zero_mul, zero_add, sub_zero]

theorem coeff_zero_shift_zero {d : ℕ} (s s' : Fin d → F) (c : F) :
    (passPoly s s' 0 c).coeff 0 = -c := by
  rw [coeff_passPoly]
  simp

/-- **The check's polynomial is nonzero** whenever something changed. -/
theorem passPoly_ne_zero {d : ℕ} (hd : ((d : F) + 2) ≠ 0) {s s' : Fin d → F} {a c : F}
    (hchg : ¬ (s' = s ∧ a = 0 ∧ c = 0)) : passPoly s s' a c ≠ 0 := by
  intro h0
  by_cases ha : a = 0
  · subst ha
    by_cases hc : c = 0
    · subst hc
      apply hchg
      refine ⟨funext fun j => ?_, rfl, rfl⟩
      have := coeff_shift_zero s s' 0 j
      rw [h0, coeff_zero] at this
      exact (sub_eq_zero.mp this.symm)
    · have := coeff_zero_shift_zero s s' c
      rw [h0, coeff_zero] at this
      exact hc (neg_eq_zero.mp this.symm)
  · have := coeff_top s s' a c
    rw [h0, coeff_zero] at this
    exact mul_ne_zero hd ha this.symm

/-- **At most `d + 1` points let a change pass.** -/
theorem amd_pass_count [Fintype F] [DecidableEq F] {d : ℕ} (hd : ((d : F) + 2) ≠ 0)
    (s s' : Fin d → F) (a c : F) (hchg : ¬ (s' = s ∧ a = 0 ∧ c = 0)) :
    #(univ.filter fun x : F => tag s' (x + a) = tag s x + c) ≤ d + 1 := by
  have hP := passPoly_ne_zero hd hchg
  refine (card_le_degree_of_subset_roots ?_).trans (natDegree_passPoly_le s s' a c)
  intro x hx
  rw [Finset.mem_val, Finset.mem_filter] at hx
  rw [mem_roots hP, IsRoot, eval_passPoly, hx.2]
  ring

/-- **The pass chance**, with the point `x` uniform over the field: at most `(d+1)/|F|`. -/
theorem amd_pass_fraction [Fintype F] [DecidableEq F] {d : ℕ} (hd : ((d : F) + 2) ≠ 0)
    (s s' : Fin d → F) (a c : F) (hchg : ¬ (s' = s ∧ a = 0 ∧ c = 0)) :
    ((#(univ.filter fun x : F => tag s' (x + a) = tag s x + c) : ℕ) : ℝ) / (Fintype.card F : ℝ)
      ≤ ((d : ℝ) + 1) / (Fintype.card F : ℝ) := by
  gcongr
  exact_mod_cast amd_pass_count hd s s' a c hchg

/-- In characteristic 2 with `d` odd, `(d+2) ≠ 0`, the case IRL's code uses. -/
theorem two_char_odd [CharP F 2] {d : ℕ} (hodd : d % 2 = 1) : ((d : F) + 2) ≠ 0 := by
  have : ((d : F) + 2) = ((d + 2 : ℕ) : F) := by push_cast; ring
  rw [this, Ne, CharP.cast_eq_zero_iff F 2]
  omega

/-- **Over a field of size `2^128`** (such as GF(2^128)), with `d` odd: at most `(d+1)/2^128`. -/
theorem amd_pass_fraction_gf128 [Fintype F] [DecidableEq F] [CharP F 2] (hcard : Fintype.card F = 2 ^ 128)
    {d : ℕ} (hodd : d % 2 = 1) (s s' : Fin d → F) (a c : F) (hchg : ¬ (s' = s ∧ a = 0 ∧ c = 0)) :
    ((#(univ.filter fun x : F => tag s' (x + a) = tag s x + c) : ℕ) : ℝ) / (Fintype.card F : ℝ)
      ≤ ((d : ℝ) + 1) / 2 ^ 128 := by
  have h := amd_pass_fraction (two_char_odd hodd) s s' a c hchg
  rw [hcard] at h ⊢
  exact_mod_cast h

end WEWayCheckBound
