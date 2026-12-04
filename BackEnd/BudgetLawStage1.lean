import Mathlib

/-!
# Budget Law — Stage 1

Elementary Lean scaffold for the contradiction/succession proof spine.
The definitions below express the budget and threshold grammar; they do not
assert that RH follows from it.
-/

namespace BudgetLawStage1

/-- Total capacity equals refused contradiction plus carried coherence. -/
def BudgetLaw (P Δ A : ℝ) : Prop :=
  P ^ 2 = Δ ^ 2 + 8 * A

/-- Tension is contradiction minus coherence. -/
def Tension (χ C : ℝ) : ℝ := χ - C

/-- Stability means that coherence is at least contradiction. -/
def Stable (χ C : ℝ) : Prop := C ≥ χ

/-- Collapse is triggered when tension passes the threshold. -/
def CollapseTriggered (χ C θ : ℝ) : Prop := θ < Tension χ C

/-- No contradiction/collapse transition is inferred solely from this budget fact. -/
theorem budget_carried_residual {P Δ A : ℝ}
    (h : BudgetLaw P Δ A) :
    8 * A = P ^ 2 - Δ ^ 2 := by
  dsimp [BudgetLaw] at h
  linarith

theorem contradiction_dominates_iff {P Δ A : ℝ}
    (h : BudgetLaw P Δ A) :
    Δ ^ 2 > 8 * A ↔ 2 * Δ ^ 2 > P ^ 2 := by
  dsimp [BudgetLaw] at h
  constructor <;> intro h' <;> nlinarith [h]

theorem critical_boundary_iff {P Δ A : ℝ}
    (h : BudgetLaw P Δ A) :
    Δ ^ 2 = 8 * A ↔ 2 * Δ ^ 2 = P ^ 2 := by
  dsimp [BudgetLaw] at h
  constructor <;> intro h' <;> nlinarith [h]

theorem stable_iff_nonpositive_tension (χ C : ℝ) :
    Stable χ C ↔ Tension χ C ≤ 0 := by
  dsimp [Stable, Tension]
  constructor <;> intro h <;> linarith

theorem collapse_is_strict_threshold_crossing (χ C θ : ℝ) :
    CollapseTriggered χ C θ ↔ θ < χ - C := by
  rfl

end BudgetLawStage1
