import Mathlib  

/-!
# The zeros in the law's coordinates — Stage 2, Theorem 3

This file formalizes the supplied coordinate characterization. It proves
that, for a nonreal point, each listed *coordinate condition* is equivalent
to lying on `Re(s) = 1/2`.

Historical status: the coordinate-characterization layer was previously checked
with Lean and an axiom report listing propext, Classical.choice, and Quot.sound.
The typed-transition additions below have not been compiled or axiom-checked.

Convention: `P = a + b`, `Δ = a - b`, `λ = ab`, `A = ab/2`; hence
`P^2 = Δ^2 + 8*A`. In Pairing A, `b = 1-s` and `P=1`. In Pairing B,
`b = 1-conj(s)`. Whenever a share is compared by an inequality, its realness
is included explicitly in the proposition.

The critical-line equation is a coordinate condition, not a resting state
or a jurisdiction. The intended interpretation is that identity is
processed at the line rather than resting there. The
coordinate theorems alone do not prove where such processing occurs.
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

/-! ## Application to a zero set

The coordinate theorem applies to a supplied nontrivial-zero predicate
whose points have nonzero imaginary part.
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

/-! ## Level 3: Instantiation Law (`G_inst`) and Critical-Line Deduction -/

/-- The instantiation law identifies the real successor with `ρ * (1 - ρ)`
    whenever the zero activates `Ginst`. -/
def InstantiationLaw (Ginst : ℂ → Prop) (Rα : ℂ → ℝ) : Prop :=
  ∀ ρ, Ginst ρ → (Rα ρ : ℂ) = ρ * (1 - ρ)

/-- If a nontrivial zero activates `Ginst`, the law supplies its real
    successor. -/
theorem instantiation_law
    (IsNontrivialZero Ginst : ℂ → Prop)
    (Rα : ℂ → ℝ)
    (hzero_to_inst : ∀ ρ, IsNontrivialZero ρ → Ginst ρ)
    (hlaw : InstantiationLaw Ginst Rα)
    {ρ : ℂ} (hzero : IsNontrivialZero ρ) :
    ∃ r : ℝ, ρ * (1 - ρ) = (r : ℂ) := by
  refine ⟨Rα ρ, ?_⟩
  exact (hlaw ρ (hzero_to_inst ρ hzero)).symm

/-- A real instantiation forces a nonreal point onto the critical line. -/
theorem critical_line_of_real_instantiation
    {ρ : ℂ} (hγ : ρ.im ≠ 0)
    (hreal : ∃ r : ℝ, ρ * (1 - ρ) = (r : ℂ)) :
    ρ.re = 1 / 2 := by
  obtain ⟨r, hr⟩ := hreal
  have him : (ρ * (1 - ρ)).im = 0 := by
    rw [hr]
    simp
  have hcalc : (ρ * (1 - ρ)).im = ρ.im * (1 - 2 * ρ.re) := by
    simp only [Complex.mul_im, Complex.one_re, Complex.one_im,
      Complex.sub_re, Complex.sub_im]
    ring
  have hprod : ρ.im * (1 - 2 * ρ.re) = 0 := by
    rw [hcalc] at him
    exact him
  rcases mul_eq_zero.mp hprod with hzero | hline
  · exact (hγ hzero).elim
  · linarith

/-- Combining activation, the instantiation law, and nonzero height gives
    the critical-line conclusion for each nontrivial zero. -/
theorem nontrivial_zero_on_critical_line
    (IsNontrivialZero Ginst : ℂ → Prop)
    (hNonreal : ∀ ρ, IsNontrivialZero ρ → ρ.im ≠ 0)
    (Rα : ℂ → ℝ)
    (hzero_to_inst : ∀ ρ, IsNontrivialZero ρ → Ginst ρ)
    (hlaw : InstantiationLaw Ginst Rα)
    {ρ : ℂ} (hzero : IsNontrivialZero ρ) :
    ρ.re = 1 / 2 :=
  critical_line_of_real_instantiation (hNonreal ρ hzero)
    (instantiation_law IsNontrivialZero Ginst Rα hzero_to_inst hlaw hzero)

/-- The displacement square follows from the real successor supplied by
    the instantiation law. -/
theorem delta_squared_from_instantiation
    (IsNontrivialZero Ginst : ℂ → Prop)
    (Rα : ℂ → ℝ)
    (hzero_to_inst : ∀ ρ, IsNontrivialZero ρ → Ginst ρ)
    (hlaw : InstantiationLaw Ginst Rα)
    (ρ : ℂ)
    (hzero : IsNontrivialZero ρ) :
    ∃ R_alpha : ℝ,
      (2 * ρ - 1) ^ 2 = 1 - 4 * (R_alpha : ℂ) := by
  obtain ⟨R_alpha, hR⟩ :=
    instantiation_law IsNontrivialZero Ginst Rα hzero_to_inst hlaw hzero
  refine ⟨R_alpha, ?_⟩
  calc
    (2 * ρ - 1) ^ 2 = 1 - 4 * (ρ * (1 - ρ)) := by ring
    _ = 1 - 4 * (R_alpha : ℂ) := by rw [hR]

end BudgetLawStage2

/-! ## Coordination law and instantiation bridge

The coordination law uses a real pre-collapse budget. Pairing A uses complex
coordinates.
-/

namespace CoordinationLaw

structure Law (System Regime : Type*) where
  P : System → ℝ
  Δ : System → ℝ
  A : System → ℝ
  belongs : System → Regime → Prop
  persists : System → Prop
  jointlyCoordinated : System → Prop
  contradiction : System → Prop
  coordinationFailing : System → Prop
  cannotCoordinate : System → Prop
  collapse : System → Prop
  crossesGate : System → Prop
  succession : System → Prop
  minimalGenerative : System → ℝ → Prop
  survives : System → ℝ → Prop
  coordinatesSuccessor : System → ℝ → Prop
  carried : System → ℝ → Prop
  coherent : System → ℝ → Prop
  hasRegime : ∀ s, ∃ j, belongs s j
  budget : ∀ s, P s ^ 2 = Δ s ^ 2 + 8 * A s
  persistenceRequiresCoordination : ∀ s, persists s → jointlyCoordinated s
  contradictionSignalsFailure : ∀ s, contradiction s → coordinationFailing s
  dominancePreventsCoordination : ∀ s, Δ s ^ 2 > 8 * A s → cannotCoordinate s
  failureOfCoordinationCausesCollapse : ∀ s, cannotCoordinate s → collapse s
  collapseForcesGateCrossing : ∀ s, collapse s → crossesGate s
  onlyCoherentCarried : ∀ s r, collapse s → carried s r → coherent s r
  successionRequiresRemainder : ∀ s, succession s →
    collapse s ∧ minimalGenerative s (P s) ∧ survives s (P s) ∧
      coordinatesSuccessor s (P s)

variable {System Regime : Type*}

theorem collapse_of_contradiction_dominance (law : Law System Regime)
    (s : System) (h : law.Δ s ^ 2 > 8 * law.A s) :
    law.collapse s :=
  law.failureOfCoordinationCausesCollapse s
    (law.dominancePreventsCoordination s h)

theorem gate_crossing_of_contradiction_dominance (law : Law System Regime)
    (s : System) (h : law.Δ s ^ 2 > 8 * law.A s) :
    law.crossesGate s :=
  law.collapseForcesGateCrossing s
    (collapse_of_contradiction_dominance law s h)

theorem dominance_iff_double_refused_exceeds_total (law : Law System Regime)
    (s : System) :
    law.Δ s ^ 2 > 8 * law.A s ↔ 2 * law.Δ s ^ 2 > law.P s ^ 2 := by
  have h := law.budget s
  constructor <;> intro hd <;> nlinarith

