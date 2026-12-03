import Mathlib

/-!
# Abstract mirror-symmetry descent

This file records the set-theoretic factorization through `s ↦ s * (1 - s)`.
It does not assert that the descended function is entire. The analytic assertion is
represented separately as `EntireDescentObligation`, not supplied as an axiom.
-/

namespace BackEnd

def lambdaCoordinate (s : ℂ) : ℂ := s * (1 - s)

def MirrorSymmetric (Ξ : ℂ → ℂ) : Prop :=
  ∀ s : ℂ, Ξ (1 - s) = Ξ s

def DescendsThroughLambda (Ξ : ℂ → ℂ) : Prop :=
  ∃ F : ℂ → ℂ, ∀ s : ℂ, Ξ s = F (lambdaCoordinate s)

def EntireDescentObligation (Ξ : ℂ → ℂ) : Prop :=
  ∃ F : ℂ → ℂ, Differentiable ℂ F ∧
    ∀ s : ℂ, Ξ s = F (lambdaCoordinate s)

theorem lambdaCoordinate_mirror (s : ℂ) :
    lambdaCoordinate (1 - s) = lambdaCoordinate s := by
  dsimp [lambdaCoordinate]
  ring

theorem lambdaCoordinate_fiber {s t : ℂ}
    (h : lambdaCoordinate t = lambdaCoordinate s) :
    t = s ∨ t = 1 - s := by
  have hprod : (t - s) * (1 - t - s) = 0 := by
    have hdiff : (t - s) * (1 - t - s) =
        lambdaCoordinate t - lambdaCoordinate s := by
      dsimp [lambdaCoordinate]
      ring
    rw [hdiff, h]
    exact sub_self _
  rcases mul_eq_zero.mp hprod with hts | hmirror
  · left
    exact sub_eq_zero.mp hts
  · right
    have : 1 - t - s = 0 := hmirror
    linear_combination this

theorem mirror_symmetric_descends
    {Ξ : ℂ → ℂ} (hΞ : MirrorSymmetric Ξ) :
    DescendsThroughLambda Ξ := by
  classical
  let F : ℂ → ℂ := fun z =>
    if hz : ∃ t : ℂ, lambdaCoordinate t = z then
      Ξ (Classical.choose hz)
    else 0
  refine ⟨F, ?_⟩
  intro s
  have hs : ∃ t : ℂ, lambdaCoordinate t = lambdaCoordinate s :=
    ⟨s, rfl⟩
  dsimp [F]
  rw [dif_pos hs]
  have hfiber := lambdaCoordinate_fiber (Classical.choose_spec hs)
  rcases hfiber with hst | hmirror
  · rw [hst]
  · rw [hmirror]
    exact hΞ (Classical.choose hs)

/-!
`EntireDescentObligation Ξ` is the analytic layer: it asks for a differentiable descended
function. The set-theoretic theorem above does not prove this obligation. No analytic axiom
or theorem about the Riemann xi-function is introduced here.
-/

theorem structural_data_not_enough
    (C : Type) (door rh : C → Prop)
    (counterexample : ∃ x : C, door x ∧ ¬ rh x) :
    ¬ (∀ x : C, door x → rh x) := by
  rintro h
  obtain ⟨x, hdoor, hnotrh⟩ := counterexample
  exact hnotrh (h x hdoor)

end BackEnd
