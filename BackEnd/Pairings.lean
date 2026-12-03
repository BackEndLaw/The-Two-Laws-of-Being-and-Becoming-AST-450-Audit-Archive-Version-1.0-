import BackEnd.Basic

/-! Pairing definitions, independent of zero hypotheses. -/

namespace BackEnd

def pairingA (s : ℂ) : ℂ × ℂ :=
  (s, 1 - s)

def pairingB (s : ℂ) : ℂ × ℂ :=
  (s, 1 - conj s)

def pairDifference (p : ℂ × ℂ) : ℂ :=
  p.1 - p.2

def pairCarried (p : ℂ × ℂ) : ℂ :=
  8 * area p.1 p.2

theorem pairingA_perimeter (s : ℂ) :
    perimeter (pairingA s).1 (pairingA s).2 = 1 := by
  dsimp [pairingA, perimeter]
  ring

theorem pairingA_difference (s : ℂ) :
    pairDifference (pairingA s) = 2 * s - 1 := by
  dsimp [pairingA, pairDifference]
  ring

theorem pairingB_difference (s : ℂ) :
    pairDifference (pairingB s) = s - (1 - conj s) := by
  rfl

end BackEnd