theorem equal_shares_are_half_the_total (law : Law System Regime)
    (s : System) (h : law.Δ s ^ 2 = 8 * law.A s) :
    law.Δ s ^ 2 = law.P s ^ 2 / 2 ∧
      8 * law.A s = law.P s ^ 2 / 2 := by
  have hb := law.budget s
  constructor <;> linarith

theorem successor_preserves_generating_P (law : Law System Regime)
    (s : System) (h : law.succession s) :
    law.collapse s ∧ law.minimalGenerative s (law.P s) ∧
      law.survives s (law.P s) ∧ law.coordinatesSuccessor s (law.P s) :=
  law.successionRequiresRemainder s h

end CoordinationLaw

namespace CoordinationInstantiationBridge

variable {System Regime : Type*}

/-- Compose the supplied zero-to-dominance, gate activation, and instantiation
    links. -/
theorem instantiation_from_gate
    (law : CoordinationLaw.Law System Regime)
    (IsNontrivialZero Ginst : ℂ → Prop)
    (zeroSystem : ℂ → System)
    (Rα : ℂ → ℝ)
    (zeroCausesDominance : ∀ ρ, IsNontrivialZero ρ →
      law.Δ (zeroSystem ρ) ^ 2 > 8 * law.A (zeroSystem ρ))
    (gateActivatesInstantiation : ∀ ρ, law.crossesGate (zeroSystem ρ) → Ginst ρ)
    (hlaw : BudgetLawStage2.InstantiationLaw Ginst Rα)
    {ρ : ℂ} (hzero : IsNontrivialZero ρ) :
    ∃ r : ℝ, ρ * (1 - ρ) = (r : ℂ) := by
  have hgate := CoordinationLaw.gate_crossing_of_contradiction_dominance law
    (zeroSystem ρ) (zeroCausesDominance ρ hzero)
  exact ⟨Rα ρ, (hlaw ρ (gateActivatesInstantiation ρ hgate)).symm⟩

/-- The critical-line deduction from the supplied coordination and
    instantiation links, for the supplied nonreal-zero predicate. -/
theorem zero_on_line_from_gate
    (law : CoordinationLaw.Law System Regime)
    (IsNontrivialZero Ginst : ℂ → Prop)
    (zeroSystem : ℂ → System)
    (zeroNonreal : ∀ ρ, IsNontrivialZero ρ → ρ.im ≠ 0)
    (Rα : ℂ → ℝ)
    (zeroCausesDominance : ∀ ρ, IsNontrivialZero ρ →
      law.Δ (zeroSystem ρ) ^ 2 > 8 * law.A (zeroSystem ρ))
    (gateActivatesInstantiation : ∀ ρ, law.crossesGate (zeroSystem ρ) → Ginst ρ)
    (hlaw : BudgetLawStage2.InstantiationLaw Ginst Rα)
    {ρ : ℂ} (hzero : IsNontrivialZero ρ) :
    ρ.re = 1 / 2 :=
  BudgetLawStage2.critical_line_of_real_instantiation (zeroNonreal ρ hzero)
    (instantiation_from_gate law IsNontrivialZero Ginst zeroSystem Rα
      zeroCausesDominance gateActivatesInstantiation hlaw hzero)

end CoordinationInstantiationBridge

/-! ## Specialization to the Riemann zeta function

The zero predicate below uses Mathlib's `riemannZeta` and includes nonzero
height.
-/

namespace BudgetLawZeta

def IsNonrealZetaZero (ρ : ℂ) : Prop :=
  riemannZeta ρ = 0 ∧ 0 < ρ.re ∧ ρ.re < 1 ∧ ρ.im ≠ 0

def realSuccessor (ρ : ℂ) : ℝ := (ρ * (1 - ρ)).re

/-- The Pairing A budget holds at every zeta zero, as it does at every point. -/
theorem zeta_pairingA_budget {ρ : ℂ} (_hzero : IsNonrealZetaZero ρ) :
    (1 : ℂ) ^ 2 = (2 * ρ - 1) ^ 2 + 8 * BudgetLawStage2.area ρ (1 - ρ) :=
  BudgetLawStage2.pairingA_budget ρ

/-- On the critical line the canonical real successor has the required value. -/
theorem realSuccessor_identifies_invariant {ρ : ℂ} (hline : ρ.re = 1 / 2) :
    (realSuccessor ρ : ℂ) = ρ * (1 - ρ) := by
  apply Complex.ext
  · simp [realSuccessor]
  · simp only [Complex.ofReal_im, Complex.mul_im, Complex.sub_re, Complex.sub_im,
      Complex.one_re, Complex.one_im]
    rw [hline]
    ring

/-- The proposed real instantiation at the actual nonreal zeta zeros is
    equivalent to their critical-line statement. -/
theorem zeta_instantiation_iff_critical_line :
    BudgetLawStage2.InstantiationLaw IsNonrealZetaZero realSuccessor ↔
      ∀ ρ, IsNonrealZetaZero ρ → ρ.re = 1 / 2 := by
  constructor
  · intro hlaw ρ hzero
    exact BudgetLawStage2.critical_line_of_real_instantiation hzero.2.2.2
      ⟨realSuccessor ρ, (hlaw ρ hzero).symm⟩
  · intro hline ρ hzero
    exact realSuccessor_identifies_invariant (hline ρ hzero)

/-- Specialization of the coordination chain to zeta zeros and the concrete
    system type `ℂ`. -/
theorem zeta_zero_on_line_from_gate
    (law : CoordinationLaw.Law ℂ Unit)
    (Ginst : ℂ → Prop)
    (Rα : ℂ → ℝ)
    (zeroCausesDominance : ∀ ρ, IsNonrealZetaZero ρ →
      law.Δ ρ ^ 2 > 8 * law.A ρ)
    (gateActivatesInstantiation : ∀ ρ, law.crossesGate ρ → Ginst ρ)
    (hlaw : BudgetLawStage2.InstantiationLaw Ginst Rα)
    {ρ : ℂ} (hzero : IsNonrealZetaZero ρ) :
    ρ.re = 1 / 2 :=
  CoordinationInstantiationBridge.zero_on_line_from_gate law
    IsNonrealZetaZero Ginst id (fun _ h => h.2.2.2) Rα
    zeroCausesDominance gateActivatesInstantiation hlaw hzero

end BudgetLawZeta

end

noncomputable section

namespace HolographicTriad

inductive FIRCRegime where
  | OTG
  | MCG
  | DRG

structure CarriedState where
  ρ : ℂ
  p : ℝ

structure MediatedState where
  ρ : ℂ
  p : ℝ
  invariant : ℂ

structure SuccessorState where
  ρ : ℂ
  pTilde : ℝ
  invariant : ℂ

structure StabilizedState where
  successor : SuccessorState
  invariant : ℂ
  invariant_eq_successor :
    invariant = successor.invariant

structure Node where
  regime : FIRCRegime
  stabilized : StabilizedState

structure LatticeState where
  nextProcess : CarriedState
  generation : Nat

structure Triad where
  CR : CarriedState → CarriedState
  Q : CarriedState → MediatedState
  B : MediatedState → SuccessorState

  Stabilize : FIRCRegime → SuccessorState → StabilizedState
  latticeFeedback : Node → LatticeState

  CR_involutive :
    ∀ x, CR (CR x) = x

  CR_reflects_rho :
    ∀ x, (CR x).ρ = 1 - x.ρ

  Q_preserves_rho :
    ∀ x, (Q x).ρ = (CR x).ρ

  Q_preserves_invariant :
    ∀ x, (Q x).invariant = x.ρ * (1 - x.ρ)

  B_preserves_rho :
    ∀ y, (B y).ρ = y.ρ

  B_translates_invariant :
    ∀ y, (B y).invariant = y.invariant

  Stabilize_preserves_invariant :
    ∀ regime y, (Stabilize regime y).invariant = y.invariant

  latticeFeedback_preserves_invariant :
    ∀ node,
      (latticeFeedback node).nextProcess.ρ *
          (1 - (latticeFeedback node).nextProcess.ρ)
        =
      node.stabilized.successor.invariant

  latticeFeedback_preserves_successor :
    ∀ node,
      (latticeFeedback node).nextProcess.p =
        node.stabilized.successor.pTilde

