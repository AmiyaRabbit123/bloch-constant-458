module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Basic.ENNReal.Real

/-!
# A lower bound of 0.458 for Bloch's constant

Comparator specification only. Neither Solution nor the audit imports this
module. The definitions of the radius and the constant follow G. Du, commit
7a8ab628ac24e9163af2b1da3bd5ecbca03a5081, CC BY-NC-SA 4.0. The first
statement describes the open disk directly without either definition.
-/

@[expose] public section

namespace C57a

/-- A holomorphic function with unit derivative norm has an injective sheet
whose image is exactly an open disk of radius 229/500. -/
theorem bloch_endpoint {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hf0 : ‖deriv f 0‖ = 1) :
    ∃ (c : ℂ) (U : Set ℂ), IsOpen U ∧ U ⊆ Metric.ball 0 1 ∧ Set.InjOn f U ∧
      f '' U = Metric.ball c ((229 : ℝ) / 500) := by
  sorry

def HasSchlichtDisk (F : ℂ → ℂ) (R : ℝ) : Prop :=
  ∃ (c : ℂ) (U : Set ℂ), IsOpen U ∧ U ⊆ Metric.ball 0 1 ∧ Set.InjOn F U ∧
    Metric.ball c R ⊆ F '' U

noncomputable def blochRadius (F : ℂ → ℂ) : ENNReal :=
  ⨆ (R : ℝ) (_ : HasSchlichtDisk F R), ENNReal.ofReal R

noncomputable def blochConst : ℝ :=
  (⨅ (F : ℂ → ℂ) (_ : DifferentiableOn ℂ F (Metric.ball 0 1)) (_ : deriv F 0 = 1),
    blochRadius F).toReal

/-- Lower bound for the classical Bloch constant; no equality is claimed. -/
theorem bloch_458 : (229 : ℝ) / 500 ≤ blochConst := by
  sorry

end C57a
