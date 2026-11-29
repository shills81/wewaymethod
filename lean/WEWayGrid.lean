/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
"Energy Always Finds Its People"™ is a trademark; used here exactly as listed.

Step-by-step plan for `energy_finds_its_people_grid`. On an n × n grid, a cell joins
once at least 2 of its neighbours have joined. The fewest starting cells that reach
the whole grid is n. Upper bound: the diagonal. Lower bound: the perimeter never grows.
Status: verified 2026-11-29. Compiles in Lean 4 with Mathlib (formal-conjectures); every
theorem depends only on the standard axioms (propext, Classical.choice, Quot.sound); no sorry.
The plan is hand-written; the proofs of its 7 lemmas were found by an AI proof swarm and
checked by Lean.
-/
module

public import FormalConjecturesUtil

@[expose] public section

open Finset

namespace WEWay.Grid

def gridNbrs (n : ℕ) (v : Fin n × Fin n) : Finset (Fin n × Fin n) :=
  univ.filter fun w =>
    (v.1 = w.1 ∧ (v.2.val + 1 = w.2.val ∨ w.2.val + 1 = v.2.val)) ∨
    (v.2 = w.2 ∧ (v.1.val + 1 = w.1.val ∨ w.1.val + 1 = v.1.val))

def spreadStep (n : ℕ) (S : Finset (Fin n × Fin n)) : Finset (Fin n × Fin n) :=
  S ∪ univ.filter fun v => 2 ≤ (gridNbrs n v ∩ S).card

def Percolates (n : ℕ) (S : Finset (Fin n × Fin n)) : Prop :=
  (spreadStep n)^[n * n] S = univ

lemma mem_gridNbrs_comm (n : ℕ) (v w : Fin n × Fin n) :
    w ∈ gridNbrs n v ↔ v ∈ gridNbrs n w := by
  
  simp only [gridNbrs, mem_filter, mem_univ, true_and]
  constructor <;> rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
  · left; exact ⟨h1.symm, h2.symm⟩
  · right; exact ⟨h1.symm, h2.symm⟩
  · left; exact ⟨h1.symm, h2.symm⟩
  · right; exact ⟨h1.symm, h2.symm⟩


lemma subset_spreadStep (n : ℕ) (S : Finset (Fin n × Fin n)) : S ⊆ spreadStep n S :=
  subset_union_left

