import Mathlib

/-!
# A010527: Decimal expansion of sqrt(3)/2.

Source: https://oeis.org/A010527
Credit: @haibaoseal

The entry records the constant `sqrt 3 / 2 = 0.8660254037844386...` (offset 0, so `a(0) = 8`
is the first digit after the decimal point) together with the formulas stated in `main`:
the trigonometric forms `cos(pi/6)` and `sin(pi/3)`, the integral `int_0^{pi/3} cos`,
the reciprocal relation `1 / (10 * (1 / sqrt 75))` with A020832 (the decimal expansion of
`1 / sqrt 75`), and the infinite power tower with base `x = (3/4)^(1/sqrt 3)`:
`x^(x^(x^...))`, stated as the limit of the partial towers `T_0 = 1`, `T_(n+1) = x ^ T_n`.

The base `x = (3/4)^(1/sqrt 3)` satisfies `x ^ (sqrt 3 / 2) = (3/4)^(1/2) = sqrt 3 / 2`, so
the tower limit claim recorded in the entry is consistent with the fixed-point equation.
`sqrt 3 / 2` is irrational, so its decimal expansion has no trailing-nines ambiguity.

The entry also mentions the Gilbert-Pollak conjecture that the planar Steiner ratio equals
this constant; that claim is not stated here because Steiner minimal trees are not
formalized in the pinned library.
-/

namespace OMA.S_oeis_a010527

open Filter Topology

/-- The power-tower base `x = (3/4)^(1/sqrt 3)` of the entry. -/
noncomputable def x : ℝ := (3 / 4 : ℝ) ^ (1 / Real.sqrt 3)

/-- The partial towers `1, x, x ^ x, x ^ (x ^ x), ...`. -/
noncomputable def towerSeq : ℕ → ℝ
  | 0 => 1
  | n + 1 => x ^ towerSeq n

/-- The formulas recorded in the entry. -/
theorem main :
    Real.sqrt 3 / 2 = Real.cos (Real.pi / 6) ∧
    Real.sqrt 3 / 2 = Real.sin (Real.pi / 3) ∧
    Real.sqrt 3 / 2 = ∫ y in (0 : ℝ)..(Real.pi / 3), Real.cos y ∧
    Real.sqrt 3 / 2 = 1 / (10 * (1 / Real.sqrt 75)) ∧
    ∃ T : ℝ, Tendsto towerSeq atTop (𝓝 T) ∧ T = Real.sqrt 3 / 2 := by
  sorry

end OMA.S_oeis_a010527
