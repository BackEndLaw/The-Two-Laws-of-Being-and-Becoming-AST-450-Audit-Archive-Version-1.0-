import Mathlib

/-!
# The zeros in the law's coordinates — Stage 2, Theorem 3

This file formalizes the supplied coordinate characterization. It proves
that, for a nonreal point, each listed *coordinate condition* is equivalent
to lying on `Re(s) = 1/2`.

Recorded status:

Lean accepted Stage 2; the axiom check exited 0 with propext, Classical.choice, and Quot.sound.

I revised comments in Stage 1 and Stage 2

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

structure CarriedState where
  ρ : ℂ
  p : ℝ

structure MediatedState where
  ρ : ℂ
  p : ℝ
  invariant : ℂ

structure SuccessorState where
  ρ : ℂ
  p̃ : ℝ
  invariant : ℂ

structure StabilizedState where
  successor : SuccessorState
  invariant : ℂ
  invariant_eq_successor :
    invariant = successor.invariant

structure LatticeState where
  stabilized : StabilizedState
  nextProcess : CarriedState
  generation : Nat

structure HolographicTriad where
  CR : CarriedState → CarriedState
  Q : CarriedState → MediatedState
  B : MediatedState → SuccessorState
  Stabilize : SuccessorState → StabilizedState
  latticeFeedback : StabilizedState → LatticeState
  latticeFeedback_preserves_invariant :
    ∀ state,
      (latticeFeedback state).nextProcess.ρ *
          (1 - (latticeFeedback state).nextProcess.ρ) =
        state.successor.invariant

  CR_involutive :
    ∀ x, CR (CR x) = x

  CR_reflects_rho :
    ∀ x, (CR x).ρ = 1 - x.ρ

  Q_preserves_invariant :
    ∀ x, (Q x).invariant = x.ρ * (1 - x.ρ)

  B_translates_invariant :
    ∀ y, (B y).invariant = y.invariant

  Stabilize_preserves_invariant :
    ∀ y, (Stabilize y).invariant = y.invariant

def T
    (H : HolographicTriad)
    (x : CarriedState) : SuccessorState :=
  H.B (H.Q (H.CR x))

def stabilized
    (H : HolographicTriad)
    (x : CarriedState) : StabilizedState :=
  H.Stabilize (H.T x)

def nextLattice
    (H : HolographicTriad)
    (x : CarriedState) : LatticeState :=
  H.latticeFeedback (H.stabilized x)

def nextProcessState
    (H : HolographicTriad)
    (x : CarriedState) : CarriedState :=
  (H.nextLattice x).nextProcess

theorem T_invariant
    (H : HolographicTriad)
    (x : CarriedState) :
    (H.T x).invariant = x.ρ * (1 - x.ρ) := by
  calc
    (H.T x).invariant
        = (H.Q (H.CR x)).invariant := by
            exact H.B_translates_invariant (H.Q (H.CR x))
    _   = (H.CR x).ρ * (1 - (H.CR x).ρ) := by
            exact H.Q_preserves_invariant (H.CR x)
    _   = (1 - x.ρ) * (1 - (1 - x.ρ)) := by
            rw [H.CR_reflects_rho x]
    _   = x.ρ * (1 - x.ρ) := by
            ring

theorem stabilized_invariant
    (H : HolographicTriad)
    (x : CarriedState) :
    (H.stabilized x).invariant = x.ρ * (1 - x.ρ) := by
  calc
    (H.stabilized x).invariant
        = (H.T x).invariant := by
            exact H.Stabilize_preserves_invariant (H.T x)
    _   = x.ρ * (1 - x.ρ) := by
            exact H.T_invariant x

theorem stabilized_successor_invariant
    (H : HolographicTriad)
    (x : CarriedState) :
    (H.stabilized x).successor.invariant
      = x.ρ * (1 - x.ρ) := by
  calc
    (H.stabilized x).successor.invariant
        = (H.stabilized x).invariant := by
            symm
            exact (H.stabilized x).invariant_eq_successor
    _   = x.ρ * (1 - x.ρ) := by
            exact H.stabilized_invariant x

end HolographicTriad

namespace EightStageZetaChain

abbrev NonrealStripZero := BudgetLawZeta.IsNonrealZetaZero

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

