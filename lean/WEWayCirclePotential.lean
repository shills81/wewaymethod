/-
The WEWay Method is the original work of Michelle Farkas (Shills). Planned home: WE Way Labs.
The WE Way™ and WE > ME™ are trademarks; used here exactly as listed.

Expand the Circle when the two people's payoffs differ: a positive answer for every
two-person POTENTIAL game (open problem 1, issue #2).

A potential game is one where a single score Φ ("the potential") tracks every one-person
change: whenever one person changes only their own action, their ME payoff changes by
exactly as much as Φ does. The two people's payoffs can be very different. In 2x2 games
this is one equation (`potential_2x2_iff`): the two people have the same "interaction
term" u(0,0) − u(1,0) − u(0,1) + u(1,1). Every symmetric 2x2 game is a potential game, and
so are coordination games, congestion games and many games where the payoffs differ.

Results (actions can be any sets):

  * `we_game_is_potential`. Give both people WE weight α. The WE game is again a potential
    game, with potential Ψ_α = (1 − 2α)·Φ + α·(group total). At α = 0 it is Φ; at α = 1/2 it
    is half the group total (`we_potential_half`).
  * `exists_stable`. So in every finite potential game, a stable outcome exists at every
    WE weight α.
  * `expand_circle_potential`. **Expand the Circle helps the outcome the pair settles on.**
    Take the outcome that maximizes Ψ_α (the potential-maximizing outcome; it is always
    stable, `potMax_isWENash`). As α rises from 0 to 1/2, its group total never goes down.
    At α = 1/2 it is the group's best outcome.

What this does not say. The worst stable outcome can still get worse: the symmetric
counterexamples in `WEWayCircle.lean` are potential games. The potential-maximizing outcome
is the one that noisy learning picks out in potential games (Blume 1993, "The statistical
mechanics of strategic interaction"); that fact is cited background, not proved here. As
everywhere in this work, the theorems cover the model, not real behavior.

A computer search on 20,000 random 2x2 games (payoffs −4 to 4) found that about one in three
of the games where "the worst stable outcome never gets worse" fails do so only because
there is no stable outcome at all at the lower weight. That cannot happen in a potential
game (`exists_stable`).

Status: written 2026-12-01; compiles in Lean 4.33.1 with Mathlib (formal-conjectures), checked on the laptop 2026-12-01; no sorry; every theorem and lemma depends only on the standard axioms (propext, Classical.choice, Quot.sound), checked 2026-12-02.
-/
module

public import FormalConjecturesUtil

@[expose] public section

namespace WEWay.CirclePotential

variable {A B : Type*}

/-- WE payoff in a two-person game with action sets `A` and `B`; `u i x` is person `i`'s
ME payoff at the action pair `x` (same as `WEWay.CircleGeneral.W2`). -/
def W2 (α : ℝ) (u : Fin 2 → A × B → ℝ) (i : Fin 2) (x : A × B) : ℝ :=
  (1 - α) * u i x + α * u (if i = 0 then 1 else 0) x

def welfare (u : Fin 2 → A × B → ℝ) (x : A × B) : ℝ := u 0 x + u 1 x

/-- `x` is stable: neither person can raise their own WE payoff by changing only their own
action. -/
def IsWENash (α : ℝ) (u : Fin 2 → A × B → ℝ) (x : A × B) : Prop :=
  (∀ a : A, W2 α u 0 (a, x.2) ≤ W2 α u 0 x) ∧
  (∀ b : B, W2 α u 1 (x.1, b) ≤ W2 α u 1 x)

/-- `Φ` is a potential for the ME game `u`: each one-person change moves that person's ME
payoff by exactly as much as it moves `Φ`. -/
def IsPotential (u : Fin 2 → A × B → ℝ) (Φ : A × B → ℝ) : Prop :=
  (∀ (a a' : A) (b : B), u 0 (a', b) - u 0 (a, b) = Φ (a', b) - Φ (a, b)) ∧
  (∀ (a : A) (b b' : B), u 1 (a, b') - u 1 (a, b) = Φ (a, b') - Φ (a, b))

/-- The WE potential: `(1 − 2α)·Φ + α·(group total)`. -/
def wePot (α : ℝ) (u : Fin 2 → A × B → ℝ) (Φ : A × B → ℝ) (x : A × B) : ℝ :=
  (1 - 2 * α) * Φ x + α * welfare u x

lemma W2_zero (α : ℝ) (u : Fin 2 → A × B → ℝ) (x : A × B) :
    W2 α u 0 x = (1 - α) * u 0 x + α * u 1 x := by
  simp [W2]

lemma W2_one (α : ℝ) (u : Fin 2 → A × B → ℝ) (x : A × B) :
    W2 α u 1 x = (1 - α) * u 1 x + α * u 0 x := by
  simp [W2]

/-- **The WE game of a potential game is a potential game**, with potential
`(1 − 2α)·Φ + α·(group total)`. -/
@[category research solved, AMS 91]
theorem we_game_is_potential {u : Fin 2 → A × B → ℝ} {Φ : A × B → ℝ}
    (hΦ : IsPotential u Φ) (α : ℝ) :
    (∀ (a a' : A) (b : B),
      W2 α u 0 (a', b) - W2 α u 0 (a, b) = wePot α u Φ (a', b) - wePot α u Φ (a, b)) ∧
    (∀ (a : A) (b b' : B),
      W2 α u 1 (a, b') - W2 α u 1 (a, b) = wePot α u Φ (a, b') - wePot α u Φ (a, b)) := by
  constructor
  · intro a a' b
    rw [W2_zero, W2_zero]
    simp only [wePot, welfare]
    linear_combination (1 - 2 * α) * hΦ.1 a a' b
  · intro a b b'
    rw [W2_one, W2_one]
    simp only [wePot, welfare]
    linear_combination (1 - 2 * α) * hΦ.2 a b b'

/-- At 50/50 the WE potential is half the group total. -/
@[category research solved, AMS 91]
theorem we_potential_half (u : Fin 2 → A × B → ℝ) (Φ : A × B → ℝ) (x : A × B) :
    wePot (1 / 2) u Φ x = welfare u x / 2 := by
  unfold wePot
  ring

/-- At α = 0 the WE potential is the ME potential. -/
lemma we_potential_zero (u : Fin 2 → A × B → ℝ) (Φ : A × B → ℝ) (x : A × B) :
    wePot 0 u Φ x = Φ x := by
  unfold wePot
  ring

/-- The outcome that maximizes the WE potential is stable. -/
@[category research solved, AMS 91]
theorem potMax_isWENash {u : Fin 2 → A × B → ℝ} {Φ : A × B → ℝ}
    (hΦ : IsPotential u Φ) (α : ℝ) (a0 : A) (b0 : B)
    (hmax : ∀ y, wePot α u Φ y ≤ wePot α u Φ (a0, b0)) : IsWENash α u (a0, b0) := by
  constructor
  · intro a
    show W2 α u 0 (a, b0) ≤ W2 α u 0 (a0, b0)
    have h := (we_game_is_potential hΦ α).1 a a0 b0
    have hm := hmax (a, b0)
    linarith
  · intro b
    show W2 α u 1 (a0, b) ≤ W2 α u 1 (a0, b0)
    have h := (we_game_is_potential hΦ α).2 a0 b b0
    have hm := hmax (a0, b)
    linarith

/-- **A stable outcome always exists** in a finite potential game, at every WE weight. -/
@[category research solved, AMS 91]
theorem exists_stable [Fintype A] [Fintype B] [Nonempty A] [Nonempty B]
    {u : Fin 2 → A × B → ℝ} {Φ : A × B → ℝ} (hΦ : IsPotential u Φ) (α : ℝ) :
    ∃ x, IsWENash α u x := by
  obtain ⟨⟨a0, b0⟩, -, hx⟩ :=
    Finset.exists_max_image Finset.univ (wePot α u Φ) Finset.univ_nonempty
  exact ⟨(a0, b0), potMax_isWENash hΦ α a0 b0 (fun y => hx y (Finset.mem_univ y))⟩

/-- **Expand the Circle helps the outcome the pair settles on.** In a potential game, let
`x` maximize the WE potential at weight `α` and `y` maximize it at a higher weight `α'`,
with `0 ≤ α < α' ≤ 1/2`. Then the group total at `y` is at least the group total at `x`.
The payoffs of the two people may differ. -/
@[category research solved, AMS 91]
theorem expand_circle_potential (u : Fin 2 → A × B → ℝ) (Φ : A × B → ℝ)
    {α α' : ℝ} (hαα' : α < α') (hα' : α' ≤ 1 / 2) (x y : A × B)
    (hx : ∀ z, wePot α u Φ z ≤ wePot α u Φ x)
    (hy : ∀ z, wePot α' u Φ z ≤ wePot α' u Φ y) :
    welfare u x ≤ welfare u y := by
  have h1 := hx y
  have h2 := hy x
  simp only [wePot] at h1 h2
  have hA : 0 ≤ 1 - 2 * α' := by linarith
  have hB : 0 ≤ 1 - 2 * α := by linarith
  have e1 := mul_le_mul_of_nonneg_left h1 hA
  have e2 := mul_le_mul_of_nonneg_left h2 hB
  have key : (α' - α) * (welfare u x - welfare u y) ≤ 0 := by
    nlinarith [e1, e2]
  by_contra hcon
  push_neg at hcon
  have := mul_pos (sub_pos.mpr hαα') (sub_pos.mpr hcon)
  linarith

/-- At 50/50 the potential-maximizing outcome is the group's best outcome. -/
@[category research solved, AMS 91]
theorem potMax_half_is_best (u : Fin 2 → A × B → ℝ) (Φ : A × B → ℝ) (x : A × B)
    (hx : ∀ z, wePot (1 / 2) u Φ z ≤ wePot (1 / 2) u Φ x) (z : A × B) :
    welfare u z ≤ welfare u x := by
  have h := hx z
  rw [we_potential_half, we_potential_half] at h
  linarith

/-- The 2x2 test: the two people have the same interaction term. -/
def Cross (u : Fin 2 → Fin 2 × Fin 2 → ℝ) : Prop :=
  u 0 (0, 0) - u 0 (1, 0) - u 0 (0, 1) + u 0 (1, 1) =
    u 1 (0, 0) - u 1 (1, 0) - u 1 (0, 1) + u 1 (1, 1)

/-- The potential used for a 2x2 game that passes the test. -/
def pot2 (u : Fin 2 → Fin 2 × Fin 2 → ℝ) (x : Fin 2 × Fin 2) : ℝ :=
  u 0 x + if x.2 = 0 then 0 else (u 1 (0, 1) - u 1 (0, 0) - u 0 (0, 1) + u 0 (0, 0))

/-- **Which 2x2 games are potential games:** exactly those where the two people have the
same interaction term `u(0,0) − u(1,0) − u(0,1) + u(1,1)`. -/
@[category research solved, AMS 91]
theorem potential_2x2_iff (u : Fin 2 → Fin 2 × Fin 2 → ℝ) :
    (∃ Φ, IsPotential u Φ) ↔ Cross u := by
  constructor
  · rintro ⟨Φ, h0, h1⟩
    have e1 := h0 0 1 0
    have e2 := h0 0 1 1
    have e3 := h1 0 0 1
    have e4 := h1 1 0 1
    unfold Cross
    linarith
  · intro h
    unfold Cross at h
    refine ⟨pot2 u, ?_, ?_⟩
    · intro a a' b
      simp only [pot2]
      ring
    · intro a b b'
      fin_cases a <;> fin_cases b <;> fin_cases b' <;> simp [pot2] <;> linarith

end WEWay.CirclePotential