def T
    (H : Triad)
    (x : CarriedState) : SuccessorState :=
  H.B (H.Q (H.CR x))

def stabilized
    (H : Triad)
    (regime : FIRCRegime)
    (x : CarriedState) : StabilizedState :=
  H.Stabilize regime (T H x)

def node
    (H : Triad)
    (regime : FIRCRegime)
    (x : CarriedState) : Node :=
  ⟨regime, stabilized H regime x⟩

def nextLattice
    (H : Triad)
    (regime : FIRCRegime)
    (x : CarriedState) : LatticeState :=
  H.latticeFeedback (node H regime x)

def nextProcessState
    (H : Triad)
    (regime : FIRCRegime)
    (x : CarriedState) : CarriedState :=
  (nextLattice H regime x).nextProcess

theorem T_preserves_rho
    (H : Triad)
    (x : CarriedState) :
    (T H x).ρ = x.ρ := by
  calc
    (T H x).ρ = (H.Q (H.CR x)).ρ :=
      H.B_preserves_rho (H.Q (H.CR x))
    _ = (H.CR (H.CR x)).ρ :=
      H.Q_preserves_rho (H.CR x)
    _ = x.ρ := by rw [H.CR_involutive x]

theorem T_invariant
    (H : Triad)
    (x : CarriedState) :
    (T H x).invariant = x.ρ * (1 - x.ρ) := by
  calc
    (T H x).invariant
        = (H.Q (H.CR x)).invariant := by
            exact H.B_translates_invariant (H.Q (H.CR x))
    _   = (H.CR x).ρ * (1 - (H.CR x).ρ) := by
            exact H.Q_preserves_invariant (H.CR x)
    _   = (1 - x.ρ) * (1 - (1 - x.ρ)) := by
            rw [H.CR_reflects_rho x]
    _   = x.ρ * (1 - x.ρ) := by
            ring

theorem stabilized_invariant
    (H : Triad)
    (regime : FIRCRegime)
    (x : CarriedState) :
    (stabilized H regime x).invariant = x.ρ * (1 - x.ρ) := by
  calc
    (stabilized H regime x).invariant
        = (T H x).invariant := by
            exact H.Stabilize_preserves_invariant regime (T H x)
    _   = x.ρ * (1 - x.ρ) := by
            exact T_invariant H x

theorem stabilized_successor_invariant
    (H : Triad)
    (regime : FIRCRegime)
    (x : CarriedState) :
    (stabilized H regime x).successor.invariant
      = x.ρ * (1 - x.ρ) := by
  calc
    (stabilized H regime x).successor.invariant
        = (stabilized H regime x).invariant := by
            symm
            exact (stabilized H regime x).invariant_eq_successor
    _   = x.ρ * (1 - x.ρ) := by
            exact stabilized_invariant H regime x

end HolographicTriad

namespace EightStageZetaChain

abbrev NonrealStripZero := BudgetLawZeta.IsNonrealZetaZero

theorem nonrealStripZero_im_ne_zero {ρ : ℂ} (hzero : NonrealStripZero ρ) :
    ρ.im ≠ 0 :=
  hzero.2.2.2

theorem reflected_zero_of_strip_zero {ρ : ℂ} (hz : riemannZeta ρ = 0)
    (hpos : 0 < ρ.re) (hlt : ρ.re < 1) :
    riemannZeta (1 - ρ) = 0 := by
  have hnotneg : ∀ n : ℕ, ρ ≠ -(n : ℂ) := by
    intro n h
    have hre := congrArg Complex.re h
    simp only [Complex.neg_re, Complex.natCast_re] at hre
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  have hnotone : ρ ≠ 1 := by
    intro h
    have hre := congrArg Complex.re h
    simp only [Complex.one_re] at hre
    linarith
  rw [riemannZeta_one_sub hnotneg hnotone, hz, mul_zero]

theorem strip_zeros_on_line_of_right_zero_free
    (rightZeroFree : ∀ s : ℂ, 1 / 2 < s.re → s ≠ 1 → riemannZeta s ≠ 0)
    {ρ : ℂ} (hz : riemannZeta ρ = 0) (hpos : 0 < ρ.re) (hlt : ρ.re < 1) :
    ρ.re = 1 / 2 := by
  rcases lt_trichotomy ρ.re (1 / 2 : ℝ) with hleft | heq | hright
  · have hreflectedRight : 1 / 2 < (1 - ρ).re := by
      simp only [Complex.sub_re, Complex.one_re]
      linarith
    have hreflectedNotOne : 1 - ρ ≠ 1 := by
      intro h
      have hre := congrArg Complex.re h
      simp only [Complex.sub_re, Complex.one_re] at hre
      linarith
    exact (rightZeroFree (1 - ρ) hreflectedRight hreflectedNotOne
      (reflected_zero_of_strip_zero hz hpos hlt)).elim
  · exact heq
  · have hnotone : ρ ≠ 1 := by
      intro h
      have hre := congrArg Complex.re h
      simp only [Complex.one_re] at hre
      linarith
    exact (rightZeroFree ρ hright hnotone hz).elim

inductive CollapseOutcome where
  | debris
  | successor
deriving DecidableEq, Repr

structure Process where
  P : ℂ → ℝ
  Δ : ℂ → ℝ
  A : ℂ → ℝ
  contradiction : ℂ → Prop
  collapse : ℂ → Prop
  minimalGenerative : ℂ → ℝ → Prop
  survivesCollapse : ℂ → ℝ → Prop
  succession : ℂ → ℝ → Prop
  collapseOutcome : ℂ → ℝ → CollapseOutcome
  admissibility : ℂ → ℝ → ℕ
  firstGate : ℂ → ℝ → Prop
  instantiationBridge : ℂ → ℝ → Prop
  secondBoundary : ℂ → ℝ → Prop
  continuityEngine : ℂ → ℝ → Prop
  /-- Legacy proposition-level exit, not the typed successor survival and re-entry law. -/
  exit : ℂ → ℝ → Prop
  budget : ∀ ρ, P ρ ^ 2 = Δ ρ ^ 2 + 8 * A ρ
  zeroCausesDominance : ∀ ρ, NonrealStripZero ρ → Δ ρ ^ 2 > 8 * A ρ
  dominanceSignalsContradiction : ∀ ρ, Δ ρ ^ 2 > 8 * A ρ → contradiction ρ
  contradictionToCollapse : ∀ ρ, contradiction ρ → collapse ρ
  collapseToMinimalSeed : ∀ ρ, collapse ρ → minimalGenerative ρ (P ρ)
  successionRequiresSurvivingRemainder :
    ∀ ρ p, succession ρ p → survivesCollapse ρ p
  collapseOutcomeSuccessorIffSurvives :
    ∀ ρ p, collapse ρ →
      (collapseOutcome ρ p = CollapseOutcome.successor ↔ survivesCollapse ρ p)
  seedToAdmissibility : ∀ ρ p,
    minimalGenerative ρ p → admissibility ρ p = 1
  admissibleToFirstGate : ∀ ρ p, admissibility ρ p = 1 → firstGate ρ p
  firstGateToBridge : ∀ ρ p, firstGate ρ p → instantiationBridge ρ p
  bridgeToSecondBoundary : ∀ ρ p, instantiationBridge ρ p → secondBoundary ρ p
  secondBoundaryToEngine : ∀ ρ p, secondBoundary ρ p → continuityEngine ρ p
  engineToExit : ∀ ρ p, continuityEngine ρ p → exit ρ p
  exitRealizesInvariant : ∀ ρ p, exit ρ p → ∃ r : ℝ, (r : ℂ) = ρ * (1 - ρ)

