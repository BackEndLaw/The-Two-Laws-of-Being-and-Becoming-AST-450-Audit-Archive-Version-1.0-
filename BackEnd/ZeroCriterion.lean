import BackEnd.Coordinates

/-! Individual-point coordinate criteria. No universal zero statement or RH claim occurs here. -/

namespace BackEnd

structure NonrealPoint where
  σ : ℝ
  γ : ℝ
  hγ : γ ≠ 0

def NonrealPoint.value (ρ : NonrealPoint) : ℂ :=
  point ρ.σ ρ.γ

def IsRealComplex (z : ℂ) : Prop :=
  Complex.im z = 0

def OnCriticalLine (s : ℂ) : Prop :=
  Complex.re s = 1 / 2

theorem pairingA_sq_imag_eq_zero_iff {σ γ : ℝ} (hγ : γ ≠ 0) :
    Complex.im (pairDifference (pairingA (point σ γ)) ^ 2) = 0 ↔
      σ = 1 / 2 := by
  rw [pairingA_sq_imag_part]
  constructor
  · intro h
    have hfactor : (2 * σ - 1) * γ = 0 := by
      nlinarith [h]
    rcases mul_eq_zero.mp hfactor with hσ | hγ'
    · linarith
    · exact (hγ hγ').elim
  · intro hσ
    rw [hσ]
    ring

theorem pairingA_sq_isReal_iff {σ γ : ℝ} (hγ : γ ≠ 0) :
    IsRealComplex (pairDifference (pairingA (point σ γ)) ^ 2) ↔
      σ = 1 / 2 :=
  pairingA_sq_imag_eq_zero_iff hγ

theorem pairingA_carried_isReal_iff {σ γ : ℝ} (hγ : γ ≠ 0) :
    IsRealComplex (pairCarried (pairingA (point σ γ))) ↔
      σ = 1 / 2 := by
  rw [pairingA_carried_imag_part]
  constructor
  · intro h
    have hfactor : (2 * σ - 1) * γ = 0 := by
      nlinarith [h]
    rcases mul_eq_zero.mp hfactor with hσ | hγ'
    · linarith
    · exact (hγ hγ').elim
  · intro hσ
    rw [hσ]
    ring

theorem pairingB_balanced_iff (σ γ : ℝ) :
    pairDifference (pairingB (point σ γ)) = 0 ↔ σ = 1 / 2 := by
  rw [pairingB_difference_point]
  constructor
  · intro h
    have h' : (2 * σ - 1 : ℝ) = 0 := by
      exact_mod_cast h
    linarith
  · intro h
    rw [h]
    norm_num

theorem pairingA_refused_on_line (γ : ℝ) :
    pairDifference (pairingA (point (1 / 2) γ)) ^ 2 =
      (-4 * γ ^ 2 : ℂ) := by
  rw [pairingA_difference_point]
  apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im] <;> ring

theorem pairingA_carried_gt_one {γ : ℝ} (hγ : γ ≠ 0) :
    1 < 1 + 4 * γ ^ 2 := by
  have hsq : 0 < γ ^ 2 := sq_pos_of_ne_zero hγ
  nlinarith

theorem nonrealPoint_criticalCriterion (ρ : NonrealPoint) :
    IsRealComplex (pairDifference (pairingA (point ρ.σ ρ.γ)) ^ 2) ↔
      OnCriticalLine ρ.value := by
  rw [pairingA_sq_isReal_iff ρ.hγ]
  simp [OnCriticalLine, NonrealPoint.value, point]

end BackEnd
