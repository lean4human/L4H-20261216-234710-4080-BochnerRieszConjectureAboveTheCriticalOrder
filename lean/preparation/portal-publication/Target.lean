import Mathlib

open scoped SchwartzMap InnerProductSpace
open FourierTransform
open MeasureTheory

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ∀ p : NNReal, 1 < p →
      ∀ δ : ℝ, max 0 ((n : ℝ) * |(1 / 2 : ℝ) - 1 / (p : ℝ)| - 1 / 2) < δ →
        let symbol (ξ : EuclideanSpace ℝ (Fin n)) : ℂ :=
          if ‖ξ‖ < 1 then ↑(Real.rpow (1 - ‖ξ‖ ^ (2 : ℕ)) δ) else 0
        let mean (f : SchwartzMap (EuclideanSpace ℝ (Fin n)) ℂ)
            (x : EuclideanSpace ℝ (Fin n)) : ℂ :=
          ∫ ξ, (𝓕 f ξ) * symbol ξ *
            Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (⟪x, ξ⟫_ℝ : ℂ))
        ∃ C : NNReal, 0 < C ∧
          ∀ f : SchwartzMap (EuclideanSpace ℝ (Fin n)) ℂ,
            eLpNorm (mean f) (p : ENNReal) volume ≤
              (C : ENNReal) * eLpNorm f (p : ENNReal) volume
