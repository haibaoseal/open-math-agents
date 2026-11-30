import Mathlib

/-!
# A010846: Number of numbers <= n whose set of prime factors is a subset of the set of prime factors of n.

Source: https://oeis.org/A010846
Credit: @haibaoseal

The entry counts the positive integers `k <= n` whose set of prime factors is a subset of
the set of prime factors of `n` (offset 1; the data begin `1, 2, 2, 3, 2, 5, 2, 4, ...`;
the entry's example: `a(6) = 5`, the numbers `1, 2, 3, 4, 6`, since `5` introduces the new
prime factor `5`).

`a` is the defining count, with the empty prime-factor set of `1` a subset of everything
(`Nat.primeFactors 1 = ∅`), and `main` states the entry's FORMULA identity by Vladeta
Jovovic (Sep 13 2006): `a(n) = |{k <= n : k ∣ n ^ (tau(k) - 1)}|`, where `tau(k)` is the
number of divisors of `k`, written here as the cardinality of `Nat.divisors k`.  For
`k = 1` the exponent is `0`, so `k = 1` is always counted, matching `a(1) = 1`.

The further FORMULA identities (the Möbius sum of Benoit Cloitre and the floor identity of
Anthony Browne) record the same count; only the first is stated here.
-/

namespace OMA.S_oeis_a010846

/-- OEIS A010846: the number of `k <= n` whose prime factors are a subset of those of `n`. -/
noncomputable def a (n : ℕ) : ℕ :=
  Nat.card {k : ℕ // k ≤ n ∧ Nat.primeFactors k ⊆ Nat.primeFactors n}

/-- The Jovovic identity recorded in the entry. -/
theorem main :
    ∀ n : ℕ, 0 < n →
      a n = Nat.card {k : ℕ // k ≤ n ∧ k ∣ n ^ ((Nat.divisors k).card - 1)} := by
  sorry

end OMA.S_oeis_a010846
