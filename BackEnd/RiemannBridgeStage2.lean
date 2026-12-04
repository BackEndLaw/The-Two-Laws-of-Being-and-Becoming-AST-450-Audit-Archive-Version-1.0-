import Mathlib

/-!
# The zeros in the law's coordinates — Stage 2, Theorem 3

This file formalizes the supplied coordinate characterization. It proves
that, for a nonreal point, each listed *coordinate condition* is equivalent
to lying on `Re(s) = 1/2`.

It does not prove that every nontrivial zero of ζ lies on that line. The final
zero-set theorem is explicitly conditional on a predicate for nontrivial
zeros and the fact that such zeros are nonreal.

Convention: `P = a + b`, `Δ = a - b`, `λ = ab`, `A = ab/2`; hence
`P^2 = Δ^2 + 8*A`. In Pairing A, `b = 1-s` and `P=1`. In Pairing B,
`b = 1-conj(s)`. Whenever a share is compared by an inequality, its realness
is included explicitly in the proposition.
-/

noncomputable section

namespace BudgetLawStage2

/-- The area under the convention `A = ab/2`. -/
def area (a b : ℂ) : ℂ := a * b / 2

/-- The budget identity for arbitrary complex endpoints. -/
theorem budget_identity (a b : ℂ) :
    (a + b) ^ 2 = (a - b) ^ 2 + 8 * area a b := by
  dsimp [area]
  ring

/-- Pairing A has normalized whole `P = 1`. -/
theorem pairingA_budget (s : ℂ) :
    (1 : ℂ) ^ 2 = (2 * s - 1) ^ 2 + 8 * area s (1 - s) := by
  dsimp [area]
  ring

/-- Vertex form `s(1-s) = 1/4 - (s-1/2)^2`. -/
theorem vertex_form (s : ℂ) :
    s * (1 - s) = (1 / 4 : ℂ) - (s - 1 / 2) ^ 2 := by
  ring

/-! ## Coordinate quantities

For `s = σ + iγ`, these functions give the real and imaginary parts of the
Pairing A shares. In particular, a comparison such as `carriedRe > 1` is
paired with the condition `carriedIm = 0`.
-/

def deltaASquaredRe (σ γ : ℝ) : ℝ := (2 * σ - 1) ^ 2 - (2 * γ) ^ 2

def deltaASquaredIm (σ γ : ℝ) : ℝ := 8 * (σ - 1 / 2) * γ

def lambdaARe (σ γ : ℝ) : ℝ := σ * (1 - σ) + γ ^ 2

def lambdaAIm (σ γ : ℝ) : ℝ := γ * (1 - 2 * σ)

def carriedARe (σ γ : ℝ) : ℝ := 4 * lambdaARe σ γ

def carriedAIm (σ γ : ℝ) : ℝ := 4 * lambdaAIm σ γ

def deltaB (σ : ℝ) : ℝ := 2 * σ - 1

/-- The real parts of the Pairing A shares sum to the normalized whole. -/
theorem pairingA_real_parts_balance (σ γ : ℝ) :
    1 = deltaASquaredRe σ γ + carriedARe σ γ := by
  dsimp [deltaASquaredRe, carriedARe, lambdaARe]
  ring

/-- The imaginary parts of the Pairing A shares cancel. -/
theorem pairingA_imaginary_parts_cancel (σ γ : ℝ) :
    deltaASquaredIm σ γ + carriedAIm σ γ = 0 := by
  dsimp [deltaASquaredIm, carriedAIm, lambdaAIm]
  ring

/-- Pairing A's refused share is real exactly on the critical line,
    away from the real axis. -/
theorem deltaA_squared_real_iff_line (σ γ : ℝ) (hγ : γ ≠ 0) :
    deltaASquaredIm σ γ = 0 ↔ σ = 1 / 2 := by
  dsimp [deltaASquaredIm]
  constructor
  · intro h
    have hprod : (σ - 1 / 2) * γ = 0 := by nlinarith [h]
    rcases mul_eq_zero.mp hprod with hs | hg
    · linarith
    · exact (hγ hg).elim
  · intro hσ
    rw [hσ]
    ring

/-- Pairing A's carried share is real exactly on the critical line,
    away from the real axis. -/
theorem carriedA_real_iff_line (σ γ : ℝ) (hγ : γ ≠ 0) :
    carriedAIm σ γ = 0 ↔ σ = 1 / 2 := by
  dsimp [carriedAIm, lambdaAIm]
  constructor
  · intro h
    have hprod : γ * (1 - 2 * σ) = 0 := by nlinarith [h]
    rcases mul_eq_zero.mp hprod with hg | hs
    · exact (hγ hg).elim
    · linarith
  · intro hσ
    rw [hσ]
    ring

/-- On the line, the Pairing A refused share is real and negative.
    `deltaASquaredIm = 0` is included to mean *real* negative, not merely
    negative real part. -/
