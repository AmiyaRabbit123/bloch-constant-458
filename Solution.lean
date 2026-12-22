module

public import Bloch.Endpoint
public import Bloch.Replay

@[expose] public section

namespace C57a

theorem c57a_bloch_lower_bound :
    (458000 : ℝ) / 1000000 ≤ blochConst ∧
    Real.sqrt 3 / 4 + (19 : ℝ) / 1000 < blochConst ∧
    ∀ (F : ℂ → ℂ), DifferentiableOn ℂ F (Metric.ball 0 1) → deriv F 0 = 1 →
      ∀ R : ℝ, R < (458000 : ℝ) / 1000000 → HasSchlichtDisk F R :=
  c57a_bloch_lower_bound_proof Bloch.replay458

/-- A five-dimensional lower bound for the classical Bloch constant. -/
theorem bloch_458 : (229 : ℝ) / 500 ≤ blochConst :=
  bloch_458_of_checks Bloch.replay458

open Metric Set

theorem bloch_endpoint {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (ball 0 1))
    (hf0 : ‖deriv f 0‖ = 1) :
    ∃ (c : ℂ) (U : Set ℂ), IsOpen U ∧ U ⊆ ball 0 1 ∧ InjOn f U ∧
      f '' U = ball c ((229 : ℝ) / 500) :=
  bloch_endpoint_of_checks Bloch.replay458 hf hf0

end C57a
