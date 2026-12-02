/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
The WE Way™ and WE > ME™ are trademarks; used here exactly as listed.

WE spreading through a network (open problem 2, issue #5): first exact results.

Model. People sit on a graph. Each neighbor pair plays the giving game (the donation form of
the cooperate-or-betray game): giving costs the giver c and brings the other person b, with
0 ≤ c ≤ b. A person's score is their total ME payoff over all their neighbors. A WE person
(weight α ≥ 1/2) gives to every neighbor and a ME person (α = 0) gives to no one
(`we_gives`, `me_keeps`). People then change type only by copying a neighbor who scored
strictly more (`CopyStep`), for example by copying the best-scoring neighbor (`ImitateBest`,
the rule of Nowak and May, 1992).

Results:

  * `we_wins_neighbor_needs` (any graph). A WE person with k neighbors can outscore a ME
    neighbor only if b + c < (k − 1)(b − c), that is b·(k − 2) > c·k. So WE needs at least
    three neighbors, and the more neighbors, the closer b/c may come to 1.
  * `low_degree_no_spread` (cycles, paths: at most two neighbors each). WE never wins anyone
    over, in any number of rounds, for every b and c. At best WE holds its ground.
  * `me_takes_over_complete` (everyone is everyone's neighbor). If there is one ME person,
    everyone is ME after one round of copying the best. A WE person never outscores a ME
    person who shares the same circle (`same_circle_me_ahead`).
  * `star_takeover` (one hub, k others around it). If the hub is WE and m of the others are
    WE, everyone is WE after one round exactly when the hub's score beats a ME person's:
    b·(m − 1) > c·k. If b·(m − 1) < c·k, the hub turns ME (`star_collapse`), and a ME hub
    turns everyone ME in one round (`me_hub_wins`).

So under copy-the-better-scorer, WE spreads through a hub with a big enough WE circle and
cannot spread along a line or a ring. The theorems cover the model, not real behavior.

Status: written 2026-12-01; compiles in Lean 4.33.1 with Mathlib (formal-conjectures), checked on the laptop 2026-12-01; no sorry; every theorem and lemma depends only on the standard axioms (propext, Classical.choice, Quot.sound), checked 2026-12-02.
-/
module

public import FormalConjecturesUtil

@[expose] public section

open Finset

namespace WEWay.Network

/-- In one giving game, giving changes my WE payoff by `−(1 − α)·c + α·b`. With
`α ≥ 1/2` and `0 ≤ c ≤ b` that change is never negative: a WE person gives. -/
@[category research solved, AMS 91]
theorem we_gives (α b c : ℝ) (hα : 1 / 2 ≤ α) (hc : 0 ≤ c) (hcb : c ≤ b) :
    0 ≤ -(1 - α) * c + α * b := by
  have h := mul_le_mul_of_nonneg_right hα (by linarith : 0 ≤ b + c)
  linarith

/-- With `α = 0` giving changes my payoff by `−c`, so a ME person keeps when `c > 0`. -/
@[category research solved, AMS 91]
theorem me_keeps (b c : ℝ) (hc : 0 < c) : -(1 - 0) * c + 0 * b < 0 := by
  linarith

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- My ME payoff from one neighbor: I get `b` if they are WE (they give), and pay `c` if
I am WE (I give). `true` is WE, `false` is ME. -/
def pay (b c : ℝ) (me you : Bool) : ℝ := (if you = true then b else 0) - (if me = true then c else 0)

/-- My neighbors. -/
def nbrs (G : SimpleGraph V) [DecidableRel G.Adj] (v : V) : Finset V := univ.filter (G.Adj v)

/-- My score: my total ME payoff over all my neighbors. -/
noncomputable def score (G : SimpleGraph V) [DecidableRel G.Adj] (b c : ℝ) (s : V → Bool)
    (v : V) : ℝ :=
  ∑ w ∈ nbrs G v, pay b c (s v) (s w)

/-- One round where people change type only by copying a neighbor who scored strictly
more. -/
def CopyStep (G : SimpleGraph V) [DecidableRel G.Adj] (b c : ℝ) (s t : V → Bool) : Prop :=
  ∀ v, t v = s v ∨ ∃ w, G.Adj v w ∧ score G b c s v < score G b c s w ∧ t v = s w

/-- One round of copying the best: keep your type if no neighbor scored more; otherwise
copy a best-scoring neighbor. -/
def ImitateBest (G : SimpleGraph V) [DecidableRel G.Adj] (b c : ℝ) (s t : V → Bool) :
    Prop :=
  ∀ v, ((∀ w, G.Adj v w → score G b c s w ≤ score G b c s v) → t v = s v) ∧
    ((∃ w, G.Adj v w ∧ score G b c s v < score G b c s w) →
      ∃ w, G.Adj v w ∧ score G b c s v < score G b c s w ∧
        (∀ w', G.Adj v w' → score G b c s w' ≤ score G b c s w) ∧ t v = s w)

variable (G : SimpleGraph V) [DecidableRel G.Adj]

lemma mem_nbrs {v w : V} : w ∈ nbrs G v ↔ G.Adj v w := by
  simp [nbrs]

/-- Copying the best is one way of copying a better scorer. -/
lemma imitateBest_copyStep {b c : ℝ} {s t : V → Bool} (h : ImitateBest G b c s t) :
    CopyStep G b c s t := by
  intro v
  by_cases hb : ∃ w, G.Adj v w ∧ score G b c s v < score G b c s w
  · obtain ⟨w, hw, hlt, -, ht⟩ := (h v).2 hb
    exact Or.inr ⟨w, hw, hlt, ht⟩
  · push_neg at hb
    exact Or.inl ((h v).1 hb)

/-- A WE person's score is at most `(k − 1)(b − c) − c` when one of their `k` neighbors
is ME. -/
lemma score_we_le {b c : ℝ} (hb : 0 ≤ b) (hcb : c ≤ b) {s : V → Bool} {v w : V} (hvw : G.Adj v w)
    (hv : s v = true) (hw : s w = false) :
    score G b c s v + c ≤ (((nbrs G v).card : ℝ) - 1) * (b - c) := by
  have hmem : w ∈ nbrs G v := (mem_nbrs G).2 hvw
  unfold score
  rw [← Finset.add_sum_erase _ _ hmem]
  have hrest : ∑ x ∈ (nbrs G v).erase w, pay b c (s v) (s x) ≤
      ∑ x ∈ (nbrs G v).erase w, (b - c) := by
    apply Finset.sum_le_sum
    intro x _
    unfold pay
    rw [hv]
    cases s x <;> simp <;> linarith
  rw [Finset.sum_const, nsmul_eq_mul] at hrest
  have hcard : (((nbrs G v).erase w).card : ℝ) + 1 = ((nbrs G v).card : ℝ) := by
    exact_mod_cast Finset.card_erase_add_one hmem
  have hpw : pay b c (s v) (s w) = -c := by
    unfold pay
    rw [hv, hw]
    simp
  rw [hpw]
  have : (((nbrs G v).erase w).card : ℝ) = ((nbrs G v).card : ℝ) - 1 := by linarith
  rw [this] at hrest
  linarith

/-- A ME person with a WE neighbor scores at least `b`. -/
lemma score_me_ge {b c : ℝ} (hb : 0 ≤ b) {s : V → Bool} {v w : V} (hvw : G.Adj v w)
    (hv : s v = true) (hw : s w = false) : b ≤ score G b c s w := by
  have hmem : v ∈ nbrs G w := (mem_nbrs G).2 hvw.symm
  unfold score
  have hnn : ∀ x ∈ nbrs G w, 0 ≤ pay b c (s w) (s x) := by
    intro x _
    unfold pay
    rw [hw]
    cases s x <;> simp [hb]
  have h := Finset.single_le_sum hnn hmem
  have hpv : pay b c (s w) (s v) = b := by
    unfold pay
    rw [hv, hw]
    simp
  linarith

/-- **When can WE win a neighbor over?** If a WE person `v` with `k` neighbors scores more
than a ME neighbor `w`, then `b + c < (k − 1)(b − c)`. -/
@[category research solved, AMS 91]
theorem we_wins_neighbor_needs {b c : ℝ} (hb : 0 ≤ b) (hcb : c ≤ b) {s : V → Bool}
    {v w : V} (hvw : G.Adj v w) (hv : s v = true) (hw : s w = false)
    (hlt : score G b c s w < score G b c s v) :
    b + c < (((nbrs G v).card : ℝ) - 1) * (b - c) := by
  have h1 := score_we_le G hb hcb hvw hv hw
  have h2 := score_me_ge G (c := c) hb hvw hv hw
  linarith

/-- With at most two neighbors, a WE person never outscores a ME neighbor. -/
lemma no_we_win_low_degree {b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (hcb : c ≤ b)
    (hdeg : ∀ x, (nbrs G x).card ≤ 2) {s : V → Bool} {v w : V} (hvw : G.Adj v w)
    (hv : s v = true) (hw : s w = false) :
    ¬ score G b c s w < score G b c s v := by
  intro hlt
  have key := we_wins_neighbor_needs G hb hcb hvw hv hw hlt
  have hd2 : ((nbrs G v).card : ℝ) ≤ 2 := by exact_mod_cast hdeg v
  have hd1 : (1 : ℝ) ≤ ((nbrs G v).card : ℝ) := by
    have : 0 < (nbrs G v).card := Finset.card_pos.mpr ⟨w, (mem_nbrs G).2 hvw⟩
    exact_mod_cast this
  have e1 : 0 ≤ (((nbrs G v).card : ℝ) - 1) * c := mul_nonneg (by linarith) hc
  have e2 : (((nbrs G v).card : ℝ) - 1) * b ≤ 1 * b :=
    mul_le_mul_of_nonneg_right (by linarith) hb
  nlinarith

/-- **Rings and lines: WE never spreads.** If everyone has at most two neighbors, then in
one round of copying better scorers, nobody becomes WE who was not WE before. -/
@[category research solved, AMS 91]
theorem low_degree_step {b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (hcb : c ≤ b)
    (hdeg : ∀ x, (nbrs G x).card ≤ 2) {s t : V → Bool} (h : CopyStep G b c s t) (v : V)
    (hv : t v = true) : s v = true := by
  rcases h v with h1 | ⟨w, hvw, hlt, ht⟩
  · rw [← h1]; exact hv
  · by_contra hsv
    have hsv' : s v = false := by simpa using hsv
    have hsw : s w = true := by rw [← ht]; exact hv
    exact no_we_win_low_degree G hb hc hcb hdeg hvw.symm hsw hsv' hlt

/-- **Rings and lines, any number of rounds.** -/
@[category research solved, AMS 91]
theorem low_degree_no_spread {b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (hcb : c ≤ b)
    (hdeg : ∀ x, (nbrs G x).card ≤ 2) {s t : V → Bool}
    (h : Relation.ReflTransGen (CopyStep G b c) s t) (v : V) (hv : t v = true) :
    s v = true := by
  induction h with
  | refl => exact hv
  | tail _ hstep ih => exact ih (low_degree_step G hb hc hcb hdeg hstep v hv)

/-- **Same circle, ME ahead.** If WE person `v` and ME person `w` are neighbors and have the
same other neighbors, then `w` scores `b + c·k` more than `v`, where `k` is `v`'s number of
neighbors. -/
@[category research solved, AMS 91]
theorem same_circle_me_ahead {b c : ℝ} {s : V → Bool} {v w : V} (hvw : G.Adj v w)
    (hv : s v = true) (hw : s w = false)
    (hsame : (nbrs G v).erase w = (nbrs G w).erase v) :
    score G b c s w = score G b c s v + b + c * (nbrs G v).card := by
  have hmv : w ∈ nbrs G v := (mem_nbrs G).2 hvw
  have hmw : v ∈ nbrs G w := (mem_nbrs G).2 hvw.symm
  unfold score
  rw [← Finset.add_sum_erase _ _ hmv, ← Finset.add_sum_erase _ _ hmw, ← hsame]
  have hcard : (((nbrs G v).erase w).card : ℝ) + 1 = ((nbrs G v).card : ℝ) := by
    exact_mod_cast Finset.card_erase_add_one hmv
  have hsplit : ∑ x ∈ (nbrs G v).erase w, pay b c (s w) (s x) =
      ∑ x ∈ (nbrs G v).erase w, pay b c (s v) (s x) +
        ∑ x ∈ (nbrs G v).erase w, c := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro x _
    unfold pay
    rw [hv, hw]
    simp
  rw [hsplit, Finset.sum_const, nsmul_eq_mul]
  have p1 : pay b c (s w) (s v) = b := by unfold pay; rw [hv, hw]; simp
  have p2 : pay b c (s v) (s w) = -c := by unfold pay; rw [hv, hw]; simp
  rw [p1, p2]
  have : (((nbrs G v).erase w).card : ℝ) = ((nbrs G v).card : ℝ) - 1 := by linarith
  rw [this]
  ring

/-- In the complete graph any two people share the same other neighbors. -/
lemma complete_same_circle (v w : V) :
    (nbrs (⊤ : SimpleGraph V) v).erase w = (nbrs (⊤ : SimpleGraph V) w).erase v := by
  ext x
  simp only [nbrs, Finset.mem_erase, Finset.mem_filter, Finset.mem_univ, true_and,
    SimpleGraph.top_adj]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h2.symm, h1.symm⟩

/-- In the complete graph, every ME person outscores every WE person (when `b, c ≥ 0` and
`b + c > 0`). -/
lemma complete_me_ahead {b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (hbc : 0 < b + c)
    {s : V → Bool} {v w : V} (hv : s v = true) (hw : s w = false) :
    score (⊤ : SimpleGraph V) b c s v < score (⊤ : SimpleGraph V) b c s w := by
  have hne : v ≠ w := by intro h; rw [h] at hv; rw [hv] at hw; simp at hw
  have hvw : (⊤ : SimpleGraph V).Adj v w := by simpa using hne
  rw [same_circle_me_ahead (⊤ : SimpleGraph V) hvw hv hw (complete_same_circle v w)]
  have hk : (1 : ℝ) ≤ ((nbrs (⊤ : SimpleGraph V) v).card : ℝ) := by
    have : 0 < (nbrs (⊤ : SimpleGraph V) v).card :=
      Finset.card_pos.mpr ⟨w, (mem_nbrs (⊤ : SimpleGraph V)).2 hvw⟩
    exact_mod_cast this
  have : c ≤ c * ((nbrs (⊤ : SimpleGraph V) v).card : ℝ) := by
    nlinarith
  linarith

/-- **Everyone together: ME takes over.** In the complete graph, if at least one person is
ME, then after one round of copying the best, everyone is ME. -/
@[category research solved, AMS 91]
theorem me_takes_over_complete {b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (hbc : 0 < b + c)
    {s t : V → Bool} (h : ImitateBest (⊤ : SimpleGraph V) b c s t) {m : V}
    (hm : s m = false) (v : V) : t v = false := by
  -- whoever is copied must be ME
  have best_is_me : ∀ w, (⊤ : SimpleGraph V).Adj v w →
      score (⊤ : SimpleGraph V) b c s v < score (⊤ : SimpleGraph V) b c s w →
      (∀ w', (⊤ : SimpleGraph V).Adj v w' →
        score (⊤ : SimpleGraph V) b c s w' ≤ score (⊤ : SimpleGraph V) b c s w) →
      s w = false := by
    intro w _ hlt hmax
    by_contra hsw
    have hsw' : s w = true := by simpa using hsw
    by_cases hvm : v = m
    · -- v is ME, and a ME person outscores every WE person
      have hv' : s v = false := by rw [hvm]; exact hm
      have := complete_me_ahead hb hc hbc hsw' hv'
      linarith
    · have hadj : (⊤ : SimpleGraph V).Adj v m := by simpa using hvm
      have h1 := hmax m hadj
      have h2 := complete_me_ahead hb hc hbc hsw' hm
      linarith
  by_cases hbetter : ∃ w, (⊤ : SimpleGraph V).Adj v w ∧
      score (⊤ : SimpleGraph V) b c s v < score (⊤ : SimpleGraph V) b c s w
  · obtain ⟨w, hw, hlt, hmax, ht⟩ := (h v).2 hbetter
    rw [ht]
    exact best_is_me w hw hlt hmax
  · push_neg at hbetter
    rw [(h v).1 hbetter]
    by_contra hsv
    have hsv' : s v = true := by simpa using hsv
    have hne : v ≠ m := by intro h'; rw [h'] at hsv'; rw [hsv'] at hm; simp at hm
    have h1 := hbetter m (by simpa using hne)
    have h2 := complete_me_ahead hb hc hbc hsv' hm
    linarith

/-! ### The star: one hub and `k` people around it -/

/-- The star: `none` is the hub, `some i` are the `k` people around it. -/
def star (k : ℕ) : SimpleGraph (Option (Fin k)) :=
  SimpleGraph.fromRel (fun x y => x = none ∧ y ≠ none)

instance (k : ℕ) : DecidableRel (star k).Adj := fun x y =>
  decidable_of_iff (x ≠ y ∧ ((x = none ∧ y ≠ none) ∨ (y = none ∧ x ≠ none)))
    (by simp [star])

/-- Number of WE people around the hub. -/
def weCount {k : ℕ} (s : Option (Fin k) → Bool) : ℕ :=
  (univ.filter (fun i : Fin k => s (some i) = true)).card

lemma star_adj_leaf {k : ℕ} (i : Fin k) (w : Option (Fin k)) :
    (star k).Adj (some i) w ↔ w = none := by
  cases w <;> simp [star]

lemma star_adj_hub {k : ℕ} (w : Option (Fin k)) : (star k).Adj none w ↔ w ≠ none := by
  cases w <;> simp [star]

lemma nbrs_hub (k : ℕ) : nbrs (star k) none = univ.image some := by
  ext x
  rw [mem_nbrs, star_adj_hub]
  cases x <;> simp

lemma nbrs_leaf {k : ℕ} (i : Fin k) : nbrs (star k) (some i) = {none} := by
  ext x
  rw [mem_nbrs, star_adj_leaf]
  simp

lemma sum_ite_count {k : ℕ} (s : Option (Fin k) → Bool) (b : ℝ) :
    ∑ i : Fin k, (if s (some i) = true then b else 0) = b * (weCount s : ℝ) := by
  unfold weCount
  simp only [Finset.sum_ite, Finset.sum_const, Finset.sum_const_zero, add_zero, nsmul_eq_mul]
  ring

/-- The hub's score. -/
lemma score_hub {k : ℕ} (b c : ℝ) (s : Option (Fin k) → Bool) :
    score (star k) b c s none =
      b * (weCount s : ℝ) - (if s none = true then c else 0) * k := by
  unfold score
  rw [nbrs_hub, Finset.sum_image (fun _ _ _ _ h => Option.some_injective _ h)]
  unfold pay
  rw [Finset.sum_sub_distrib, sum_ite_count, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  ring

/-- A person around the hub: their score. -/
lemma score_leaf {k : ℕ} (b c : ℝ) (s : Option (Fin k) → Bool) (i : Fin k) :
    score (star k) b c s (some i) = pay b c (s (some i)) (s none) := by
  unfold score
  rw [nbrs_leaf, Finset.sum_singleton]

/-- **WE takes over the star** when the WE hub outscores a ME person:
`b·(m − 1) > c·k`, where `m` of the `k` people around the hub are WE. After one round of
copying the best, everyone is WE. -/
@[category research solved, AMS 91]
theorem star_takeover {k : ℕ} {b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c)
    {s t : Option (Fin k) → Bool} (hhub : s none = true)
    (hwin : c * k < b * ((weCount s : ℝ) - 1))
    (h : ImitateBest (star k) b c s t) (v : Option (Fin k)) : t v = true := by
  have hhubscore : b < score (star k) b c s none := by
    rw [score_hub, hhub, if_pos rfl]
    linarith
  have leaf_le : ∀ i : Fin k, score (star k) b c s (some i) ≤ b := by
    intro i
    rw [score_leaf, hhub]
    unfold pay
    cases s (some i) <;> simp <;> linarith
  cases v with
  | none =>
    rw [(h none).1 ?_, hhub]
    intro w hw
    cases w with
    | none => exact absurd rfl ((star_adj_hub none).1 hw)
    | some i => linarith [leaf_le i]
  | some i =>
    have hb' : ∃ w, (star k).Adj (some i) w ∧
        score (star k) b c s (some i) < score (star k) b c s w :=
      ⟨none, (star_adj_leaf i none).2 rfl, by linarith [leaf_le i]⟩
    obtain ⟨w, hw, -, -, ht⟩ := (h (some i)).2 hb'
    rw [(star_adj_leaf i w).1 hw] at ht
    rw [ht, hhub]

/-- **A ME hub wins the star.** If the hub is ME (and `c > 0`), everyone is ME after one
round of copying the best. -/
@[category research solved, AMS 91]
theorem me_hub_wins {k : ℕ} {b c : ℝ} (hb : 0 ≤ b) (hc : 0 < c)
    {s t : Option (Fin k) → Bool} (hhub : s none = false)
    (h : ImitateBest (star k) b c s t) (v : Option (Fin k)) : t v = false := by
  have hub_ge : 0 ≤ score (star k) b c s none := by
    rw [score_hub, hhub, if_neg Bool.false_ne_true, zero_mul, sub_zero]
    exact mul_nonneg hb (Nat.cast_nonneg _)
  have leaf_val : ∀ i : Fin k, score (star k) b c s (some i) =
      -(if s (some i) = true then c else 0) := by
    intro i
    rw [score_leaf, hhub]
    unfold pay
    simp
  cases v with
  | none =>
    rw [(h none).1 ?_, hhub]
    intro w hw
    cases w with
    | none => exact absurd rfl ((star_adj_hub none).1 hw)
    | some i =>
      rw [leaf_val i]
      split_ifs <;> linarith
  | some i =>
    by_cases hsi : s (some i) = true
    · have hb' : ∃ w, (star k).Adj (some i) w ∧
          score (star k) b c s (some i) < score (star k) b c s w := by
        refine ⟨none, (star_adj_leaf i none).2 rfl, ?_⟩
        rw [leaf_val i, if_pos hsi]
        linarith
      obtain ⟨w, hw, -, -, ht⟩ := (h (some i)).2 hb'
      rw [(star_adj_leaf i w).1 hw] at ht
      rw [ht, hhub]
    · have hsi' : s (some i) = false := by simpa using hsi
      rcases imitateBest_copyStep (star k) h (some i) with h1 | ⟨w, hw, -, ht⟩
      · rw [h1, hsi']
      · rw [(star_adj_leaf i w).1 hw] at ht
        rw [ht, hhub]

/-- **The star collapses** when the WE hub's circle is too small: if `b·(m − 1) < c·k`,
`c > 0` and someone around the hub is ME, the hub turns ME after one round of copying the
best. -/
@[category research solved, AMS 91]
theorem star_collapse {k : ℕ} {b c : ℝ} (hb : 0 ≤ b) (hc : 0 < c)
    {s t : Option (Fin k) → Bool} (hhub : s none = true)
    (hlose : b * ((weCount s : ℝ) - 1) < c * k) {j : Fin k} (hj : s (some j) = false)
    (h : ImitateBest (star k) b c s t) : t none = false := by
  have hhubscore : score (star k) b c s none < b := by
    rw [score_hub, hhub, if_pos rfl]
    linarith
  have leaf_me : ∀ i, s (some i) = false → score (star k) b c s (some i) = b := by
    intro i hi
    rw [score_leaf, hhub, hi]
    unfold pay
    simp
  have leaf_we : ∀ i, s (some i) = true → score (star k) b c s (some i) = b - c := by
    intro i hi
    rw [score_leaf, hhub, hi]
    unfold pay
    simp
  have hb' : ∃ w, (star k).Adj none w ∧
      score (star k) b c s none < score (star k) b c s w :=
    ⟨some j, (star_adj_hub _).2 (Option.some_ne_none j), by rw [leaf_me j hj]; exact hhubscore⟩
  obtain ⟨w, hw, -, hmax, ht⟩ := (h none).2 hb'
  rw [ht]
  cases w with
  | none => exact absurd rfl ((star_adj_hub none).1 hw)
  | some i =>
    by_contra hsi
    have hsi' : s (some i) = true := by simpa using hsi
    have h1 := hmax (some j) ((star_adj_hub _).2 (Option.some_ne_none j))
    rw [leaf_me j hj, leaf_we i hsi'] at h1
    linarith

/-- Everyone WE stays everyone WE under any copying rule. -/
@[category research solved, AMS 91]
theorem all_we_stays {b c : ℝ} {s t : V → Bool} (hall : ∀ v, s v = true)
    (h : CopyStep G b c s t) (v : V) : t v = true := by
  rcases h v with h1 | ⟨w, -, -, ht⟩
  · rw [h1, hall v]
  · rw [ht, hall w]

end WEWay.Network
