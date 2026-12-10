import Mathlib.RingTheory.Polynomial.Content
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Prime.Int
import Mathlib.Data.Nat.Nth

open Polynomial
open scoped BigOperators

/-- Numerator over the full denominator in OEIS A248667. -/
noncomputable def KurkovA248667.sourcePolynomial (n : ℕ) : ℤ[X] :=
  ∑ j ∈ Finset.range n,
    ∏ i ∈ Finset.Ico (j + 1) n, (C (n : ℤ) * X + C (i : ℤ))

/-- The strictly increasing enumeration, indexed from one with an auxiliary zero. -/
def KurkovA248667.IsSourceSequence (a : ℕ → ℕ) : Prop :=
  a 0 = 0 ∧ StrictMono a ∧
    ∀ n : ℕ, (∃ k : ℕ, 0 < k ∧ a k = n) ↔
      0 < n ∧ (KurkovA248667.sourcePolynomial n).IsPrimitive

def wishpool_target_prop : Prop :=
  (∃ a : ℕ → ℕ, KurkovA248667.IsSourceSequence a) ∧
    ∀ a : ℕ → ℕ, KurkovA248667.IsSourceSequence a →
      ∀ k : ℕ, 0 < k → 1 < a k → ¬ Nat.Prime (a k) →
        ∃ i : ℕ, ∃ j : ℕ, 1 < i ∧ 1 < j ∧ a k = a i * a j