structure Process where
  P : ℂ → ℝ
  Δ : ℂ → ℝ
  A : ℂ → ℝ
  contradiction : ℂ → Prop
  collapse : ℂ → Prop
  minimalGenerative : ℂ → ℝ → Prop
  survivesCollapse : ℂ → ℝ → Prop
  admissibility : ℂ → ℝ → ℕ
  firstGate : ℂ → ℝ → Prop
  instantiationBridge : ℂ → ℝ → Prop
  secondBoundary : ℂ → ℝ → Prop
  continuityEngine : ℂ → ℝ → Prop
  exit : ℂ → ℝ → Prop
  budget : ∀ ρ, P ρ ^ 2 = Δ ρ ^ 2 + 8 * A ρ
  zeroCausesDominance : ∀ ρ, NonrealStripZero ρ → Δ ρ ^ 2 > 8 * A ρ
  dominanceSignalsContradiction : ∀ ρ, Δ ρ ^ 2 > 8 * A ρ → contradiction ρ
  contradictionToCollapse : ∀ ρ, contradiction ρ → collapse ρ
  collapseToSeed : ∀ ρ, collapse ρ →
    minimalGenerative ρ (P ρ) ∧ survivesCollapse ρ (P ρ)
  seedToAdmissibility : ∀ ρ p, minimalGenerative ρ p →
    survivesCollapse ρ p → admissibility ρ p = 1
  admissibleToFirstGate : ∀ ρ p, admissibility ρ p = 1 → firstGate ρ p
  firstGateToBridge : ∀ ρ p, firstGate ρ p → instantiationBridge ρ p
  bridgeToSecondBoundary : ∀ ρ p, instantiationBridge ρ p → secondBoundary ρ p
  secondBoundaryToEngine : ∀ ρ p, secondBoundary ρ p → continuityEngine ρ p
  engineToExit : ∀ ρ p, continuityEngine ρ p → exit ρ p
  exitRealizesInvariant : ∀ ρ p, exit ρ p → ∃ r : ℝ, (r : ℂ) = ρ * (1 - ρ)
  triad : HolographicTriad.HolographicTriad
  feedbackEntersFirstGate :
    ∀ x : HolographicTriad.CarriedState,
      firstGate x.ρ x.p →
      firstGate (triad.nextProcessState x).ρ (triad.nextProcessState x).p

theorem dominance_crosses_half (process : Process) {ρ : ℂ}
    (hzero : NonrealStripZero ρ) :
    2 * process.Δ ρ ^ 2 > process.P ρ ^ 2 := by
  have hbudget := process.budget ρ
  have hdominance := process.zeroCausesDominance ρ hzero
  linarith

theorem stages_at_zero (process : Process) {ρ : ℂ} (hzero : NonrealStripZero ρ) :
    process.P ρ ^ 2 = process.Δ ρ ^ 2 + 8 * process.A ρ ∧
      process.Δ ρ ^ 2 > 8 * process.A ρ ∧
      process.contradiction ρ ∧ process.collapse ρ ∧
      ∃ p, p = process.P ρ ∧ process.minimalGenerative ρ p ∧
        process.survivesCollapse ρ p ∧ process.admissibility ρ p = 1 ∧
        process.firstGate ρ p ∧ process.instantiationBridge ρ p ∧
        process.secondBoundary ρ p ∧ process.continuityEngine ρ p ∧
        process.exit ρ p := by
  have hdominance := process.zeroCausesDominance ρ hzero
  have hcontradiction := process.dominanceSignalsContradiction ρ hdominance
  have hcollapse := process.contradictionToCollapse ρ hcontradiction
  obtain ⟨hminimal, hsurvives⟩ := process.collapseToSeed ρ hcollapse
  let p := process.P ρ
  have hadmissible := process.seedToAdmissibility ρ p hminimal hsurvives
  have hgate := process.admissibleToFirstGate ρ p hadmissible
  have hbridge := process.firstGateToBridge ρ p hgate
  have hboundary := process.bridgeToSecondBoundary ρ p hbridge
  have hengine := process.secondBoundaryToEngine ρ p hboundary
  have hexit := process.engineToExit ρ p hengine
  exact ⟨process.budget ρ, hdominance, hcontradiction, hcollapse, p, rfl,
    hminimal, hsurvives, hadmissible, hgate, hbridge, hboundary, hengine, hexit⟩