lemma iterate_eq_univ_of_le (n : ℕ) (S : Finset (Fin n × Fin n)) {k m : ℕ}
    (hk : (spreadStep n)^[k] S = univ) (hkm : k ≤ m) :
    (spreadStep n)^[m] S = univ := by
  
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkm
  clear hkm
  rw [add_comm, Function.iterate_add_apply, hk]
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [Function.iterate_succ_apply', ih]
    exact Finset.univ_subset_iff.mp (subset_spreadStep n univ)


def diag (n : ℕ) : Finset (Fin n × Fin n) := univ.image fun i => (i, i)

lemma card_diag (n : ℕ) : (diag n).card = n := by
  
  unfold diag
  rw [Finset.card_image_of_injective]
  · simp only [Finset.card_univ, Fintype.card_fin]
  · intro a b h
    exact congrArg Prod.fst h


/-- After k steps from the diagonal, every cell within distance k of it has joined. -/
lemma diag_band (n k : ℕ) (v : Fin n × Fin n) (hv : Nat.dist v.1.val v.2.val ≤ k) :
    v ∈ (spreadStep n)^[k] (diag n) := by
  
    induction k generalizing v with
    | zero =>
      have h : v.1 = v.2 := Fin.ext (Nat.eq_of_dist_eq_zero (Nat.le_zero.mp hv))
      simp only [Function.iterate_zero, id, diag, mem_image, mem_univ, true_and]
      exact ⟨v.1, Prod.ext rfl h⟩
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      by_cases h : Nat.dist v.1.val v.2.val ≤ k
      · exact subset_spreadStep _ _ (ih v h)
      unfold spreadStep
      rw [mem_union]; right
      rw [mem_filter]; refine ⟨mem_univ _, ?_⟩
      have key : ∀ p q : Fin n × Fin n, p ≠ q →
          p ∈ gridNbrs n v ∩ (spreadStep n)^[k] (diag n) →
          q ∈ gridNbrs n v ∩ (spreadStep n)^[k] (diag n) →
          2 ≤ (gridNbrs n v ∩ (spreadStep n)^[k] (diag n)).card := by
        intro p q hpq hp hq
        rw [← card_pair hpq]
        apply card_le_card
        intro x hx
        simp only [mem_insert, mem_singleton] at hx
        rcases hx with rfl | rfl <;> assumption
      obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := v
      simp only [Nat.dist] at hv h
      have hd : a + (k+1) = b ∨ b + (k+1) = a := by omega
      rcases hd with hd | hd
      · refine key (⟨a, ha⟩, ⟨b-1, by omega⟩) (⟨a+1, by omega⟩, ⟨b, hb⟩) ?_
          (mem_inter.mpr ⟨?_, ih _ ?_⟩) (mem_inter.mpr ⟨?_, ih _ ?_⟩)
        all_goals simp [gridNbrs, Prod.ext_iff, Fin.ext_iff, Nat.dist] <;> omega
      · refine key (⟨a-1, by omega⟩, ⟨b, hb⟩) (⟨a, ha⟩, ⟨b+1, by omega⟩) ?_
          (mem_inter.mpr ⟨?_, ih _ ?_⟩) (mem_inter.mpr ⟨?_, ih _ ?_⟩)
        all_goals simp [gridNbrs, Prod.ext_iff, Fin.ext_iff, Nat.dist] <;> omega


lemma diag_percolates (n : ℕ) : Percolates n (diag n) := by
  
  unfold Percolates
  apply eq_univ_iff_forall.mpr
  intro v
  apply diag_band
  have h1 := v.1.isLt
  have h2 := v.2.isLt
  have h3 := Nat.le_mul_self n
  unfold Nat.dist
  omega
 -- diag_band with k = n * n; every cell has distance ≤ n - 1 ≤ n * n

/-- Edges leaving S, counting edges off the edge of the grid. -/
def perim (n : ℕ) (S : Finset (Fin n × Fin n)) : ℤ :=
  4 * S.card - ∑ v ∈ S, ((gridNbrs n v ∩ S).card : ℤ)

lemma perim_le (n : ℕ) (S : Finset (Fin n × Fin n)) : perim n S ≤ 4 * S.card := by
  unfold perim
  have : (0 : ℤ) ≤ ∑ v ∈ S, ((gridNbrs n v ∩ S).card : ℤ) :=
    sum_nonneg fun _ _ => by positivity
  linarith

/-- Key step: new cells each have ≥ 2 neighbours in S; each S–T edge counted from both
sides, so the neighbour sum grows by ≥ 4|T| while 4|S| grows by exactly 4|T|. -/
lemma perim_spreadStep_le (n : ℕ) (S : Finset (Fin n × Fin n)) :
    perim n (spreadStep n S) ≤ perim n S := by
  
    set U := spreadStep n S with hUdef
    have hSU : S ⊆ U := subset_spreadStep n S
    have hsplit : ∀ v, (gridNbrs n v ∩ U).card
        = (gridNbrs n v ∩ (U \ S)).card + (gridNbrs n v ∩ S).card := by
      intro v
      have e : gridNbrs n v ∩ U = (gridNbrs n v ∩ (U \ S)) ∪ (gridNbrs n v ∩ S) := by
        ext x
        have := @hSU x
        simp only [mem_union, mem_sdiff, mem_inter]
        tauto
      rw [e, card_union_eq_card_add_card.mpr]
      rw [disjoint_left]
      intro x h1 h2
      simp only [mem_inter, mem_sdiff] at h1 h2
      tauto
    have hdc : ∑ v ∈ S, (gridNbrs n v ∩ (U \ S)).card
        = ∑ v ∈ U \ S, (gridNbrs n v ∩ S).card := by
      calc ∑ v ∈ S, (gridNbrs n v ∩ (U \ S)).card
            = ∑ v ∈ S, ((U \ S).filter (fun b => b ∈ gridNbrs n v)).card := by
              refine sum_congr rfl fun v _ => ?_
              congr 1; ext x; simp only [mem_inter, mem_filter]; tauto
        _ = ∑ v ∈ U \ S, (S.filter (fun a => v ∈ gridNbrs n a)).card :=
              sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow (r := fun a b => b ∈ gridNbrs n a)
        _ = _ := by
              refine sum_congr rfl fun v _ => ?_
              congr 1; ext x; simp only [mem_inter, mem_filter]
              rw [mem_gridNbrs_comm n x v]; tauto
    have hlow : ∀ v ∈ U \ S, 2 ≤ (gridNbrs n v ∩ S).card := by
      intro v hv
      rw [mem_sdiff] at hv
      have h : v ∈ spreadStep n S := hv.1
      simp only [spreadStep, mem_union, mem_filter, mem_univ, true_and] at h
      rcases h with h | h
      · exact absurd h hv.2
      · exact h
    have hlow2 := card_nsmul_le_sum (U \ S) (fun v => (gridNbrs n v ∩ S).card) 2 hlow
    rw [smul_eq_mul] at hlow2
    have hcard := sum_sdiff hSU (f := fun _ => (1:ℕ))
    simp only [sum_const, smul_eq_mul, mul_one] at hcard
    have hsum : ∑ v ∈ U, (gridNbrs n v ∩ U).card
        = (∑ v ∈ U \ S, (gridNbrs n v ∩ (U \ S)).card + ∑ v ∈ U \ S, (gridNbrs n v ∩ S).card)
          + (∑ v ∈ S, (gridNbrs n v ∩ (U \ S)).card + ∑ v ∈ S, (gridNbrs n v ∩ S).card) := by
      rw [← sum_sdiff hSU, ← sum_add_distrib, ← sum_add_distrib]
      congr 1 <;> exact sum_congr rfl fun v _ => hsplit v
    have hkey : 4 * U.card + ∑ v ∈ S, (gridNbrs n v ∩ S).card
        ≤ 4 * S.card + ∑ v ∈ U, (gridNbrs n v ∩ U).card := by
      omega
    have hz : (4 * (U.card:ℤ) + ∑ v ∈ S, ((gridNbrs n v ∩ S).card : ℤ))
        ≤ 4 * (S.card:ℤ) + ∑ v ∈ U, ((gridNbrs n v ∩ U).card : ℤ) := by
      exact_mod_cast hkey
    unfold perim
    linarith


lemma perim_iterate_le (n k : ℕ) (S : Finset (Fin n × Fin n)) :
    perim n ((spreadStep n)^[k] S) ≤ perim n S := by
  induction k generalizing S with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply]
    exact (ih _).trans (perim_spreadStep_le n S)

