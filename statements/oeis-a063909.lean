import Mathlib

/-!
# A063909: Primes p such that 2*p - 5 is also prime.

Source: https://oeis.org/A063909
Credit: @haibaoseal

The entry enumerates, in increasing order, the primes `p` for which `2 * p - 5` is prime
(offset 1: the data begin `5, 11, 17, 23, 29, 47, ...`).  Note that for `p = 2` the value
`2 * p - 5` truncates to `0` and for `p = 3` to `1` in the arithmetic below, neither of which
is prime, matching the data (the smallest term is `5`).

`main` states exactly that: there is a strictly increasing enumeration `f` of precisely those
primes, and every term is congruent to `5` mod `6` (the entry's comment by Zak Seidov,
Jan 07 2014; for `p` an odd prime with `2 * p - 5` prime we have `p > 3`, so `p = 6k - 1`).
-/

namespace OMA.S_oeis_a063909

/-- The membership predicate of A063909. -/
def IsA063909 (p : ℕ) : Prop := p.Prime ∧ Nat.Prime (2 * p - 5)

/-- The entry: a strictly increasing enumeration of exactly the primes `p` with `2 * p - 5`
prime, every term congruent to `5` mod `6`. -/
theorem main :
    ∃ f : ℕ → ℕ, StrictMono f ∧
      (∀ n : ℕ, IsA063909 (f n) ∧ f n % 6 = 5) ∧
      (∀ p : ℕ, IsA063909 p → ∃ n : ℕ, f n = p) := by
  sorry

end OMA.S_oeis_a063909