theorem collapse_without_surviving_remainder_is_debris
    (process : Process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hnotSurviving : ¬ process.survivesCollapse ρ p) :
    process.collapseOutcome ρ p = CollapseOutcome.debris := by
  cases hOutcome : process.collapseOutcome ρ p with
  | debris => rfl
  | successor =>
      have hsurvives : process.survivesCollapse ρ p :=
        (process.collapseOutcomeSuccessorIffSurvives ρ p hcollapse).mp hOutcome
      exact (hnotSurviving hsurvives).elim

theorem no_succession_without_surviving_remainder
    (process : Process)
    {ρ : ℂ} {p : ℝ}
    (hnotSurviving : ¬ process.survivesCollapse ρ p) :
    ¬ process.succession ρ p := by
  intro hsuccession
  exact hnotSurviving (process.successionRequiresSurvivingRemainder ρ p hsuccession)

/-- The two jurisdictions, separate from the critical-line coordinate condition. -/
inductive Jurisdiction where
  | first
  | forbidden
deriving DecidableEq, Repr

/-- Pre-existing data supplied to the construction hub. -/
structure ConstructionSeed where
  mass : ℝ
  charge : ℝ
  angular : ℝ
  invariant : ℂ

/-- A pre-existing seed whose jurisdiction is subject to transition laws. -/
structure RemainderState where
  ρ : ℂ
  p : ℝ
  sourceP : ℝ
  jurisdiction : Jurisdiction
  isRemainder : p = sourceP

/-- The state at the second boundary, before the continuity engine acts.
Its forbidden tag is not a statement that the identity is at rest. -/
structure BoundaryState where
  ρ : ℂ
  p : ℝ
  sourceP : ℝ
  boundaryInvariant : ℂ
  jurisdiction : Jurisdiction
  jurisdiction_is_forbidden : jurisdiction = Jurisdiction.forbidden
  preserves_source : p = sourceP

/-- A carrier constructed in processing, before survival and exit. -/
structure ManufacturedCarrier where
  ρ : ℂ
  pTilde : ℝ
  invariant : ℂ
  jurisdiction : Jurisdiction
  jurisdiction_is_processing : jurisdiction = Jurisdiction.forbidden

abbrev ManufacturedSuccessor := ManufacturedCarrier

/-- A successor established in state space after successful exit. -/
structure EstablishedCarrier where
  ρ : ℂ
  p : ℝ
  invariant : ℂ
  jurisdiction : Jurisdiction
  jurisdiction_is_established : jurisdiction = Jurisdiction.first

/-- Instantiation of an activated complex pattern as a real value. -/
def PatternInstantiationLaw (Ginst : ℂ → Prop) (Rα : ℂ → ℝ) : Prop :=
  ∀ z, Ginst z → (Rα z : ℂ) = z

/-- Typed transition data connecting the proposition-level Process to
the holographic Triad. -/
structure TypedTransition (process : Process) where
  triad : HolographicTriad.Triad
  regime : HolographicTriad.FIRCRegime
  construct_initial_carrier : ConstructionSeed → ManufacturedCarrier
  initial_carrier_preserves_invariant :
    ∀ seed, (construct_initial_carrier seed).invariant = seed.invariant
  initial_carrier_has_process_seed :
    ∀ seed, (construct_initial_carrier seed).pTilde =
      process.P (construct_initial_carrier seed).ρ
  initial_carrier_survives_exit : ManufacturedCarrier → Prop
  exit_initial_carrier :
    ∀ carrier : ManufacturedCarrier,
      initial_carrier_survives_exit carrier → EstablishedCarrier
  initial_exit_preserves_carrier :
    ∀ (carrier : ManufacturedCarrier)
      (hsurvival : initial_carrier_survives_exit carrier),
      (exit_initial_carrier carrier hsurvival).ρ = carrier.ρ ∧
      (exit_initial_carrier carrier hsurvival).p = carrier.pTilde ∧
      (exit_initial_carrier carrier hsurvival).invariant = carrier.invariant
  /-- Collapse is eventual, rather than simultaneous with establishment. -/
  collapse_at : EstablishedCarrier → ℕ → Prop
  established_identity_eventually_collapses :
    ∀ carrier : EstablishedCarrier,
      ∃ lifetime, collapse_at carrier (Nat.succ lifetime)
  collapse_at_implies_process_collapse :
    ∀ (carrier : EstablishedCarrier) (generation : ℕ),
      collapse_at carrier generation → process.collapse carrier.ρ
  gate_is_open : ℂ → Prop
  open_gate_after_collapse : ∀ {ρ}, process.collapse ρ → gate_is_open ρ
  remainder : ∀ (_ρ : ℂ) (_p : ℝ), RemainderState
  remainder_preserves_seed :
    ∀ (ρ : ℂ) (p : ℝ),
      (remainder ρ p).ρ = ρ ∧ (remainder ρ p).p = p
  /-- The assumed jurisdiction of the pre-existing remainder after collapse. -/
  remainder_enters_second_jurisdiction :
    ∀ {ρ : ℂ} {p : ℝ}
      (_hcollapse : process.collapse ρ)
      (_hgate : gate_is_open ρ)
      (_hbridge : process.instantiationBridge ρ p),
      (remainder ρ p).jurisdiction = Jurisdiction.forbidden
  remainder_has_source :
    ∀ (ρ : ℂ) (p : ℝ)
      (_hcollapse : process.collapse ρ)
      (_hminimal : process.minimalGenerative ρ p),
      (remainder ρ p).sourceP = process.P ρ
  remainder_to_boundary :
    ∀ (ρ : ℂ) (p : ℝ)
      (_hcollapse : process.collapse ρ)
      (_hminimal : process.minimalGenerative ρ p),
      BoundaryState
  boundary_preserves_remainder :
    ∀ (ρ : ℂ) (p : ℝ)
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p),
      (remainder_to_boundary ρ p hcollapse hminimal).p = (remainder ρ p).p
  boundary_to_carried :
    ∀ (ρ : ℂ) (p : ℝ)
      (_hcollapse : process.collapse ρ)
      (_hminimal : process.minimalGenerative ρ p),
      HolographicTriad.CarriedState
  carried_has_original_rho :
    ∀ (ρ : ℂ) (p : ℝ)
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p),
      (boundary_to_carried ρ p hcollapse hminimal).ρ = ρ
  carried_has_boundary_seed :
    ∀ (ρ : ℂ) (p : ℝ)
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p),
      (boundary_to_carried ρ p hcollapse hminimal).p =
        (remainder_to_boundary ρ p hcollapse hminimal).p
  holographic_successor :
    ∀ (ρ : ℂ) (p : ℝ)
      (_hcollapse : process.collapse ρ)
      (_hminimal : process.minimalGenerative ρ p),
      HolographicTriad.SuccessorState
  holographic_successor_is_triad_output :
    ∀ (ρ : ℂ) (p : ℝ)
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p),
      holographic_successor ρ p hcollapse hminimal =
        HolographicTriad.T triad (boundary_to_carried ρ p hcollapse hminimal)
  /-- Construction consumes the holographic output as well as the engine law. -/
  manufacture_successor_from_remainder :
    ∀ {ρ : ℂ} {p : ℝ}
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p),
      (remainder ρ p).jurisdiction = Jurisdiction.forbidden →
      process.instantiationBridge ρ p →
      process.continuityEngine ρ p →
      (processed : HolographicTriad.SuccessorState) →
      processed = holographic_successor ρ p hcollapse hminimal →
      ManufacturedSuccessor
  manufactured_successor_preserves_original_zero :
    ∀ {ρ : ℂ} {p : ℝ}
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p)
      (hsecond : (remainder ρ p).jurisdiction = Jurisdiction.forbidden)
      (hbridge : process.instantiationBridge ρ p)
      (hengine : process.continuityEngine ρ p)
      (processed : HolographicTriad.SuccessorState)
      (hprocessed : processed = holographic_successor ρ p hcollapse hminimal),
      (manufacture_successor_from_remainder hcollapse hminimal
        hsecond hbridge hengine processed hprocessed).ρ = ρ
  holographicPattern :
    ∀ (ρ : ℂ) (p : ℝ)
      (_hcollapse : process.collapse ρ)
      (_hminimal : process.minimalGenerative ρ p),
      ℂ
  holographicPattern_is_output :
    ∀ (ρ : ℂ) (p : ℝ)
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p),
      holographicPattern ρ p hcollapse hminimal =
        (holographic_successor ρ p hcollapse hminimal).invariant
  holographic_successor_preserves_original_zero :
    ∀ (ρ : ℂ) (p : ℝ)
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p),
      (holographic_successor ρ p hcollapse hminimal).ρ = ρ
  manufactured_successor_preserves_holographic_invariant :
    ∀ {ρ : ℂ} {p : ℝ}
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p)
      (hsecond : (remainder ρ p).jurisdiction = Jurisdiction.forbidden)
      (hbridge : process.instantiationBridge ρ p)
      (hengine : process.continuityEngine ρ p)
      (processed : HolographicTriad.SuccessorState)
      (hprocessed : processed = holographic_successor ρ p hcollapse hminimal),
      (manufacture_successor_from_remainder hcollapse hminimal
        hsecond hbridge hengine processed hprocessed).invariant =
        (holographic_successor ρ p hcollapse hminimal).invariant
  successor_survives_exit : ManufacturedSuccessor → Prop
  exit_successor_to_state_space :
    ∀ (successor : ManufacturedSuccessor),
      successor_survives_exit successor → EstablishedCarrier
  exit_preserves_successor :
    ∀ (successor : ManufacturedSuccessor)
      (hsurvival : successor_survives_exit successor),
      (exit_successor_to_state_space successor hsurvival).ρ = successor.ρ ∧
      (exit_successor_to_state_space successor hsurvival).p = successor.pTilde ∧
      (exit_successor_to_state_space successor hsurvival).invariant = successor.invariant
  exit_realizes_successor_invariant :
    ∀ (successor : ManufacturedSuccessor)
      (hsurvival : successor_survives_exit successor),
      ∃ r : ℝ,
        (r : ℂ) = (exit_successor_to_state_space successor hsurvival).invariant
  Ginst : ℂ → Prop
  Rα : ℂ → ℝ
  instantiationLaw : PatternInstantiationLaw Ginst Rα
  bridgeActivatesInstantiation :
    ∀ (ρ : ℂ) (p : ℝ)
      (hcollapse : process.collapse ρ)
      (hminimal : process.minimalGenerative ρ p),
      process.instantiationBridge ρ p →
      Ginst (holographicPattern ρ p hcollapse hminimal)
  /-- Spent-key irreversibility: once a seed `p` is spent in collapse and enters
    the forbidden processing jurisdiction, it cannot revert to its unspent pre-collapse state. -/
  key_spent : ℂ → ℝ → Prop
  collapse_spends_key :
    ∀ {ρ : ℂ} {p : ℝ},
      process.collapse ρ → process.minimalGenerative ρ p → key_spent ρ p
  spent_key_irreversible :
    ∀ {ρ : ℂ} {p : ℝ},
      key_spent ρ p →
      (remainder ρ p).jurisdiction = Jurisdiction.forbidden →
      ¬ ((remainder ρ p).jurisdiction = Jurisdiction.first)
