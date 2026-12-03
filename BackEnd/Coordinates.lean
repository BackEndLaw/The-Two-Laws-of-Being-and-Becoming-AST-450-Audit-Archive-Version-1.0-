import BackEnd.Pairings

/-! Coordinate formulas for the two pairings, with s = σ + iγ. -/

namespace BackEnd

open Complex

def point (σ γ : ℝ) : ℂ :=
  (σ : ℂ) + (γ : ℂ) * Complex.I

theorem pairingA_difference_point (σ γ : ℝ) :
    pairDifference (pairingA (point σ γ)) =
      (2 * σ - 1 : ℂ) + (2 * γ : ℂ) * Complex.I := by
  apply Complex.ext <;> simp [point, pairingA, pairDifference] <;> ring

theorem pairingB_difference_point (σ γ : ℝ) :
    pairDifference (pairingB (point σ γ)) = (2 * σ - 1 : ℂ) := by
  apply Complex.ext <;> simp [point, pairingB, pairDifference] <;> ring

theorem pairingA_sq_real_part (σ γ : ℝ) :
    Complex.re (pairDifference (pairingA (point σ γ)) ^ 2) =
      (2 * σ - 1) ^ 2 - 4 * γ ^ 2 := by
  rw [pairingA_difference_point]
  simp [Complex.mul_re, Complex.mul_im]
  ring

theorem pairingA_sq_imag_part (σ γ : ℝ) :
    Complex.im (pairDifference (pairingA (point σ γ)) ^ 2) =
      4 * (2 * σ - 1) * γ := by
  rw [pairingA_difference_point]
  simp [Complex.mul_re, Complex.mul_im]
  ring

theorem pairingA_carried_imag_part (σ γ : ℝ) :
    Complex.im (pairCarried (pairingA (point σ γ))) =
      -4 * (2 * σ - 1) * γ := by
  simp [point, pairingA, pairCarried, area, Complex.mul_re, Complex.mul_im]
  ring

theorem pairingA_carried_on_line (γ : ℝ) :
    pairCarried (pairingA (point (1 / 2) γ)) = (1 + 4 * γ ^ 2 : ℂ) := by
  apply Complex.ext <;>
    simp [point, pairingA, pairCarried, area, Complex.mul_re, Complex.mul_im] <;> ring

end BackEnd
