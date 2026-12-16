module

public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Log

/-!
# The Knuth–Stolarsky lower bound for addition chains

Start at 1 and form each new entry by adding two earlier entries. Equal
operands are allowed. The last entry is n and the number of additions is r.
There is no condition on entries past r, on monotonicity, on use of the
immediately preceding entry, or on the binary weights of intermediate values.

The sum of the base-two digits of n counts its ones. The bound is the floor
of the binary logarithm of n plus the ceiling of the binary logarithm of that
count. It holds for every chain, hence for a shortest chain. The case n = 1
includes the chain with no additions.

This statement follows @mattdorman’s formulation of Left to Solve problem
oeis-a003313, with the hypotheses written out. The proof is in Solution.
This module imports only the arithmetic definitions.
-/

public section

/-- Knuth–Stolarsky for arbitrary addition chains of positive integers. -/
theorem KS.knuth_stolarsky_lower_bound :
    ∀ n : ℕ, 1 ≤ n → ∀ (r : ℕ) (c : ℕ → ℕ),
      c 0 = 1 → c r = n →
      (∀ i, 1 ≤ i → i ≤ r → ∃ j < i, ∃ k < i, c i = c j + c k) →
      Nat.log 2 n + Nat.clog 2 (Nat.digits 2 n).sum ≤ r := by
  sorry