theorem established_carrier_eventually_collapses
    (process : Process) (transition : TypedTransition process)
    (carrier : EstablishedCarrier) :
    ∃ generation,
      transition.collapse_at carrier (Nat.succ generation) ∧
        process.collapse carrier.ρ := by
  obtain ⟨lifetime, hcollapse⟩ :=
    transition.established_identity_eventually_collapses carrier
  exact ⟨lifetime, hcollapse,
    transition.collapse_at_implies_process_collapse
      carrier (Nat.succ lifetime) hcollapse⟩

theorem remainder_preserves_process_seed
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p) :
    (transition.remainder ρ p).p = process.P ρ := by
  calc
    (transition.remainder ρ p).p = (transition.remainder ρ p).sourceP :=
      (transition.remainder ρ p).isRemainder
    _ = process.P ρ :=
      transition.remainder_has_source ρ p hcollapse hminimal

theorem boundary_preserves_remainder_source
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p) :
    (transition.remainder_to_boundary ρ p hcollapse hminimal).sourceP =
      (transition.remainder ρ p).sourceP := by
  calc
    (transition.remainder_to_boundary ρ p hcollapse hminimal).sourceP =
        (transition.remainder_to_boundary ρ p hcollapse hminimal).p :=
      (transition.remainder_to_boundary ρ p hcollapse hminimal).preserves_source.symm
    _ = (transition.remainder ρ p).p :=
      transition.boundary_preserves_remainder ρ p hcollapse hminimal
    _ = (transition.remainder ρ p).sourceP :=
      (transition.remainder ρ p).isRemainder

theorem boundary_preserves_process_seed
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p) :
    (transition.remainder_to_boundary ρ p hcollapse hminimal).sourceP = process.P ρ := by
  calc
    (transition.remainder_to_boundary ρ p hcollapse hminimal).sourceP =
        (transition.remainder ρ p).sourceP :=
      boundary_preserves_remainder_source process transition hcollapse hminimal
    _ = process.P ρ :=
      transition.remainder_has_source ρ p hcollapse hminimal

/-- The first carrier is established only after its constructed form survives exit. -/
def initial_established_carrier
    (process : Process) (transition : TypedTransition process)
    (seed : ConstructionSeed)
    (hsurvival : transition.initial_carrier_survives_exit
      (transition.construct_initial_carrier seed)) : EstablishedCarrier :=
  transition.exit_initial_carrier (transition.construct_initial_carrier seed) hsurvival

theorem initial_established_preserves_seed
    (process : Process) (transition : TypedTransition process)
    (seed : ConstructionSeed)
    (hsurvival : transition.initial_carrier_survives_exit
      (transition.construct_initial_carrier seed)) :
    (initial_established_carrier process transition seed hsurvival).p =
      process.P (initial_established_carrier process transition seed hsurvival).ρ ∧
    (initial_established_carrier process transition seed hsurvival).invariant =
      seed.invariant := by
  have hpreserved :=
    transition.initial_exit_preserves_carrier
      (transition.construct_initial_carrier seed) hsurvival
  dsimp only [initial_established_carrier]
  constructor
  · rw [hpreserved.2.1, hpreserved.1]
    exact transition.initial_carrier_has_process_seed seed
  · exact hpreserved.2.2.trans (transition.initial_carrier_preserves_invariant seed)

theorem collapse_activates_remainder_transition
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hbridge : process.instantiationBridge ρ p) :
    ∃ remainder : RemainderState,
      remainder = transition.remainder ρ p ∧
      remainder.ρ = ρ ∧ remainder.p = p ∧
      remainder.jurisdiction = Jurisdiction.forbidden := by
  exact ⟨transition.remainder ρ p, rfl,
    (transition.remainder_preserves_seed ρ p).1,
    (transition.remainder_preserves_seed ρ p).2,
    transition.remainder_enters_second_jurisdiction hcollapse
      (transition.open_gate_after_collapse hcollapse) hbridge⟩

theorem remainder_forces_processing
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p) :
    ∃ successor : ManufacturedSuccessor,
      successor.ρ = ρ ∧ successor.jurisdiction = Jurisdiction.forbidden := by
  have hadmissible := process.seedToAdmissibility ρ p hminimal
  have hfirst := process.admissibleToFirstGate ρ p hadmissible
  have hbridge := process.firstGateToBridge ρ p hfirst
  have hsecond :=
    transition.remainder_enters_second_jurisdiction hcollapse
      (transition.open_gate_after_collapse hcollapse) hbridge
  have hboundary := process.bridgeToSecondBoundary ρ p hbridge
  have hengine := process.secondBoundaryToEngine ρ p hboundary
  let successor :=
    transition.manufacture_successor_from_remainder
      hcollapse hminimal hsecond hbridge hengine
      (transition.holographic_successor ρ p hcollapse hminimal) rfl
  exact ⟨successor,
    transition.manufactured_successor_preserves_original_zero
      hcollapse hminimal hsecond hbridge hengine
      (transition.holographic_successor ρ p hcollapse hminimal) rfl,
    successor.jurisdiction_is_processing⟩

