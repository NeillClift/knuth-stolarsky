module

public import KnuthStolarsky

/-!
# Solution of the Knuth–Stolarsky challenge

The three hypotheses on c assemble exactly into KS.Endpoint.SiteChain.
KS.knuth_stolarsky proves KS.Endpoint.Target for each such chain.
-/

public section

/-- Knuth–Stolarsky for arbitrary addition chains of positive integers. -/
theorem KS.knuth_stolarsky_lower_bound :
    ∀ n : ℕ, 1 ≤ n → ∀ (r : ℕ) (c : ℕ → ℕ),
      c 0 = 1 → c r = n →
      (∀ i, 1 ≤ i → i ≤ r → ∃ j < i, ∃ k < i, c i = c j + c k) →
      Nat.log 2 n + Nat.clog 2 (Nat.digits 2 n).sum ≤ r := by
  intro n hn r c start finish parents
  exact KS.knuth_stolarsky n hn r c ⟨start, finish, parents⟩
