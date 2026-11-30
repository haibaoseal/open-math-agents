import Mathlib

/-!
# A072251: (3*a(n)+1)/2^(2*n + 1) = 23-6*n.

Source: https://oeis.org/A072251
Credit: @haibaoseal

The entry is defined by its title relation and records the closed form
`a(n) = ((46 - 12n)4^n - 1)/3` (Don Reble, Oct 31 2005) and the recurrence
`a(0)=15, a(1)=45, a(2)=117, a(n)=9a(n-1)-24a(n-2)+16a(n-3)`.
`main` states the title relation for the sequence given by the closed form.
It is an exact integer identity: `3 * a n + 1 = (46 - 12n) * 4^n` and
`2 ^ (2n+1) * (23 - 6n) = (46 - 12n) * 4^n` (the data begin
`15, 45, 117, 213, -171, -4779, ...`).
-/

namespace OMA.S_oeis_a072251

/-- OEIS A072251, via the entry's closed form `a(n) = ((46 - 12n)4^n - 1)/3`. -/
def a (n : ℕ) : ℤ := ((46 - (12 : ℤ) * n) * (4 : ℤ) ^ n - 1) / 3

/-- The title relation of A072251. -/
theorem main : ∀ n : ℕ, 3 * a n + 1 = (2 : ℤ) ^ (2 * n + 1) * (23 - (6 : ℤ) * n) := by
  sorry

end OMA.S_oeis_a072251