lemma ite_or_disj {X Y : Prop} [Decidable X] [Decidable Y] (h : ¬(X ∧ Y)) :
    (if X ∨ Y then 1 else 0 : ℕ) = (if X then 1 else 0) + (if Y then 1 else 0) := by
  by_cases hx : X <;> by_cases hy : Y <;> simp_all

lemma sum_lt_aux (n : ℕ) : ∑ j ∈ range n, (if j + 1 < n then 1 else 0 : ℕ) = n - 1 := by
  cases n with
  | zero => simp
  | succ m =>
    have h : ∑ j ∈ range m, (if j + 1 < m + 1 then 1 else 0 : ℕ) = ∑ j ∈ range m, 1 :=
      Finset.sum_congr rfl (fun j hj => if_pos (by have := Finset.mem_range.mp hj; omega))
    rw [Finset.sum_range_succ, h]
    simp

lemma inner_fin (n : ℕ) (j : Fin n) :
    ∑ k : Fin n, (if j.val + 1 = k.val then 1 else 0 : ℕ) = if j.val + 1 < n then 1 else 0 := by
  by_cases h : j.val + 1 < n
  · rw [if_pos h]
    have e : ∀ k : Fin n, (j.val + 1 = k.val) ↔ ((⟨j.val + 1, h⟩ : Fin n) = k) :=
      fun k => by simp [Fin.ext_iff]
    simp only [e]
    simp
  · rw [if_neg h]
    exact Finset.sum_eq_zero fun k _ => if_neg (by have := k.isLt; omega)