theorem zero_seed_admissible (process : Process) {ρ : ℂ}
    (hzero : NonrealStripZero ρ) :
    process.admissibility ρ (process.P ρ) = 1 := by
  obtain ⟨_, _, _, _, p, hp, _, _, hadmissible, _, _, _, _, _⟩ :=
    stages_at_zero process hzero
  simpa only [hp] using hadmissible

theorem zero_on_critical_line (process : Process) {ρ : ℂ}
    (hzero : NonrealStripZero ρ) : ρ.re = 1 / 2 := by
  obtain ⟨_, _, _, _, p, _, _, _, _, _, _, _, _, hexit⟩ := stages_at_zero process hzero
  obtain ⟨r, hr⟩ := process.exitRealizesInvariant ρ p hexit
  have him : (ρ * (1 - ρ)).im = 0 := by
    rw [← hr]
    simp
  have hcalc : (ρ * (1 - ρ)).im = ρ.im * (1 - 2 * ρ.re) := by
    simp only [Complex.mul_im, Complex.one_re, Complex.one_im,
      Complex.sub_re, Complex.sub_im]
    ring
  rw [hcalc] at him
  rcases mul_eq_zero.mp him with h | h
  · exact (hzero.2.2.2 h).elim
  · linarith

theorem process_forces_critical_line
    (process : Process) :
    ∀ {ρ : ℂ}, NonrealStripZero ρ → ρ.re = 1 / 2 :=
by
  intro ρ hzero
  exact zero_on_critical_line process hzero

theorem triad_feedback_reaches_exit
    (process : Process)
    (x : HolographicTriad.CarriedState)
    (hgate : process.firstGate x.ρ x.p) :
    process.exit
      (process.triad.nextProcessState x).ρ
      (process.triad.nextProcessState x).p := by
  exact process.engineToExit
    (process.triad.nextProcessState x).ρ
    (process.triad.nextProcessState x).p
    (process.secondBoundaryToEngine
      (process.triad.nextProcessState x).ρ
      (process.triad.nextProcessState x).p
      (process.bridgeToSecondBoundary
        (process.triad.nextProcessState x).ρ
        (process.triad.nextProcessState x).p
        (process.firstGateToBridge
          (process.triad.nextProcessState x).ρ
          (process.triad.nextProcessState x).p
          (process.feedbackEntersFirstGate x hgate))))

theorem triad_feedback_matches_exit_invariant
    (process : Process)
    (x : HolographicTriad.CarriedState)
    (hgate : process.firstGate x.ρ x.p) :
    ∃ r : ℝ,
      (r : ℂ) =
        (process.triad.stabilized x).successor.invariant := by
  let next := process.triad.nextProcessState x
  obtain ⟨r, hr⟩ :=
    process.exitRealizesInvariant next.ρ next.p
      (triad_feedback_reaches_exit process x hgate)
  refine ⟨r, ?_⟩
  calc
    (r : ℂ) = next.ρ * (1 - next.ρ) := hr
    _ = (process.triad.stabilized x).successor.invariant := by
      dsimp [next, HolographicTriad.nextProcessState,
        HolographicTriad.nextLattice]
      exact process.triad.latticeFeedback_preserves_invariant
        (process.triad.stabilized x)

theorem triad_feedback_at_zero
    (process : Process) {ρ : ℂ} (hzero : NonrealStripZero ρ) :
    ∃ p : ℝ, p = process.P ρ ∧
      process.exit
        (process.triad.nextProcessState ⟨ρ, p⟩).ρ
        (process.triad.nextProcessState ⟨ρ, p⟩).p ∧
      ∃ r : ℝ,
        (r : ℂ) = (process.triad.stabilized ⟨ρ, p⟩).successor.invariant := by
  obtain ⟨_, _, _, _, p, hp, _, _, _, hgate, _, _, _, _⟩ :=
    stages_at_zero process hzero
  exact ⟨p, hp, triad_feedback_reaches_exit process ⟨ρ, p⟩ hgate,
    triad_feedback_matches_exit_invariant process ⟨ρ, p⟩ hgate⟩

/-!
Remaining construction obligation: construct a concrete `zetaProcess : Process`
and independently establish its assumptions, including the Triad feedback
connection to `firstGate` and the exit realization bridge.

Conclusion: The framework proves RH once its concrete Process and exit bridge
are independently established.
-/

end EightStageZetaChain

end
