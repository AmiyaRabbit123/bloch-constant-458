module

public import Bloch.MainProof

/- Endpoint transfer adapted from the 0.4528 proof, using G. Du's analytic
   formalization. CC BY-NC-SA 4.0; see ../LICENSE. -/
@[expose] public section

open Metric Set

namespace C57a

-- Use the original sheet only over the desired open disk.
theorem HasSchlichtDisk.exact_image {f : ℂ → ℂ} {R : ℝ}
    (hd : HasSchlichtDisk f R) (hf : ContinuousOn f (ball 0 1)) :
    ∃ (c : ℂ) (U : Set ℂ), IsOpen U ∧ U ⊆ ball 0 1 ∧ InjOn f U ∧ f '' U = ball c R := by
  obtain ⟨c, V, ho, hs, hi, hb⟩ := hd
  refine ⟨c, V ∩ f ⁻¹' (ball c R), (hf.mono hs).isOpen_inter_preimage ho isOpen_ball,
    fun _ h => hs h.1, hi.mono inter_subset_left, ?_⟩
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact hx.2
  · intro hy
    obtain ⟨x, hx, rfl⟩ := hb hy
    exact ⟨x, ⟨hx, hy⟩, rfl⟩

-- Pull back a normalized disk through a disk automorphism and an affine change.
private theorem lift_disk {f : ℂ → ℂ} {a b : ℂ} {R : ℝ}
    (ha : ‖a‖ < 1) (hb : b ≠ 0)
    (hd : HasSchlichtDisk (fun z => (f (mobiusDisk a z) - f a) / b) (R / ‖b‖)) :
    HasSchlichtDisk f R := by
  obtain ⟨c, V, ho, hs, hi, hcover⟩ := hd
  refine ⟨b*c + f a, mobiusDisk a '' V, isOpen_mobiusDisk_image ha ho hs,
    fun _ ⟨z, hz, e⟩ => e ▸ mobiusDisk_mapsTo_ball ha (hs hz), ?_, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩ h
    exact congrArg (mobiusDisk a) (hi hz hw (by dsimp only; rw [h]))
  · intro y hy
    have hm : (y - f a) / b ∈ ball c (R / ‖b‖) := by
      rw [mem_ball_iff_norm] at hy ⊢
      rw [show (y - f a) / b - c = (y - (b*c + f a)) / b by field_simp; ring, norm_div]
      exact div_lt_div_of_pos_right hy (norm_pos_iff.mpr hb)
    obtain ⟨z, hz, he⟩ := hcover hm
    refine ⟨mobiusDisk a z, ⟨z, hz, rfl⟩, ?_⟩
    exact sub_left_inj.mp ((div_left_inj₀ hb).mp he)

/-- The normalized class needs the endpoint only in the non-expanding case. -/
theorem endpoint_of_blochClass {R : ℝ} (hR : 0 < R)
    (hB : ∀ G : ℂ → ℂ, InBlochClass G → HasSchlichtDisk G R)
    {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (ball 0 1)) (hf0 : ‖deriv f 0‖ = 1) :
    HasSchlichtDisk f R := by
  by_cases h : ∀ z ∈ ball (0 : ℂ) 1, (1 - ‖z‖ ^ 2) * ‖deriv f z‖ ≤ 1
  · let G := fun z => (f z - f 0) / deriv f 0
    have hb : deriv f 0 ≠ 0 := norm_ne_zero_iff.mp (by rw [hf0]; norm_num)
    have hG : ∀ z ∈ ball (0 : ℂ) 1, HasDerivAt G (deriv f z / deriv f 0) z := by
      intro z hz
      exact ((hf.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt.sub_const (f 0)).div_const _
    have hclass : InBlochClass G := by
      refine ⟨fun z hz => (hG z hz).differentiableAt.differentiableWithinAt, by simp [G], ?_, ?_⟩
      · rw [(hG 0 (mem_ball_self zero_lt_one)).deriv, div_self hb]
      · intro z hz
        rw [(hG z hz).deriv, norm_div, hf0, div_one]
        exact h z hz
    apply lift_disk (a := 0) (by simp) hb
    simpa [mobiusDisk, hf0, G] using hB G hclass
  · push Not at h
    obtain ⟨a, ha, hgt⟩ := h
    have ha' := mem_ball_zero_iff.mp ha
    let b : ℂ := deriv f a * ((1 - ‖a‖ ^ 2 : ℝ) : ℂ)
    have hb1 : 1 < ‖b‖ := by
      have hn : 0 ≤ 1 - ‖a‖ ^ 2 := by nlinarith [norm_nonneg a]
      unfold b
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hn, mul_comm]
      exact hgt
    have hb : b ≠ 0 := norm_ne_zero_iff.mp (by linarith)
    let G := fun z => (f (mobiusDisk a z) - f a) / b
    have hG : DifferentiableOn ℂ G (ball 0 1) :=
      ((hf.comp (differentiableOn_mobiusDisk ha') (mobiusDisk_mapsTo_ball ha')).sub_const _).div_const _
    have hG0 : deriv G 0 = 1 := by
      have hd := hasDerivAt_mobiusDisk ha' (w := 0) (by simp)
      have hf' : HasDerivAt f (deriv f a) (mobiusDisk a 0) := by
        simpa [mobiusDisk] using (hf.differentiableAt (isOpen_ball.mem_nhds ha)).hasDerivAt
      have hc := (((hf'.comp 0 hd).sub_const (f a)).div_const b).deriv
      rw [show deriv G 0 = _ from hc]
      apply (div_eq_one_iff_eq hb).mpr
      simp [b]
    exact lift_disk ha' hb (hasSchlichtDisk_of_blochClass hR hB hG hG0 (div_lt_self hR hb1))

theorem bloch_endpoint_of_checks (ok : Bloch.Checked458) {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (ball 0 1))
    (hf0 : ‖deriv f 0‖ = 1) :
    ∃ (c : ℂ) (U : Set ℂ), IsOpen U ∧ U ⊆ ball 0 1 ∧ InjOn f U ∧
      f '' U = ball c ((229 : ℝ) / 500) := by
  rw [show (229 : ℝ) / 500 = 458000 / 1000000 by norm_num]
  exact (endpoint_of_blochClass (by norm_num) (blochClass_hasSchlichtDisk ok) hf hf0).exact_image hf.continuousOn

end C57a
