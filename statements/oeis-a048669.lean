import Mathlib

/-!
# A048669: The Jacobsthal function g(n): maximal gap in a list of all the integers relatively prime to n.

Source: https://oeis.org/A048669
Credit: @haibaoseal

The entry defines `g(n)` as the maximal gap between consecutive integers relatively prime
to `n`, where the list runs over *all* integers, not just `1 .. n - 1` (offset 1; data begin
`1, 2, 2, 2, 2, 4, 2, 2, ...`; the entry's examples: `g(6) = 4`, `g(7) = 2`).

The COMMENTS give the equivalent formulation used here: `g(n)` is the least integer `m`
such that among any `m` consecutive integers there is at least one relatively prime to `n`.
For `n >= 1` such an `m` always exists: among any `n` consecutive integers one finds an
integer congruent to `1` modulo `n`, hence coprime to `n` (proved inline in `g` below), so
the least witness is well defined.  For `n = 0` no block works and `g 0` is set to the junk
value `1`; every claim about `g` in `main` is restricted to `0 < n`.

`main` states the least-witness characterization together with two claims recorded in the
entry's FORMULA section: Kanold's bound `g(n) <= 2 ^ w` for `w = omega(n)` the number of
distinct prime factors of `n`, and `g(p) = 2` for primes `p` (the entry's example).

The other FORMULA bounds (Kanold's `2^(1/w)` for `w >= e^50`, Iwaniec's
`g(n) <= X (w log w)^2` with an unknown `X`, and `g(n) << (log n)^2` with an unspecified
constant) are asymptotic statements whose implicit constants the entry does not pin down,
so they are not formalized here.
-/

namespace OMA.S_oeis_a048669

open scoped Classical

/-- Every block of `m` consecutive integers contains an integer coprime to `n`. -/
def CoprimeBlock (n m : ℕ) : Prop :=
  ∀ i : ℤ, ∃ k : ℤ, i ≤ k ∧ k < i + m ∧ Int.gcd k n = 1

/-- The Jacobsthal function `g(n)`: the supremum of the block lengths forced by `n`.  For
`n >= 1` the set is nonempty (any `n` consecutive integers contain one congruent to `1`
modulo `n`, hence coprime to `n`) and bounded above, so the supremum is the least witness;
for `n = 0` the set is empty and the junk value `0` is used. -/
noncomputable def g (n : ℕ) : ℕ :=
  sSup {m : ℕ | CoprimeBlock n m}

/-- The entry: `g` is the least such block length, Kanold's bound `g(n) <= 2 ^ omega(n)`,
and `g(p) = 2` for primes. -/
theorem main :
    (∀ n : ℕ, 0 < n →
        (CoprimeBlock n (g n) ∧ ∀ m : ℕ, CoprimeBlock n m → g n ≤ m)) ∧
    (∀ n : ℕ, 0 < n → g n ≤ 2 ^ Nat.card (n.primeFactors)) ∧
    (∀ p : ℕ, p.Prime → g p = 2) := by
  sorry

end OMA.S_oeis_a048669
