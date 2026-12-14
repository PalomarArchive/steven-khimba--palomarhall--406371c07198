module

public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# Weak Hall's conjecture

For every positive real `ε`, there is a positive constant `C` such that
`|y² - x³| > C |x|^(1/2-ε)` whenever the integer square and cube differ.
The second theorem records the equivalent large-input strengthening in which
any prescribed real coefficient works beyond a sufficiently large threshold.
-/

@[expose] public section

namespace Hall

def HallIneq (C : ℝ) (e : ℝ) : Prop :=
  ∀ x y : ℤ, y ^ 2 ≠ x ^ 3 → |y ^ 2 - x ^ 3| > C * (|x| : ℝ) ^ e

def HallConjectureExp (e : ℝ) : Prop := ∃ C : ℝ, C > 0 ∧ HallIneq C e

theorem weak_hall_conjecture (ε : ℝ) (hε : 0 < ε) :
    HallConjectureExp (2⁻¹ - ε) := by
  sorry

theorem eventual_gap (ε : ℝ) (hε : 0 < ε) (A : ℝ) :
    ∃ X : ℝ, ∀ x y : ℤ, X ≤ (|x| : ℝ) → y ^ 2 ≠ x ^ 3 →
      |y ^ 2 - x ^ 3| > A * (|x| : ℝ) ^ (2⁻¹ - ε) := by
  sorry

end Hall