theorem holographic_output_original_pattern
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p) :
    (transition.holographic_successor ρ p hcollapse hminimal).invariant =
      ρ * (1 - ρ) := by
  rw [transition.holographic_successor_is_triad_output ρ p hcollapse hminimal]
  calc
    (HolographicTriad.T transition.triad
      (transition.boundary_to_carried ρ p hcollapse hminimal)).invariant =
      (transition.boundary_to_carried ρ p hcollapse hminimal).ρ *
        (1 - (transition.boundary_to_carried ρ p hcollapse hminimal).ρ) :=
      HolographicTriad.T_invariant transition.triad
        (transition.boundary_to_carried ρ p hcollapse hminimal)
    _ = ρ * (1 - ρ) := by
      rw [transition.carried_has_original_rho ρ p hcollapse hminimal]

/-- The processing-stage successor; its construction does not imply survival. -/
def processed_successor
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p)
    (hbridge : process.instantiationBridge ρ p) : ManufacturedSuccessor := by
  have hgate : transition.gate_is_open ρ :=
    transition.open_gate_after_collapse hcollapse
  have hsecond :
      (transition.remainder ρ p).jurisdiction = Jurisdiction.forbidden :=
    transition.remainder_enters_second_jurisdiction hcollapse hgate hbridge
  have hengine : process.continuityEngine ρ p :=
    process.secondBoundaryToEngine ρ p (process.bridgeToSecondBoundary ρ p hbridge)
  exact transition.manufacture_successor_from_remainder
    hcollapse hminimal hsecond hbridge hengine
    (transition.holographic_successor ρ p hcollapse hminimal) rfl

/--
A successor is established only after a successful exit-survival proof.
The theorem does not claim that every manufactured successor survives.
-/
theorem transition_to_next_established_node
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p)
    (hbridge : process.instantiationBridge ρ p)
    (hexit : transition.successor_survives_exit
      (processed_successor process transition hcollapse hminimal hbridge)) :
    ∃ next : EstablishedCarrier,
      next.jurisdiction = Jurisdiction.first ∧
      next.ρ = ρ ∧
      next.p =
        (processed_successor process transition hcollapse hminimal hbridge).pTilde ∧
      next.invariant = ρ * (1 - ρ) ∧
      ∃ r : ℝ, (r : ℂ) = next.invariant := by
  let successor :=
    processed_successor process transition hcollapse hminimal hbridge
  let next := transition.exit_successor_to_state_space successor hexit
  have hpreserved := transition.exit_preserves_successor successor hexit
  have hsecond :=
    transition.remainder_enters_second_jurisdiction hcollapse
      (transition.open_gate_after_collapse hcollapse) hbridge
  have hengine :=
    process.secondBoundaryToEngine ρ p (process.bridgeToSecondBoundary ρ p hbridge)
  have hρ : successor.ρ = ρ :=
    transition.manufactured_successor_preserves_original_zero
      hcollapse hminimal hsecond hbridge hengine
      (transition.holographic_successor ρ p hcollapse hminimal) rfl
  have hinvariant :
      successor.invariant =
        (transition.holographic_successor ρ p hcollapse hminimal).invariant :=
    transition.manufactured_successor_preserves_holographic_invariant
      hcollapse hminimal hsecond hbridge hengine
      (transition.holographic_successor ρ p hcollapse hminimal) rfl
  refine ⟨next, next.jurisdiction_is_established, ?_, ?_, ?_, ?_⟩
  · exact hpreserved.1.trans hρ
  · exact hpreserved.2.1
  · exact hpreserved.2.2.trans
      (hinvariant.trans
        (holographic_output_original_pattern process transition hcollapse hminimal))
  · exact transition.exit_realizes_successor_invariant successor hexit

/-- Construct from the process seed before testing survival. -/
def processed_process_seed_successor
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ}
    (hcollapse : process.collapse ρ) : ManufacturedSuccessor := by
  have hminimal : process.minimalGenerative ρ (process.P ρ) :=
    process.collapseToMinimalSeed ρ hcollapse
  have hadmissible : process.admissibility ρ (process.P ρ) = 1 :=
    process.seedToAdmissibility ρ (process.P ρ) hminimal
  have hfirst : process.firstGate ρ (process.P ρ) :=
    process.admissibleToFirstGate ρ (process.P ρ) hadmissible
  have hbridge : process.instantiationBridge ρ (process.P ρ) :=
    process.firstGateToBridge ρ (process.P ρ) hfirst
  exact processed_successor process transition hcollapse hminimal hbridge

/--
Returns the next established carrier only conditionally on the
successor outcome and successful successor exit.
-/
def next_established_carrier
    (process : Process) (transition : TypedTransition process)
    (current : EstablishedCarrier)
    (_hseed : current.p = process.P current.ρ)
    (generation : ℕ)
    (hcollapseAt : transition.collapse_at current (Nat.succ generation))
    (_houtcome :
      process.collapseOutcome current.ρ (process.P current.ρ) =
        CollapseOutcome.successor)
    (hexit :
      transition.successor_survives_exit
        (processed_process_seed_successor process transition
          (transition.collapse_at_implies_process_collapse
            current (Nat.succ generation) hcollapseAt))) :
    EstablishedCarrier := by
  exact transition.exit_successor_to_state_space
    (processed_process_seed_successor process transition
      (transition.collapse_at_implies_process_collapse
        current (Nat.succ generation) hcollapseAt))
    hexit

theorem next_established_carrier_realizes_successor_invariant
    (process : Process) (transition : TypedTransition process)
    (current : EstablishedCarrier)
    (hseed : current.p = process.P current.ρ)
    (generation : ℕ)
    (hcollapseAt : transition.collapse_at current (Nat.succ generation))
    (houtcome :
      process.collapseOutcome current.ρ (process.P current.ρ) =
        CollapseOutcome.successor)
    (hexit :
      transition.successor_survives_exit
        (processed_process_seed_successor process transition
          (transition.collapse_at_implies_process_collapse
            current (Nat.succ generation) hcollapseAt))) :
    ∃ r : ℝ,
      (r : ℂ) =
        (next_established_carrier process transition current
          hseed generation hcollapseAt houtcome hexit).invariant ∧
      (r : ℂ) =
        (processed_process_seed_successor process transition
          (transition.collapse_at_implies_process_collapse
            current (Nat.succ generation) hcollapseAt)).invariant := by
  let successor :=
    processed_process_seed_successor process transition
      (transition.collapse_at_implies_process_collapse
        current (Nat.succ generation) hcollapseAt)
  obtain ⟨r, hr⟩ := transition.exit_realizes_successor_invariant successor hexit
  have hpreserved := transition.exit_preserves_successor successor hexit
  exact ⟨r, hr, hr.trans hpreserved.2.2⟩

/-- One cycle from an established carrier, conditional on its successor's survival. -/
def EstablishedStep
    (process : Process) (transition : TypedTransition process)
    (current next : EstablishedCarrier) : Prop :=
  ∃ (hseed : current.p = process.P current.ρ)
    (generation : ℕ)
    (hcollapseAt : transition.collapse_at current (Nat.succ generation))
    (houtcome :
      process.collapseOutcome current.ρ (process.P current.ρ) =
        CollapseOutcome.successor)
    (hexit :
      transition.successor_survives_exit
        (processed_process_seed_successor process transition
          (transition.collapse_at_implies_process_collapse
            current (Nat.succ generation) hcollapseAt))),
    next = next_established_carrier process transition current
      hseed generation hcollapseAt houtcome hexit