theorem refusedA_real_negative_iff_line (σ γ : ℝ) (hγ : γ ≠ 0) :
    (deltaASquaredIm σ γ = 0 ∧ deltaASquaredRe σ γ < 0) ↔
      σ = 1 / 2 := by
  constructor
  · rintro ⟨him, _hneg⟩
    exact (deltaA_squared_real_iff_line σ γ hγ).mp him
  · intro hσ
    subst σ
    constructor
    · dsimp [deltaASquaredIm]
      ring
    · have hsq : 0 < γ ^ 2 := sq_pos_of_ne_zero hγ
      dsimp [deltaASquaredRe]
      nlinarith [hsq]

/-- The carried share is real and exceeds the whole exactly on the line,
    for nonzero height. This encodes `8A > P^2 = 1` only when `8A` is real.
-/
theorem carriedA_real_gt_whole_iff_line (σ γ : ℝ) (hγ : γ ≠ 0) :
    (carriedAIm σ γ = 0 ∧ carriedARe σ γ > 1) ↔
      σ = 1 / 2 := by
  constructor
  · rintro ⟨him, _hgt⟩
    exact (carriedA_real_iff_line σ γ hγ).mp him
  · intro hσ
    subst σ
    constructor
    · dsimp [carriedAIm, lambdaAIm]
      ring
    · have hsq : 0 < γ ^ 2 := sq_pos_of_ne_zero hγ
      dsimp [carriedARe, lambdaARe]
      nlinarith [hsq]

/-- The conjugate-mirror fixed-point condition is exactly the critical line. -/
theorem conjugate_mirror_fixed_iff_line (σ : ℝ) :
    σ = 1 - σ ↔ σ = 1 / 2 := by
  constructor <;> intro h <;> linarith

/-- Pairing B is balanced exactly on the critical line. -/
theorem pairingB_balanced_iff_line (σ : ℝ) :
    deltaB σ = 0 ↔ σ = 1 / 2 := by
  dsimp [deltaB]
  constructor <;> intro h <;> linarith

/-- Theorem 3, algebraic core: all seven listed coordinate criteria are
    equivalent, at a point of nonzero imaginary part.

    Criterion 2 means `Δ_A^2` is real *and* negative. Criterion 4 includes
    realness before asserting the strict inequality `8A > P^2 = 1`.
    This theorem is a coordinate identity, not a proof of RH for ζ's zeros.
-/
theorem theorem3_coordinate_characterization (σ γ : ℝ) (hγ : γ ≠ 0) :
    (deltaASquaredIm σ γ = 0 ↔ σ = 1 / 2) ∧
    ((deltaASquaredIm σ γ = 0 ∧ deltaASquaredRe σ γ < 0) ↔ σ = 1 / 2) ∧
    (carriedAIm σ γ = 0 ↔ σ = 1 / 2) ∧
    ((carriedAIm σ γ = 0 ∧ carriedARe σ γ > 1) ↔ σ = 1 / 2) ∧
    ((σ = 1 - σ) ↔ σ = 1 / 2) ∧
    (deltaB σ = 0 ↔ σ = 1 / 2) ∧
    (σ = 1 / 2 ↔ σ = 1 / 2) := by
  exact ⟨deltaA_squared_real_iff_line σ γ hγ,
    refusedA_real_negative_iff_line σ γ hγ,
    carriedA_real_iff_line σ γ hγ,
    carriedA_real_gt_whole_iff_line σ γ hγ,
    conjugate_mirror_fixed_iff_line σ,
    pairingB_balanced_iff_line σ,
    Iff.rfl⟩

/-! ## Conditional application to a zero set

This states exactly what the coordinate theorem gives for a supplied
nontrivial-zero predicate. It assumes nonzero imaginary part; it does not
assert or prove any analytic property of ζ.
-/

theorem theorem3_at_each_nonreal_zero
    (IsNontrivialZero : ℂ → Prop)
    (hNonreal : ∀ s, IsNontrivialZero s → s.im ≠ 0) :
    ∀ s, IsNontrivialZero s →
      (deltaASquaredIm s.re s.im = 0 ↔ s.re = 1 / 2) ∧
      ((deltaASquaredIm s.re s.im = 0 ∧
          deltaASquaredRe s.re s.im < 0) ↔ s.re = 1 / 2) ∧
      (carriedAIm s.re s.im = 0 ↔ s.re = 1 / 2) ∧
      ((carriedAIm s.re s.im = 0 ∧ carriedARe s.re s.im > 1) ↔
          s.re = 1 / 2) ∧
      ((s.re = 1 - s.re) ↔ s.re = 1 / 2) ∧
      (deltaB s.re = 0 ↔ s.re = 1 / 2) ∧
      (s.re = 1 / 2 ↔ s.re = 1 / 2) := by
  intro s hs
  exact theorem3_coordinate_characterization s.re s.im (hNonreal s hs)

end BudgetLawStage2

end
