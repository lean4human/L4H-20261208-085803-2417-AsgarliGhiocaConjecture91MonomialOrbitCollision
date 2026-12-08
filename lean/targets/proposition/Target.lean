import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Set.Finite.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.Logic.Function.Iterate

open scoped Function

/-- Asgarli–Ghioca Conjecture 9.1, arXiv:2508.06279v2, equation (9.0.1). -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (d : ℕ), 2 ≤ d →
    (∀ k : ℕ, d ≠ p ^ k) →
    ∀ α₁ α₂ β : AlgebraicClosure (ZMod p),
      Set.Infinite {parameter : AlgebraicClosure (ZMod p) |
        ∃ m n : ℕ, 0 < m ∧ 0 < n ∧
          ((fun z => z ^ d + parameter)^[m]) α₁ = β ∧
          ((fun z => z ^ d + parameter)^[n]) α₂ = β}