theorem next_established_carrier_is_step
    (process : Process) (transition : TypedTransition process)
    (current : EstablishedCarrier)
    (hseed : current.p = process.P current.ρ)
    (generation : ℕ)
    (hcollapseAt : transition.collapse_at current (Nat.succ generation))
    (houtcome :
      process.collapseOutcome current.ρ (process.P current.ρ) =
        CollapseOutcome.successor)
    (hexit :
      transition.successor_survives_exit
        (processed_process_seed_successor process transition
          (transition.collapse_at_implies_process_collapse
            current (Nat.succ generation) hcollapseAt))) :
    EstablishedStep process transition current
      (next_established_carrier process transition current
        hseed generation hcollapseAt houtcome hexit) := by
  exact ⟨hseed, generation, hcollapseAt, houtcome, hexit, rfl⟩

/-- Finite repetition requires the conditions of each step, including survival. -/
inductive EstablishedPath
    (process : Process) (transition : TypedTransition process) :
    EstablishedCarrier → EstablishedCarrier → Prop where
  | refl (current : EstablishedCarrier) :
      EstablishedPath process transition current current
  | step {current next last : EstablishedCarrier} :
      EstablishedStep process transition current next →
      EstablishedPath process transition next last →
      EstablishedPath process transition current last

theorem holographic_instantiation_bridge
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p)
    (hbridge : process.instantiationBridge ρ p) :
    ∃ r : ℝ,
      (r : ℂ) =
        (transition.holographic_successor ρ p hcollapse hminimal).invariant := by
  let z := transition.holographicPattern ρ p hcollapse hminimal
  have hG : transition.Ginst z := by
    dsimp [z]
    exact transition.bridgeActivatesInstantiation ρ p hcollapse hminimal hbridge
  refine ⟨transition.Rα z, ?_⟩
  calc
    (transition.Rα z : ℂ) = z := transition.instantiationLaw z hG
    _ = (transition.holographic_successor ρ p hcollapse hminimal).invariant := by
      dsimp [z]
      exact transition.holographicPattern_is_output ρ p hcollapse hminimal

theorem instantiation_realizes_original_pattern
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p)
    (hbridge : process.instantiationBridge ρ p) :
    ∃ r : ℝ, (r : ℂ) = ρ * (1 - ρ) := by
  obtain ⟨r, hr⟩ :=
    holographic_instantiation_bridge process transition hcollapse hminimal hbridge
  have hsecond :=
    transition.remainder_enters_second_jurisdiction hcollapse
      (transition.open_gate_after_collapse hcollapse) hbridge
  have hboundary := process.bridgeToSecondBoundary ρ p hbridge
  have hengine := process.secondBoundaryToEngine ρ p hboundary
  let successor :=
    transition.manufacture_successor_from_remainder
      hcollapse hminimal hsecond hbridge hengine
      (transition.holographic_successor ρ p hcollapse hminimal) rfl
  have hmanufactured :
      successor.invariant =
        (transition.holographic_successor ρ p hcollapse hminimal).invariant :=
    transition.manufactured_successor_preserves_holographic_invariant
      hcollapse hminimal hsecond hbridge hengine
      (transition.holographic_successor ρ p hcollapse hminimal) rfl
  have hpattern :
      (transition.holographic_successor ρ p hcollapse hminimal).invariant =
        ρ * (1 - ρ) :=
    holographic_output_original_pattern process transition hcollapse hminimal
  refine ⟨r, ?_⟩
  calc
    (r : ℂ) =
        (transition.holographic_successor ρ p hcollapse hminimal).invariant := hr
    _ = successor.invariant := hmanufactured.symm
    _ = ρ * (1 - ρ) := hmanufactured.trans hpattern

/-- Uses the legacy `Process.exit` rule, not typed successor exit. -/
theorem exit_with_instantiated_pattern
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} {p : ℝ}
    (hcollapse : process.collapse ρ)
    (hminimal : process.minimalGenerative ρ p)
    (hbridge : process.instantiationBridge ρ p) :
    ∃ r : ℝ, process.exit ρ p ∧ (r : ℂ) = ρ * (1 - ρ) := by
  have hboundary := process.bridgeToSecondBoundary ρ p hbridge
  have hengine := process.secondBoundaryToEngine ρ p hboundary
  have hexit := process.engineToExit ρ p hengine
  obtain ⟨r, hr⟩ :=
    instantiation_realizes_original_pattern process transition hcollapse hminimal hbridge
  exact ⟨r, hexit, hr⟩

theorem zero_collapse_seed
    (process : Process) {ρ : ℂ}
    (hzero : NonrealStripZero ρ) :
    process.collapse ρ ∧ process.minimalGenerative ρ (process.P ρ) := by
  have hdom := process.zeroCausesDominance ρ hzero
  have hcontr := process.dominanceSignalsContradiction ρ hdom
  have hcollapse := process.contradictionToCollapse ρ hcontr
  have hminimal := process.collapseToMinimalSeed ρ hcollapse
  exact ⟨hcollapse, hminimal⟩

theorem zero_remainder_preserves_process_seed
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} (hzero : NonrealStripZero ρ) :
    (transition.remainder ρ (process.P ρ)).p = process.P ρ := by
  obtain ⟨hcollapse, hminimal⟩ := zero_collapse_seed process hzero
  exact remainder_preserves_process_seed process transition hcollapse hminimal

theorem every_zero_forces_remainder_processing
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} (hzero : NonrealStripZero ρ) :
    ∃ successor : ManufacturedSuccessor,
      successor.jurisdiction = Jurisdiction.forbidden ∧ successor.ρ = ρ := by
  let hseed := zero_collapse_seed process hzero
  obtain ⟨successor, hρ, hsector⟩ :=
    remainder_forces_processing process transition hseed.1 hseed.2
  exact ⟨successor, hsector, hρ⟩

/-- The zero's successor is constructed in the processing jurisdiction. -/
theorem every_zero_forced_through_successor_sector
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} (hzero : NonrealStripZero ρ) :
    ∃ successor : ManufacturedSuccessor,
      successor.jurisdiction = Jurisdiction.forbidden ∧ successor.ρ = ρ :=
  every_zero_forces_remainder_processing process transition hzero

theorem zero_reaches_critical_line
    (process : Process) {ρ : ℂ}
    (hzero : NonrealStripZero ρ) :
    ρ.re = 1 / 2 := by
  have hdominance := process.zeroCausesDominance ρ hzero
  have hcontradiction := process.dominanceSignalsContradiction ρ hdominance
  have hcollapse := process.contradictionToCollapse ρ hcontradiction
  have hminimal := process.collapseToMinimalSeed ρ hcollapse
  have hadmissible := process.seedToAdmissibility ρ (process.P ρ) hminimal
  have hgate := process.admissibleToFirstGate ρ (process.P ρ) hadmissible
  have hbridge := process.firstGateToBridge ρ (process.P ρ) hgate
  have hboundary := process.bridgeToSecondBoundary ρ (process.P ρ) hbridge
  have hengine := process.secondBoundaryToEngine ρ (process.P ρ) hboundary
  have hexit := process.engineToExit ρ (process.P ρ) hengine
  obtain ⟨r, hr⟩ := process.exitRealizesInvariant ρ (process.P ρ) hexit
  exact BudgetLawStage2.critical_line_of_real_instantiation
    (nonrealStripZero_im_ne_zero hzero) ⟨r, hr.symm⟩

