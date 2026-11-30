import Mathlib

/-!
# A080572: Number of ordered pairs (i,j), 0 <= i,j < n, for which (i & j) is nonzero.

Source: https://oeis.org/A080572
Credit: @haibaoseal

`a n` counts the ordered pairs `(i, j)` with `0 <= i, j < n` whose bitwise AND
(`Nat.land`) is nonzero (offset 0: the data begin `0, 0, 1, 2, 7, 8, 15, 24, ...`).

`main` is the conjunction of the formulas recorded in the entry: the divide-and-conquer
recurrence `a 0 = a 1 = 0`, `a (2n) = 3 a n + n^2`, `a (2n+1) = a n + 2 a (n+1) + n^2 - 1`
(proved by Jeremy Dover, per the FORMULA note by Ralf Stephan, Dec 08 2004), and the closed
values `a (2^m) = 4^m - 3^m`, `a (2^m + 1) = 4^m - 3^m + 1`, and for `1 <= m`,
`a (2^m - 1) = 4^m - 3^m - 2^(m+1) + 3` (the values given in Stinson and van Rees, and in
Fu, Fu and Liao).

The comment conjecture `a n <= lcs n` (A063437) is not stated here: it quantifies over
critical sets of Latin squares of order `n`, which the entry does not pin down further.
-/

namespace OMA.S_oeis_a080572

/-- OEIS A080572: the number of ordered pairs below `n` whose bitwise AND is nonzero. -/
noncomputable def a (n : ℕ) : ℕ :=
  Nat.card {p : ℕ × ℕ // p.1 < n ∧ p.2 < n ∧ Nat.land p.1 p.2 ≠ 0}

/-- The formulas recorded in the entry. -/
theorem main :
    a 0 = 0 ∧ a 1 = 0 ∧
    (∀ k : ℕ, a (2 * k) = 3 * a k + k ^ 2) ∧
    (∀ k : ℕ, a (2 * k + 1) = a k + 2 * a (k + 1) + k ^ 2 - 1) ∧
    (∀ m : ℕ, a (2 ^ m) = 4 ^ m - 3 ^ m) ∧
    (∀ m : ℕ, a (2 ^ m + 1) = 4 ^ m - 3 ^ m + 1) ∧
    (∀ m : ℕ, 1 ≤ m → a (2 ^ m - 1) = 4 ^ m - 3 ^ m - 2 ^ (m + 1) + 3) := by
  sorry

end OMA.S_oeis_a080572
