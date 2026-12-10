import Mathlib

open PowerSeries Finset

/-- The summand of index n in the generating series of OEIS A246423. -/
noncomputable def hannaA246423Term (n : ℕ) : PowerSeries ℚ :=
  X ^ n * ((1 - 3 * X : PowerSeries ℚ) ^ (2 * n + 1))⁻¹ *
    (∑ k ∈ Finset.range (n + 1), C ((n.choose k : ℚ) ^ 2 * 2 ^ k) * X ^ k) *
    (∑ k ∈ Finset.range (n + 1), C ((n.choose k : ℚ) ^ 2 * 3 ^ k) * X ^ k)

/-- The coefficient of degree m uses the summands with indices at most m. -/
noncomputable def hannaA246423Series : PowerSeries ℚ :=
  mk fun m => coeff m (∑ n ∈ Finset.range (m + 1), hannaA246423Term n)

/-- Hanna's modulo four conjecture for OEIS A246423. -/
def wishpool_target_prop : Prop :=
  coeff 0 hannaA246423Series = 1 ∧
    ∀ n : ℕ, 0 < n →
      ∃ z : ℤ, coeff n hannaA246423Series = (z : ℚ) ∧
        (z ≡ 2 [ZMOD 4] ↔ ∃ k : ℕ, 2 ≤ k ∧ n = 2 ^ k) ∧
        ((¬ ∃ k : ℕ, 2 ≤ k ∧ n = 2 ^ k) → z ≡ 0 [ZMOD 4])
