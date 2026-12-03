import BackEnd.ZeroCriterion

/-!
# Arithmetic criterion interfaces

This module separates the algebraic coordinate results from the analytic inputs needed for a
universal zero-location conclusion. The structures below package external theorem data; they do
not prove Li's criterion, Weil's criterion, or the explicit-formula bridge.
-/

namespace BackEnd

/-- Every zero in the supplied set lies on the critical line. -/
def AllZerosOnCriticalLine (Zeros : Set ℂ) : Prop :=
  ∀ ρ ∈ Zeros, Complex.re ρ = (1 / 2 : ℝ)

/-- An abstract sequence of real Li entries. Its analytic construction is deliberately separate. -/
abbrev LiLedger := ℕ → ℝ

/-- Nonnegativity of every entry in an abstract Li ledger. -/
def LiPositive (L : LiLedger) : Prop :=
  ∀ n : ℕ, 0 ≤ L n

/-- External criterion data: the equivalence itself is supplied, not proved in this module. -/
structure LiCriterionData (Zeros : Set ℂ) where
  ledger : LiLedger
  rh_iff_positive : AllZerosOnCriticalLine Zeros ↔ LiPositive ledger

/-- Zero-side representation of an analytic ledger. -/
structure ZeroLedgerData where
  value : ℕ → ℝ

/-- Prime-side representation of an analytic ledger. -/
structure PrimeLedgerData where
  value : ℕ → ℝ

/-- External explicit-formula data identifying the two representations. -/
structure ExplicitFormulaData where
  zeroLedger : ZeroLedgerData
  primeLedger : PrimeLedgerData
  bridge : ∀ n : ℕ, zeroLedger.value n = primeLedger.value n

/-- Abstract test-function positivity, parameterized by the actual test space and form. -/
def WeilPositive (TestFunction : Type) (WeilForm : TestFunction → ℝ) : Prop :=
  ∀ f : TestFunction, 0 ≤ WeilForm f

/-- External Weil-criterion data. This structure records an equivalence as input data. -/
structure WeilCriterionData (Zeros : Set ℂ)
    (TestFunction : Type) (WeilForm : TestFunction → ℝ) where
  rh_iff_positive :
    AllZerosOnCriticalLine Zeros ↔ WeilPositive TestFunction WeilForm

/--
The coordinate theorem concerns an individual point. It does not provide the universal
zero-location property; that requires separate criterion/positivity input.
-/
theorem individual_coordinate_does_not_supply_universal_claim
    (Zeros : Set ℂ) :
    AllZerosOnCriticalLine Zeros ↔
      ∀ ρ ∈ Zeros, Complex.re ρ = (1 / 2 : ℝ) := Iff.rfl

end BackEnd