theorem successor_forces_original_critical_line
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} (hzero : NonrealStripZero ρ) :
    ρ.re = 1 / 2 := by
  let hseed := zero_collapse_seed process hzero
  have hadmissible := process.seedToAdmissibility ρ (process.P ρ) hseed.2
  have hgate := process.admissibleToFirstGate ρ (process.P ρ) hadmissible
  have hbridge := process.firstGateToBridge ρ (process.P ρ) hgate
  obtain ⟨r, _hexit, hr⟩ :=
    exit_with_instantiated_pattern process transition hseed.1 hseed.2 hbridge
  have hreal : ∃ r : ℝ, ρ * (1 - ρ) = (r : ℂ) := ⟨r, hr.symm⟩
  have himag : ρ.im ≠ 0 := nonrealStripZero_im_ne_zero hzero
  exact BudgetLawStage2.critical_line_of_real_instantiation himag hreal

theorem successor_sector_forces_critical_line
    (process : Process) (transition : TypedTransition process)
    {ρ : ℂ} (hzero : NonrealStripZero ρ) :
    ρ.re = 1 / 2 :=
  successor_forces_original_critical_line process transition hzero

theorem every_nontrivial_zero_forced_on_critical_line
    (process : Process) (_transition : TypedTransition process) :
    ∀ {ρ : ℂ}, NonrealStripZero ρ → ρ.re = 1 / 2 := by
  intro ρ hzero
  exact zero_reaches_critical_line process hzero

theorem dominance_crosses_half (process : Process) {ρ : ℂ}
    (hzero : NonrealStripZero ρ) :
    2 * process.Δ ρ ^ 2 > process.P ρ ^ 2 := by
  have hbudget := process.budget ρ
  have hdominance := process.zeroCausesDominance ρ hzero
  linarith

theorem stages_at_zero (process : Process) {ρ : ℂ}
    (hzero : NonrealStripZero ρ) :
    process.P ρ ^ 2 = process.Δ ρ ^ 2 + 8 * process.A ρ ∧
      process.Δ ρ ^ 2 > 8 * process.A ρ ∧
      process.contradiction ρ ∧ process.collapse ρ ∧
      ∃ p, p = process.P ρ ∧ process.minimalGenerative ρ p ∧
        process.admissibility ρ p = 1 ∧
        process.firstGate ρ p ∧ process.instantiationBridge ρ p ∧
        process.secondBoundary ρ p ∧ process.continuityEngine ρ p ∧
        process.exit ρ p := by
  have hdominance := process.zeroCausesDominance ρ hzero
  have hcontradiction := process.dominanceSignalsContradiction ρ hdominance
  have hcollapse := process.contradictionToCollapse ρ hcontradiction
  have hminimal := process.collapseToMinimalSeed ρ hcollapse
  let p := process.P ρ
  have hadmissible := process.seedToAdmissibility ρ p hminimal
  have hgate := process.admissibleToFirstGate ρ p hadmissible
  have hbridge := process.firstGateToBridge ρ p hgate
  have hboundary := process.bridgeToSecondBoundary ρ p hbridge
  have hengine := process.secondBoundaryToEngine ρ p hboundary
  have hexit := process.engineToExit ρ p hengine
  exact ⟨process.budget ρ, hdominance, hcontradiction, hcollapse, p, rfl,
    hminimal, hadmissible, hgate, hbridge, hboundary, hengine, hexit⟩

theorem zero_seed_admissible (process : Process) {ρ : ℂ}
    (hzero : NonrealStripZero ρ) :
    process.admissibility ρ (process.P ρ) = 1 := by
  have hdominance := process.zeroCausesDominance ρ hzero
  have hcontradiction := process.dominanceSignalsContradiction ρ hdominance
  have hcollapse := process.contradictionToCollapse ρ hcontradiction
  have hminimal := process.collapseToMinimalSeed ρ hcollapse
  exact process.seedToAdmissibility ρ (process.P ρ) hminimal

theorem zero_on_critical_line (process : Process) {ρ : ℂ}
    (hzero : NonrealStripZero ρ) :
    ρ.re = 1 / 2 :=
  zero_reaches_critical_line process hzero

theorem process_forces_critical_line
    (process : Process) :
    ∀ {ρ : ℂ}, NonrealStripZero ρ → ρ.re = 1 / 2 := by
  intro ρ hzero
  exact zero_on_critical_line process hzero

/-! ## Stage 5: the engine's two independent failure axes -/

/-- The operator family: mediator, receiver, composition. -/
structure OperatorFamily where
  mediator : ℂ → ℝ → Prop
  receiverLegible : ℂ → ℝ → Prop
  compositionAdmitted : ℂ → ℝ → Prop

/-- 5a — generative failure. Diagnosed on the remainder alone. -/
def GenerativeFailure (process : Process) (ρ : ℂ) (p : ℝ) : Prop :=
  ¬ process.minimalGenerative ρ p

/-- 5b — coordination failure. Depends on the operator family and the
remainder coordinates, but not on generative status. -/
def CoordinationFailure (ops : OperatorFamily) (ρ : ℂ) (p : ℝ) : Prop :=
  ¬ ops.mediator ρ p ∨
    ¬ ops.receiverLegible ρ p ∨
    ¬ ops.compositionAdmitted ρ p

/-- The engine's verdict is a three-way split, not a boolean. -/
inductive EngineOutcome where
  | processed
  | generativeFailure
  | coordinationFailure
deriving DecidableEq, Repr

/-- Generative failure takes precedence: a remainder that cannot generate
cannot be handed to any operator. -/
def classify
    (process : Process) (ops : OperatorFamily) (ρ : ℂ) (p : ℝ) :
    EngineOutcome :=
  open Classical in
  if GenerativeFailure process ρ p then
    EngineOutcome.generativeFailure
  else if CoordinationFailure ops ρ p then
    EngineOutcome.coordinationFailure
  else
    EngineOutcome.processed

/-- 5a is decided without reference to the operator family. -/
theorem generative_failure_operator_free
    (process : Process) (ops : OperatorFamily) {ρ : ℂ} {p : ℝ}
    (h : GenerativeFailure process ρ p) :
    classify process ops ρ p = EngineOutcome.generativeFailure := by
  classical
  simp [classify, h]

/-- A viable remainder can still fail coordination: the axes are independent. -/
theorem viable_remainder_can_fail_coordination
    (process : Process) (ops : OperatorFamily) {ρ : ℂ} {p : ℝ}
    (hgen : process.minimalGenerative ρ p)
    (hcoord : CoordinationFailure ops ρ p) :
    ¬ GenerativeFailure process ρ p ∧ CoordinationFailure ops ρ p := by
  constructor
  · exact fun hnotgen => hnotgen hgen
  · exact hcoord

/-- 5b is decided without reference to the remainder's generative status. -/
theorem coordination_failure_remainder_free
    (process : Process) (ops : OperatorFamily) {ρ : ℂ} {p : ℝ}
    (hgen : process.minimalGenerative ρ p)
    (hcoord : CoordinationFailure ops ρ p) :
    classify process ops ρ p = EngineOutcome.coordinationFailure := by
  classical
  simp [classify, GenerativeFailure, hgen, hcoord]

/-- The engine verdict is total: exactly one of the three outcomes. -/
theorem engine_outcome_trichotomy
    (process : Process) (ops : OperatorFamily) (ρ : ℂ) (p : ℝ) :
    classify process ops ρ p = EngineOutcome.processed ∨
    classify process ops ρ p = EngineOutcome.generativeFailure ∨
    classify process ops ρ p = EngineOutcome.coordinationFailure := by
  classical
  unfold classify
  split
  · exact Or.inr (Or.inl rfl)
  · split
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl rfl

/-- Both failure axes are downstream of the critical line.
The line is reached at the gate, before the engine ever runs. -/
theorem failure_axes_leave_critical_line_intact
    (process : Process) (_ops : OperatorFamily)
    {ρ : ℂ} (hzero : NonrealStripZero ρ) :
    ρ.re = 1 / 2 :=
  zero_reaches_critical_line process hzero

/-!
The typed process–Triad transition layer is formalized above.
Concrete constructions of `Process` and `TypedTransition` remain
to be supplied for each specific application.
-/

end EightStageZetaChain

end