lemma T_eq (n : ℕ) : ∑ j : Fin n, ∑ k : Fin n,
    (if j.val + 1 = k.val ∨ k.val + 1 = j.val then 1 else 0 : ℕ) = 2 * (n - 1) := by
  have e : ∀ j k : Fin n, (if j.val + 1 = k.val ∨ k.val + 1 = j.val then 1 else 0 : ℕ)
      = (if j.val + 1 = k.val then 1 else 0) + (if k.val + 1 = j.val then 1 else 0) :=
    fun j k => ite_or_disj (by omega)
  simp only [e, Finset.sum_add_distrib]
  have h2 : ∑ j : Fin n, ∑ k : Fin n, (if k.val + 1 = j.val then 1 else 0 : ℕ)
      = ∑ j : Fin n, ∑ k : Fin n, (if j.val + 1 = k.val then 1 else 0 : ℕ) := Finset.sum_comm
  rw [h2]
  simp only [inner_fin]
  have h3 : ∑ j : Fin n, (if j.val + 1 < n then (1:ℕ) else 0) = n - 1 :=
    (Fin.sum_univ_eq_sum_range (fun j => if j + 1 < n then (1:ℕ) else 0) n).trans
      (sum_lt_aux n)
  rw [h3]
  omega

def dg (n : ℕ) (i : Fin n) : ℕ :=
  (univ.filter fun k : Fin n => i.val + 1 = k.val ∨ k.val + 1 = i.val).card

lemma sum_dg (n : ℕ) : ∑ i, dg n i = 2 * (n - 1) := by
  simp only [dg, card_filter]
  exact T_eq n

lemma deg (n : ℕ) (v : Fin n × Fin n) : (gridNbrs n v).card = dg n v.2 + dg n v.1 := by
  unfold gridNbrs dg
  rw [filter_or, card_union_eq_card_add_card.mpr]
  · congr 1
    · calc _ = (({v.1} : Finset (Fin n)) ×ˢ (univ.filter fun k : Fin n =>
              v.2.val + 1 = k.val ∨ k.val + 1 = v.2.val)).card := by
            congr 1; ext ⟨b1, b2⟩
            simp only [mem_filter, mem_univ, true_and, mem_product, mem_singleton]
            constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1.symm, h2⟩
        _ = _ := by rw [card_product, card_singleton, one_mul]
    · calc _ = ((univ.filter fun k : Fin n =>
              v.1.val + 1 = k.val ∨ k.val + 1 = v.1.val) ×ˢ ({v.2} : Finset (Fin n))).card := by
            congr 1; ext ⟨b1, b2⟩
            simp only [mem_filter, mem_univ, true_and, mem_product, mem_singleton]
            constructor
            · rintro ⟨h1, h2⟩; exact ⟨h2, h1.symm⟩
            · rintro ⟨h1, h2⟩; exact ⟨h2.symm, h1⟩
        _ = _ := by rw [card_product, card_singleton, mul_one]
  · rw [disjoint_filter]
    rintro w - ⟨h1, h2⟩ ⟨h3, h4⟩
    have := congrArg Fin.val h3
    omega

lemma sum_dg2 (n : ℕ) : ∑ v : Fin n × Fin n, (dg n v.2 + dg n v.1) = 2 * n * ∑ i, dg n i := by
  rw [Fintype.sum_prod_type]
  simp only [sum_add_distrib, sum_const, card_univ, Fintype.card_fin, smul_eq_mul, ← mul_sum]
  ring

/-- The full grid has perimeter 4n (neighbour sum over the grid is 4n(n-1)). -/
lemma perim_univ (n : ℕ) (hn : 1 ≤ n) : perim n univ = 4 * n := by
  
    have hsum : ∑ v : Fin n × Fin n, (gridNbrs n v).card = 2 * n * (2 * (n - 1)) := by
      rw [Finset.sum_congr rfl (fun v _ => deg n v), sum_dg2, sum_dg]
    unfold perim
    simp only [inter_univ, card_univ, Fintype.card_prod, Fintype.card_fin]
    rw [← Nat.cast_sum, hsum]
    push_cast [Nat.cast_sub hn]
    ring


theorem energy_finds_its_people_grid (n : ℕ) (hn : 1 ≤ n) :
    (∃ S, S.card = n ∧ Percolates n S) ∧ ∀ S, Percolates n S → n ≤ S.card := by
  refine ⟨⟨diag n, card_diag n, diag_percolates n⟩, fun S hS => ?_⟩
  have h1 := perim_iterate_le n (n * n) S
  rw [show (spreadStep n)^[n * n] S = univ from hS, perim_univ n hn] at h1
  have h2 := perim_le n S
  have : (4 * n : ℤ) ≤ 4 * S.card := h1.trans h2
  omega

end WEWay.Grid
