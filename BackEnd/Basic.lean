import Mathlib

/-! The unconditional algebraic foundation for the pairing development. -/

namespace BackEnd

def perimeter (a b : ℂ) : ℂ := a + b

def difference (a b : ℂ) : ℂ := a - b

def area (a b : ℂ) : ℂ := (a * b) / 2

theorem back_end_identity (a b : ℂ) :
    perimeter a b ^ 2 = difference a b ^ 2 + 8 * area a b := by
  dsimp [perimeter, difference, area]
  ring

theorem difference_swap (a b : ℂ) :
    difference b a = -difference a b := by
  dsimp [difference]
  ring

theorem difference_sq_swap (a b : ℂ) :
    difference b a ^ 2 = difference a b ^ 2 := by
  rw [difference_swap]
  ring

end BackEnd
