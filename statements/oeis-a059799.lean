import Mathlib

/-!
# A059799: Primes which when added to their reversals are squares.

Source: https://oeis.org/A059799
Credit: @haibaoseal

The entry enumerates, in increasing order, the primes `p` such that `p` plus its decimal
reversal is a perfect square (offset 1: the data begin `2, 29, 47, 83, 263, 461, ...`;
the entry's example: `263 + 362 = 625 = 25 ^ 2`).

`rev` is the decimal reversal of `n` (the digits of `Nat.digits 10 n` read most significant
first), and `main` states that there is a strictly increasing enumeration of exactly the
primes with that property.
-/

namespace OMA.S_oeis_a059799

/-- The decimal reversal of `n` (for `n = 0` this is `0`; reversal is used only on primes). -/
def rev (n : ℕ) : ℕ := (Nat.digits 10 n).foldr (fun d acc => acc * 10 + d) 0

/-- The membership predicate of A059799. -/
def IsA059799 (p : ℕ) : Prop := p.Prime ∧ ∃ k : ℕ, p + rev p = k ^ 2

/-- The entry: a strictly increasing enumeration of exactly the primes `p` such that
`p + rev p` is a square. -/
theorem main :
    ∃ f : ℕ → ℕ, StrictMono f ∧
      (∀ n : ℕ, IsA059799 (f n)) ∧
      (∀ p : ℕ, IsA059799 p → ∃ n : ℕ, f n = p) := by
  sorry

end OMA.S_oeis_a059799
