module

public import Bloch.Rounding
public import Bloch.GeoArith
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

@[expose] public section

namespace C57a.Bloch

open Complex Metric Set Filter Topology Real


set_option maxHeartbeats 2000000
set_option maxRecDepth 5000

lemma fourth_norm {F : ℂ → ℂ} (hF : InBlochClass F) :
    ‖taylorCoeff (deriv F) 4‖ ≤ 27 / 4 := by
  have h := bloch_coeff_cauchy_sq hF (k := 4) (by decide)
  norm_num at h
  nlinarith

lemma fourth_slope (m : MinorantBound) (h : normCeil m.p4 m.q4 ≤ m.p4n) :
    ‖(⟨qVal m.p4, qVal m.q4⟩ : ℂ)‖ ≤ (m.p4n : ℝ) / (Q_NAT : ℝ) := by
  have heq : (⟨qVal m.p4, qVal m.q4⟩ : ℂ) =
      (⟨(m.p4 : ℝ), (m.q4 : ℝ)⟩ : ℂ) / (Q_NAT : ℝ) := by
    apply Complex.ext <;> simp [qVal]
  rw [heq, norm_div, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  exact div_le_div_of_nonneg_right ((normCeil_ge_norm _ _).trans (by exact_mod_cast h)) (by positivity)

lemma checkSingleArc_sound {bkList : List Nat} (hbk : checkCauchyList bkList = true)
    {tanFn : Nat → Nat} (ht : checkTanFn tanFn = true)
    {minFn : Nat → MinorantBound} {nMins : Nat}
    (hMins : ∀ i, i < nMins → ∃ K cd sd ptsBlks, checkMinorant bkList K cd sd ptsBlks (minFn i) = true)
    (hFour : ∀ i, i < nMins → normCeil (minFn i).p4 (minFn i).q4 ≤ (minFn i).p4n)
    {cx cy : Int} {a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H : BoxRat}
    (hdA2 : a2L.den = a2H.den ∧ 0 < a2L.den)
    (hdU3 : u3L.den = u3H.den ∧ 0 < u3L.den)
    (hdV3 : v3L.den = v3H.den ∧ 0 < v3L.den)
    (hdU4 : u4L.den = u4H.den ∧ 0 < u4L.den)
    (hdV4 : v4L.den = v4H.den ∧ 0 < v4L.den)
    {a2MaxQ a3MaxQ a4MaxQ cNormQ j0 j1 mc : Nat} {targetHiQ : Int}
    (hj01 : j0 ≤ j1) (hj_lt90 : j1 < j0 + 360)
    (harc : checkSingleArc tanFn minFn nMins cx cy a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H a2MaxQ a3MaxQ a4MaxQ cNormQ targetHiQ j0 j1 mc = true)
    (htarg : (targetNum : ℝ) / (targetDen : ℝ) ≤ qVal targetHiQ)
    (htarg_pos : -Q_INT * 100 < targetHiQ)
    {F : ℂ → ℂ} (hF : InBlochClass F)
    (ha2im : (taylorCoeff (deriv F) 2).im = 0)
    (ha3le : ‖taylorCoeff (deriv F) 3‖ ≤ 331 / 100)
    (ha2L : boxRatVal a2L ≤ (taylorCoeff (deriv F) 2).re)
    (ha2H : (taylorCoeff (deriv F) 2).re ≤ boxRatVal a2H)
    (hu3L : boxRatVal u3L ≤ (taylorCoeff (deriv F) 3).re)
    (hu3H : (taylorCoeff (deriv F) 3).re ≤ boxRatVal u3H)
    (hv3L : boxRatVal v3L ≤ (taylorCoeff (deriv F) 3).im)
    (hv3H : (taylorCoeff (deriv F) 3).im ≤ boxRatVal v3H)
    (hu4L : boxRatVal u4L ≤ (taylorCoeff (deriv F) 4).re)
    (hu4H : (taylorCoeff (deriv F) 4).re ≤ boxRatVal u4H)
    (hv4L : boxRatVal v4L ≤ (taylorCoeff (deriv F) 4).im)
    (hv4H : (taylorCoeff (deriv F) 4).im ≤ boxRatVal v4H)
    (ha2b : |(taylorCoeff (deriv F) 2).re| ≤ (a2MaxQ : ℝ) / (Q_NAT : ℝ))
    (ha3b : Real.sqrt ((taylorCoeff (deriv F) 3).re ^ 2 + (taylorCoeff (deriv F) 3).im ^ 2) ≤ (a3MaxQ : ℝ) / (Q_NAT : ℝ))
    (ha4b : Real.sqrt ((taylorCoeff (deriv F) 4).re ^ 2 + (taylorCoeff (deriv F) 4).im ^ 2) ≤ (a4MaxQ : ℝ) / (Q_NAT : ℝ))
    (hcb : Real.sqrt (((cx : ℝ) / (cDen : ℝ)) ^ 2 + ((cy : ℝ) / (cDen : ℝ)) ^ 2) ≤ (cNormQ : ℝ) / (Q_NAT : ℝ)) :
    let c : ℂ := ((cx : ℝ) / (cDen : ℝ)) + ((cy : ℝ) / (cDen : ℝ)) * I
    ∀ θ ∈ Icc (gridAngle tanFn j0) (gridAngle tanFn j1),
      (targetNum : ℝ) / (targetDen : ℝ) ≤ ‖F (((1 / Real.sqrt 3 : ℝ) : ℂ) * Complex.exp ((θ : ℂ) * I)) - c‖ := by
  intro c θ hθ
  unfold checkSingleArc at harc
  dsimp only at harc
  set ri := mc / 2
  set conj := (mc % 2) == 1
  by_cases hri : ri ≥ nMins
  · simp [hri] at harc
  · simp only [hri, ↓reduceIte] at harc
    have hri_lt : ri < nMins := by omega
    obtain ⟨K, cd, sd, ptsBlks, hmin⟩ := hMins ri hri_lt
    set m := minFn ri
    have hgp0 := gridPoint_cos_sin (tanFn := tanFn) j0
    have hgp1 := gridPoint_cos_sin (tanFn := tanFn) j1
    cases hp0 : gridPoint tanFn j0 with
    | mk u0x r0 =>
      rcases r0 with ⟨u0y, d0⟩
      rw [hp0] at harc hgp0; dsimp only at harc hgp0
      cases hp1 : gridPoint tanFn j1 with
      | mk u1x r1 =>
        rcases r1 with ⟨u1y, d1⟩
        rw [hp1] at harc hgp1; dsimp only at harc hgp1
        set dd : Int := Int.ofNat (d0 * d1)
        set dot : Int := u0x * u1x + u0y * u1y
        by_cases hdot_bad : (dot ≤ 0 || dd ≤ dot) = true
        · simp [hdot_bad] at harc
        · simp only [hdot_bad, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at harc
          have hdot_pos : 0 < dot := by
            have : ¬(dot ≤ 0 ∨ dd ≤ dot) := by simpa [Bool.or_eq_true] using hdot_bad
            omega
          have hdot_lt : dot < dd := by
            have : ¬(dot ≤ 0 ∨ dd ≤ dot) := by simpa [Bool.or_eq_true] using hdot_bad
            omega
          have hQ : (0 : ℝ) < (Q_NAT : ℝ) := Q_NAT_pos_r
          set θ0 := gridAngle tanFn j0
          set θ1 := gridAngle tanFn j1
          have hθ01 : θ0 ≤ θ1 := gridAngle_mono ht hj01
          have hθ_lt_halfpi : θ1 - θ0 < Real.pi / 2 := by
            have hlt := gridAngle_strictMono ht hj_lt90
            rw [gridAngle_add_90] at hlt
            linarith
          have hcos_diff : Real.cos (θ1 - θ0) = (dot : ℝ) / (dd : ℝ) := by
            rw [Real.cos_sub, ← hgp1.2.1, ← hgp0.2.1, ← hgp1.2.2, ← hgp0.2.2]
            simp only [dot, dd, Int.ofNat_eq_natCast, Int.cast_natCast, Nat.cast_mul, Int.cast_add, Int.cast_mul]
            have hd0 : (d0 : ℝ) ≠ 0 := hgp0.1.ne'
            have hd1 : (d1 : ℝ) ≠ 0 := hgp1.1.ne'
            field_simp [hd0, hd1]
          have hms := checkMinorant_sound hbk hmin hF ha3le
          obtain ⟨_, _, hdir_m, hp2n_m, hp3n_m, _⟩ := hms
          have hcd_dd := arcMinorantFn_contDiff_and_dd m conj cx cy
            (taylorCoeff (deriv F) 2).re (taylorCoeff (deriv F) 3).re (taylorCoeff (deriv F) 3).im (taylorCoeff (deriv F) 4).re (taylorCoeff (deriv F) 4).im
            hdir_m hp2n_m hp3n_m (fourth_slope m (hFour ri hri_lt)) ha2b ha3b ha4b hcb
          set k2Q := cNormQ + divCeilNat (4 * a2MaxQ * m.p2n) Q_NAT + divCeilNat (9 * a3MaxQ * m.p3n) Q_NAT + divCeilNat (16 * a4MaxQ * m.p4n) Q_NAT
          set t2Num := (dd - dot).toNat
          set t2Den := (dd + dot).toNat
          set penQ : Int := Int.ofNat (divCeilNat (k2Q * t2Num) (2 * t2Den))
          set v0 := evalMinorantOnBox m conj cx cy u0x u0y d0 a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H
          set v1 := evalMinorantOnBox m conj cx cy u1x u1y d1 a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H
          have hvmin_ge : targetHiQ ≤ (if v0 ≤ v1 then v0 else v1) - penQ := harc
          have hpen_nn : 0 ≤ penQ := Int.natCast_nonneg _
          have hv0_gt : -Q_INT * 100 < v0 := by
            by_cases hle : v0 ≤ v1 <;> simp only [hle, ↓reduceIte] at hvmin_ge <;> omega
          have hv1_gt : -Q_INT * 100 < v1 := by
            by_cases hle : v0 ≤ v1 <;> simp only [hle, ↓reduceIte] at hvmin_ge <;> omega
          have hd0_pos : 0 < d0 := by exact_mod_cast hgp0.1
          have hd1_pos : 0 < d1 := by exact_mod_cast hgp1.1
          have ha2_abs : |(taylorCoeff (deriv F) 2).re| ≤ 1 :=
            le_trans (Complex.abs_re_le_norm _) (bloch_coeff_two_norm_le_one hF)
          have hu3_abs : |(taylorCoeff (deriv F) 3).re| ≤ 331 / 100 :=
            le_trans (Complex.abs_re_le_norm _) ha3le
          have hv3_abs : |(taylorCoeff (deriv F) 3).im| ≤ 331 / 100 :=
            le_trans (Complex.abs_im_le_norm _) ha3le
          have hu4_abs : |(taylorCoeff (deriv F) 4).re| ≤ 27 / 4 :=
            le_trans (Complex.abs_re_le_norm _) (fourth_norm hF)
          have hv4_abs : |(taylorCoeff (deriv F) 4).im| ≤ 27 / 4 :=
            le_trans (Complex.abs_im_le_norm _) (fourth_norm hF)
          have hev0 := evalMinorantOnBox_sound m conj cx cy u0x u0y d0 hd0_pos hdir_m hgp0.2.1 hgp0.2.2
            hdA2 hdU3 hdV3 hdU4 hdV4 ha2L ha2H ha2_abs hu3L hu3H hu3_abs hv3L hv3H hv3_abs hu4L hu4H hu4_abs hv4L hv4H hv4_abs hv0_gt
          have hev1 := evalMinorantOnBox_sound m conj cx cy u1x u1y d1 hd1_pos hdir_m hgp1.2.1 hgp1.2.2
            hdA2 hdU3 hdV3 hdU4 hdV4 ha2L ha2H ha2_abs hu3L hu3H hu3_abs hv3L hv3H hv3_abs hu4L hu4H hu4_abs hv4L hv4H hv4_abs hv1_gt
          have hmin_le : qVal (if v0 ≤ v1 then v0 else v1) ≤
              min (arcMinorantFn m conj cx cy (taylorCoeff (deriv F) 2).re (taylorCoeff (deriv F) 3).re (taylorCoeff (deriv F) 3).im (taylorCoeff (deriv F) 4).re (taylorCoeff (deriv F) 4).im θ0)
                  (arcMinorantFn m conj cx cy (taylorCoeff (deriv F) 2).re (taylorCoeff (deriv F) 3).re (taylorCoeff (deriv F) 3).im (taylorCoeff (deriv F) 4).re (taylorCoeff (deriv F) 4).im θ1) := by
            apply le_min
            · by_cases hle : v0 ≤ v1
              · simp only [hle, ↓reduceIte]; exact hev0
              · simp only [hle, ↓reduceIte]
                have : qVal v1 ≤ qVal v0 := div_le_div_of_nonneg_right (by exact_mod_cast (le_of_not_ge hle)) hQ.le
                exact le_trans this hev0
            · by_cases hle : v0 ≤ v1
              · simp only [hle, ↓reduceIte]
                have : qVal v0 ≤ qVal v1 := div_le_div_of_nonneg_right (by exact_mod_cast hle) hQ.le
                exact le_trans this hev1
              · simp only [hle, ↓reduceIte]; exact hev1
          have hchord := concave_chord_bound hcd_dd.1 hθ01 (by positivity) (fun t _ => hcd_dd.2 t) hθ
          have hle_norm := arcMinorantFn_le_norm hbk hmin conj cx cy hF ha2im ha3le θ
          have hhalf_sq : ((θ1 - θ0) / 2) ^ 2 ≤ (t2Num : ℝ) / (t2Den : ℝ) := by
            have hhalf_pos : 0 ≤ (θ1 - θ0) / 2 := by linarith
            have hhalf_lt : (θ1 - θ0) / 2 < Real.pi / 2 := by linarith [Real.pi_pos]
            have hha := half_angle_sq_le_one_sub_cos_div hhalf_pos hhalf_lt
            have h2h : 2 * ((θ1 - θ0) / 2) = θ1 - θ0 := by ring
            rw [h2h, hcos_diff] at hha
            have hdd_pos : (0 : ℝ) < (dd : ℝ) := by
              have : 0 < dd := by omega
              exact_mod_cast this
            have hsum_pos : (0 : ℝ) < (dd : ℝ) + (dot : ℝ) := by
              have : 0 < dd + dot := by omega
              exact_mod_cast this
            have ht2Num_r : (t2Num : ℝ) = (dd : ℝ) - (dot : ℝ) := by
              have h1 : (t2Num : Int) = dd - dot := Int.toNat_of_nonneg (by omega)
              have h2 : ((t2Num : Int) : ℝ) = ((dd - dot : Int) : ℝ) := by exact_mod_cast h1
              simpa [Int.cast_sub] using h2
            have ht2Den_r : (t2Den : ℝ) = (dd : ℝ) + (dot : ℝ) := by
              have h1 : (t2Den : Int) = dd + dot := Int.toNat_of_nonneg (by omega)
              have h2 : ((t2Den : Int) : ℝ) = ((dd + dot : Int) : ℝ) := by exact_mod_cast h1
              simpa [Int.cast_add] using h2
            have hrat : (1 - (dot : ℝ) / (dd : ℝ)) / (1 + (dot : ℝ) / (dd : ℝ)) = (t2Num : ℝ) / (t2Den : ℝ) := by
              rw [ht2Num_r, ht2Den_r]; field_simp [hdd_pos.ne', hsum_pos.ne']
            rwa [hrat] at hha
          have hpen_le : ((k2Q : ℝ) / (Q_NAT : ℝ)) / 2 * ((θ1 - θ0) / 2) ^ 2 ≤ qVal penQ := by
            have ht2Den_pos : 0 < 2 * t2Den := by
              have : 0 < dd + dot := by omega
              omega
            have ht2Den_r : (0 : ℝ) < (t2Den : ℝ) := by
              have : 0 < t2Den := by omega
              exact_mod_cast this
            have hceil := divCeilNat_spec (k2Q * t2Num) (2 * t2Den) ht2Den_pos
            have h1 : ((k2Q : ℝ) / (Q_NAT : ℝ)) / 2 * ((θ1 - θ0) / 2) ^ 2 ≤
                ((k2Q : ℝ) / (Q_NAT : ℝ)) / 2 * ((t2Num : ℝ) / (t2Den : ℝ)) :=
              mul_le_mul_of_nonneg_left hhalf_sq (by positivity)
            have h2 : ((k2Q : ℝ) / (Q_NAT : ℝ)) / 2 * ((t2Num : ℝ) / (t2Den : ℝ)) ≤ qVal penQ := by
              simp only [qVal, penQ, Int.ofNat_eq_natCast, Int.cast_natCast]
              have hcr : (k2Q : ℝ) * (t2Num : ℝ) ≤ (divCeilNat (k2Q * t2Num) (2 * t2Den) : ℝ) * (2 * (t2Den : ℝ)) := by
                simpa [Nat.cast_mul, Nat.cast_ofNat] using hceil
              have hlhs : ((k2Q : ℝ) / (Q_NAT : ℝ)) / 2 * ((t2Num : ℝ) / (t2Den : ℝ)) =
                  ((k2Q : ℝ) * (t2Num : ℝ)) / ((Q_NAT : ℝ) * (2 * (t2Den : ℝ))) := by ring
              rw [hlhs, div_le_div_iff₀ (mul_pos hQ (by positivity)) hQ]
              linarith only [mul_le_mul_of_nonneg_right hcr hQ.le]
            exact le_trans h1 h2
          have hvmin_r : qVal targetHiQ ≤ qVal (if v0 ≤ v1 then v0 else v1) - qVal penQ := by
            unfold qVal
            rw [← sub_div, div_le_div_iff_of_pos_right hQ]
            have h1 : (targetHiQ : ℝ) ≤ (((if v0 ≤ v1 then v0 else v1) - penQ : Int) : ℝ) := by exact_mod_cast hvmin_ge
            simpa [Int.cast_sub] using h1
          linarith

lemma checkArcs_sound {bkList : List Nat} (hbk : checkCauchyList bkList = true)
    {tanFn : Nat → Nat} (ht : checkTanFn tanFn = true)
    {minFn : Nat → MinorantBound} {nMins : Nat}
    (hMins : ∀ i, i < nMins → ∃ K cd sd ptsBlks, checkMinorant bkList K cd sd ptsBlks (minFn i) = true)
    (hFour : ∀ i, i < nMins → normCeil (minFn i).p4 (minFn i).q4 ≤ (minFn i).p4n)
    {cx cy : Int} {a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H : BoxRat}
    (hdA2 : a2L.den = a2H.den ∧ 0 < a2L.den)
    (hdU3 : u3L.den = u3H.den ∧ 0 < u3L.den)
    (hdV3 : v3L.den = v3H.den ∧ 0 < v3L.den)
    (hdU4 : u4L.den = u4H.den ∧ 0 < u4L.den)
    (hdV4 : v4L.den = v4H.den ∧ 0 < v4L.den)
    {a2MaxQ a3MaxQ a4MaxQ cNormQ : Nat} {targetHiQ : Int}
    (htarg : (targetNum : ℝ) / (targetDen : ℝ) ≤ qVal targetHiQ)
    (htarg_pos : -Q_INT * 100 < targetHiQ)
    {F : ℂ → ℂ} (hF : InBlochClass F)
    (ha2im : (taylorCoeff (deriv F) 2).im = 0)
    (ha3le : ‖taylorCoeff (deriv F) 3‖ ≤ 331 / 100)
    (ha2L : boxRatVal a2L ≤ (taylorCoeff (deriv F) 2).re)
    (ha2H : (taylorCoeff (deriv F) 2).re ≤ boxRatVal a2H)
    (hu3L : boxRatVal u3L ≤ (taylorCoeff (deriv F) 3).re)
    (hu3H : (taylorCoeff (deriv F) 3).re ≤ boxRatVal u3H)
    (hv3L : boxRatVal v3L ≤ (taylorCoeff (deriv F) 3).im)
    (hv3H : (taylorCoeff (deriv F) 3).im ≤ boxRatVal v3H)
    (hu4L : boxRatVal u4L ≤ (taylorCoeff (deriv F) 4).re)
    (hu4H : (taylorCoeff (deriv F) 4).re ≤ boxRatVal u4H)
    (hv4L : boxRatVal v4L ≤ (taylorCoeff (deriv F) 4).im)
    (hv4H : (taylorCoeff (deriv F) 4).im ≤ boxRatVal v4H)
    (ha2b : |(taylorCoeff (deriv F) 2).re| ≤ (a2MaxQ : ℝ) / (Q_NAT : ℝ))
    (ha3b : Real.sqrt ((taylorCoeff (deriv F) 3).re ^ 2 + (taylorCoeff (deriv F) 3).im ^ 2) ≤ (a3MaxQ : ℝ) / (Q_NAT : ℝ))
    (ha4b : Real.sqrt ((taylorCoeff (deriv F) 4).re ^ 2 + (taylorCoeff (deriv F) 4).im ^ 2) ≤ (a4MaxQ : ℝ) / (Q_NAT : ℝ))
    (hcb : Real.sqrt (((cx : ℝ) / (cDen : ℝ)) ^ 2 + ((cy : ℝ) / (cDen : ℝ)) ^ 2) ≤ (cNormQ : ℝ) / (Q_NAT : ℝ)) :
    ∀ (mcs : List Nat) (idx : Nat),
      checkArcs tanFn minFn nMins cx cy a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H a2MaxQ a3MaxQ a4MaxQ cNormQ targetHiQ idx mcs = true →
      let c : ℂ := ((cx : ℝ) / (cDen : ℝ)) + ((cy : ℝ) / (cDen : ℝ)) * I
      ∀ θ ∈ Ico (gridAngle tanFn idx) (gridAngle tanFn 1440),
        (targetNum : ℝ) / (targetDen : ℝ) ≤ ‖F (((1 / Real.sqrt 3 : ℝ) : ℂ) * Complex.exp ((θ : ℂ) * I)) - c‖ := by
  intro mcs
  induction mcs with
  | nil =>
    intro idx h c θ hθ
    simp only [checkArcs, decide_eq_true_eq] at h
    subst idx
    exact False.elim (not_lt_of_ge hθ.1 hθ.2)
  | cons w rest ih =>
    intro idx h c θ hθ
    simp only [checkArcs, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨hl, hu⟩, harc⟩, hs⟩ := h
    by_cases hlt : θ < gridAngle tanFn (w / 512)
    · exact checkSingleArc_sound hbk ht hMins hFour hdA2 hdU3 hdV3 hdU4 hdV4 hl hu harc htarg htarg_pos hF
        ha2im ha3le ha2L ha2H hu3L hu3H hv3L hv3H hu4L hu4H hv4L hv4H ha2b ha3b ha4b hcb θ ⟨hθ.1, hlt.le⟩
    · exact ih (w / 512) hs θ ⟨le_of_not_gt hlt, hθ.2⟩

theorem checkLeafBox_sound {bkList : List Nat} (hbk : checkCauchyList bkList = true)
    {tanFn : Nat → Nat} (ht : checkTanFn tanFn = true)
    {minFn : Nat → MinorantBound} {nMins : Nat}
    (hMins : ∀ i, i < nMins → ∃ K cd sd ptsBlks, checkMinorant bkList K cd sd ptsBlks (minFn i) = true)
    (hFour : ∀ i, i < nMins → normCeil (minFn i).p4 (minFn i).q4 ≤ (minFn i).p4n)
    {cx cy : Int} {blocks : List Nat}
    {a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H : BoxRat}
    (hdA2 : a2L.den = a2H.den ∧ 0 < a2L.den)
    (hdU3 : u3L.den = u3H.den ∧ 0 < u3L.den)
    (hdV3 : v3L.den = v3H.den ∧ 0 < v3L.den)
    (hdU4 : u4L.den = u4H.den ∧ 0 < u4L.den)
    (hdV4 : v4L.den = v4H.den ∧ 0 < v4L.den)
    (hLeaf : checkLeafBox tanFn minFn nMins cx cy blocks a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H = true)
    {F : ℂ → ℂ} (hF : InBlochClass F)
    (ha2im : (taylorCoeff (deriv F) 2).im = 0)
    (ha3le : ‖taylorCoeff (deriv F) 3‖ ≤ 331 / 100)
    (hOrig : ∀ z ∈ sphere (0 : ℂ) (1 / Real.sqrt 3), (rhoOriginScaled : ℝ) / (cDen : ℝ) ≤ ‖F z‖)
    (ha2L : boxRatVal a2L ≤ (taylorCoeff (deriv F) 2).re)
    (ha2H : (taylorCoeff (deriv F) 2).re ≤ boxRatVal a2H)
    (hu3L : boxRatVal u3L ≤ (taylorCoeff (deriv F) 3).re)
    (hu3H : (taylorCoeff (deriv F) 3).re ≤ boxRatVal u3H)
    (hv3L : boxRatVal v3L ≤ (taylorCoeff (deriv F) 3).im)
    (hv3H : (taylorCoeff (deriv F) 3).im ≤ boxRatVal v3H)
    (hu4L : boxRatVal u4L ≤ (taylorCoeff (deriv F) 4).re)
    (hu4H : (taylorCoeff (deriv F) 4).re ≤ boxRatVal u4H)
    (hv4L : boxRatVal v4L ≤ (taylorCoeff (deriv F) 4).im)
    (hv4H : (taylorCoeff (deriv F) 4).im ≤ boxRatVal v4H) :
    HasSchlichtDisk F ((targetNum : ℝ) / (targetDen : ℝ)) := by
  unfold checkLeafBox at hLeaf
  dsimp only at hLeaf
  by_cases hrad_bad : cx * cx + cy * cy ≥ rhoOriginScaled * rhoOriginScaled
  · simp [hrad_bad] at hLeaf
  · simp only [hrad_bad, ↓reduceIte] at hLeaf
    have hQ : (0 : ℝ) < (Q_NAT : ℝ) := Q_NAT_pos_r
    have hcD : (0 : ℝ) < (cDen : ℝ) := cDen_pos_r
    set a2MaxQ := boxMaxAbsQ a2L a2H
    set u3MaxQ := boxMaxAbsQ u3L u3H
    set v3MaxQ := boxMaxAbsQ v3L v3H
    set a3MaxQ := normCeil (Int.ofNat u3MaxQ) (Int.ofNat v3MaxQ)
    set u4MaxQ := boxMaxAbsQ u4L u4H
    set v4MaxQ := boxMaxAbsQ v4L v4H
    set a4MaxQ := normCeil (Int.ofNat u4MaxQ) (Int.ofNat v4MaxQ)
    set cNormQ := divCeilNat (normCeil cx cy * Q_NAT) cDen.toNat
    set targetHiQ : Int := Int.ofNat (divCeilNat (targetNum.toNat * Q_NAT) targetDen.toNat)
    have ha2b : |(taylorCoeff (deriv F) 2).re| ≤ (a2MaxQ : ℝ) / (Q_NAT : ℝ) :=
      boxMaxAbsQ_spec a2L a2H hdA2.1 hdA2.2 ha2L ha2H
    have hu3b : |(taylorCoeff (deriv F) 3).re| ≤ (u3MaxQ : ℝ) / (Q_NAT : ℝ) :=
      boxMaxAbsQ_spec u3L u3H hdU3.1 hdU3.2 hu3L hu3H
    have hv3b : |(taylorCoeff (deriv F) 3).im| ≤ (v3MaxQ : ℝ) / (Q_NAT : ℝ) :=
      boxMaxAbsQ_spec v3L v3H hdV3.1 hdV3.2 hv3L hv3H
    have ha3b : Real.sqrt ((taylorCoeff (deriv F) 3).re ^ 2 + (taylorCoeff (deriv F) 3).im ^ 2) ≤ (a3MaxQ : ℝ) / (Q_NAT : ℝ) := by
      have h1 : (taylorCoeff (deriv F) 3).re ^ 2 ≤ ((u3MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 := by
        rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hu3b 2
      have h2 : (taylorCoeff (deriv F) 3).im ^ 2 ≤ ((v3MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 := by
        rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hv3b 2
      have h3 : Real.sqrt (((u3MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 + ((v3MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2) ≤ (a3MaxQ : ℝ) / (Q_NAT : ℝ) := by
        have hnc := normCeil_ge_norm (Int.ofNat u3MaxQ) (Int.ofNat v3MaxQ)
        have hsq : ((u3MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 + ((v3MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 =
            (‖(⟨((Int.ofNat u3MaxQ : Int) : ℝ), ((Int.ofNat v3MaxQ : Int) : ℝ)⟩ : ℂ)‖ / (Q_NAT : ℝ)) ^ 2 := by
          rw [div_pow, div_pow, div_pow, Complex.sq_norm, Complex.normSq_apply]
          simp only [Int.ofNat_eq_natCast, Int.cast_natCast]; ring
        rw [hsq, Real.sqrt_sq (by positivity)]
        exact div_le_div_of_nonneg_right hnc hQ.le
      exact le_trans (Real.sqrt_le_sqrt (by linarith)) h3
    have hu4b : |(taylorCoeff (deriv F) 4).re| ≤ (u4MaxQ : ℝ) / (Q_NAT : ℝ) :=
      boxMaxAbsQ_spec u4L u4H hdU4.1 hdU4.2 hu4L hu4H
    have hv4b : |(taylorCoeff (deriv F) 4).im| ≤ (v4MaxQ : ℝ) / (Q_NAT : ℝ) :=
      boxMaxAbsQ_spec v4L v4H hdV4.1 hdV4.2 hv4L hv4H
    have ha4b : Real.sqrt ((taylorCoeff (deriv F) 4).re ^ 2 + (taylorCoeff (deriv F) 4).im ^ 2) ≤ (a4MaxQ : ℝ) / (Q_NAT : ℝ) := by
      have h1 : (taylorCoeff (deriv F) 4).re ^ 2 ≤ ((u4MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 := by
        rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hu4b 2
      have h2 : (taylorCoeff (deriv F) 4).im ^ 2 ≤ ((v4MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 := by
        rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hv4b 2
      have h4 : Real.sqrt (((u4MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 + ((v4MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2) ≤ (a4MaxQ : ℝ) / (Q_NAT : ℝ) := by
        have hnc := normCeil_ge_norm (Int.ofNat u4MaxQ) (Int.ofNat v4MaxQ)
        have hsq : ((u4MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 + ((v4MaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 =
            (‖(⟨((Int.ofNat u4MaxQ : Int) : ℝ), ((Int.ofNat v4MaxQ : Int) : ℝ)⟩ : ℂ)‖ / (Q_NAT : ℝ)) ^ 2 := by
          rw [div_pow, div_pow, div_pow, Complex.sq_norm, Complex.normSq_apply]
          simp only [Int.ofNat_eq_natCast, Int.cast_natCast]; ring
        rw [hsq, Real.sqrt_sq (by positivity)]
        exact div_le_div_of_nonneg_right hnc hQ.le
      exact le_trans (Real.sqrt_le_sqrt (by linarith)) h4
    have hcb : Real.sqrt (((cx : ℝ) / (cDen : ℝ)) ^ 2 + ((cy : ℝ) / (cDen : ℝ)) ^ 2) ≤ (cNormQ : ℝ) / (Q_NAT : ℝ) := by
      have hnc := normCeil_ge_norm cx cy
      have hsq : ((cx : ℝ) / (cDen : ℝ)) ^ 2 + ((cy : ℝ) / (cDen : ℝ)) ^ 2 =
          (‖(⟨(cx : ℝ), (cy : ℝ)⟩ : ℂ)‖ / (cDen : ℝ)) ^ 2 := by
        rw [div_pow, div_pow, div_pow, Complex.sq_norm, Complex.normSq_apply]; ring
      rw [hsq, Real.sqrt_sq (by positivity)]
      have hcd_nat : (cDen.toNat : ℝ) = (cDen : ℝ) := by unfold cDen; norm_num
      have hcd_pos_nat : 0 < cDen.toNat := by unfold cDen; decide
      have hceil := divCeilNat_spec (normCeil cx cy * Q_NAT) cDen.toNat hcd_pos_nat
      have hstep1 : ‖(⟨(cx : ℝ), (cy : ℝ)⟩ : ℂ)‖ / (cDen : ℝ) ≤ (normCeil cx cy : ℝ) / (cDen : ℝ) :=
        div_le_div_of_nonneg_right hnc hcD.le
      have hstep2 : (normCeil cx cy : ℝ) / (cDen : ℝ) ≤ (cNormQ : ℝ) / (Q_NAT : ℝ) := by
        rw [div_le_div_iff₀ hcD hQ, ← hcd_nat]
        simpa [cNormQ, Nat.cast_mul] using hceil
      exact le_trans hstep1 hstep2
    have htarg : (targetNum : ℝ) / (targetDen : ℝ) ≤ qVal targetHiQ := by
      have htd_pos : 0 < targetDen.toNat := by unfold targetDen; decide
      have htd_r : (targetDen.toNat : ℝ) = (targetDen : ℝ) := by unfold targetDen; norm_num
      have htn_r : (targetNum.toNat : ℝ) = (targetNum : ℝ) := by unfold targetNum; norm_num
      have htd_pos_r : (0 : ℝ) < (targetDen : ℝ) := by unfold targetDen; norm_num
      have hceil := divCeilNat_spec (targetNum.toNat * Q_NAT) targetDen.toNat htd_pos
      simp only [qVal, targetHiQ, Int.ofNat_eq_natCast, Int.cast_natCast]
      rw [div_le_div_iff₀ htd_pos_r hQ, ← htn_r, ← htd_r]
      simpa [Nat.cast_mul] using hceil
    have htarg_pos : -Q_INT * 100 < targetHiQ := by
      have h0 : (0 : Int) ≤ targetHiQ := Int.natCast_nonneg _
      have hQneg : -Q_INT * 100 < 0 := by unfold Q_INT; decide
      omega
    have harcs := checkArcs_sound hbk ht hMins hFour hdA2 hdU3 hdV3 hdU4 hdV4 htarg htarg_pos hF
      ha2im ha3le ha2L ha2H hu3L hu3H hv3L hv3H hu4L hu4H hv4L hv4H ha2b ha3b ha4b hcb blocks 0 hLeaf
    rw [gridAngle_zero ht, gridAngle_360 ht] at harcs
    set c : ℂ := ((cx : ℝ) / (cDen : ℝ)) + ((cy : ℝ) / (cDen : ℝ)) * I
    have hc_lt : ‖c‖ < (rhoOriginScaled : ℝ) / (cDen : ℝ) := by
      have hlt_int : cx * cx + cy * cy < rhoOriginScaled * rhoOriginScaled := by omega
      have hlt_r : (cx : ℝ) ^ 2 + (cy : ℝ) ^ 2 < (rhoOriginScaled : ℝ) ^ 2 := by
        have : ((cx * cx + cy * cy : Int) : ℝ) < ((rhoOriginScaled * rhoOriginScaled : Int) : ℝ) := by exact_mod_cast hlt_int
        simpa [Int.cast_add, Int.cast_mul, sq] using this
      have hcsq : ‖c‖ ^ 2 = ((cx : ℝ) ^ 2 + (cy : ℝ) ^ 2) / (cDen : ℝ) ^ 2 := by
        have hc_eq : c = ⟨(cx : ℝ) / (cDen : ℝ), (cy : ℝ) / (cDen : ℝ)⟩ := by apply Complex.ext <;> simp [c]
        rw [hc_eq, Complex.sq_norm, Complex.normSq_apply]; ring
      have hsq_lt : ‖c‖ ^ 2 < ((rhoOriginScaled : ℝ) / (cDen : ℝ)) ^ 2 := by
        rw [hcsq, div_pow, div_lt_div_iff_of_pos_right (sq_pos_of_pos hcD)]; exact hlt_r
      have hrho_nn : 0 ≤ (rhoOriginScaled : ℝ) / (cDen : ℝ) := by unfold rhoOriginScaled cDen; norm_num
      nlinarith [norm_nonneg c]
    have hDist : ∀ z ∈ sphere (0 : ℂ) (1 / Real.sqrt 3), (targetNum : ℝ) / (targetDen : ℝ) ≤ ‖F z - c‖ := by
      intro z hz
      rw [mem_sphere_zero_iff_norm] at hz
      set φ : ℝ := Complex.arg z
      set θ : ℝ := if 0 ≤ φ then φ else φ + 2 * Real.pi
      have hφ_gt : -Real.pi < φ := Complex.neg_pi_lt_arg z
      have hφ_le : φ ≤ Real.pi := Complex.arg_le_pi z
      have hθ_mem : θ ∈ Ico 0 (2 * Real.pi) := by
        show (if 0 ≤ φ then φ else φ + 2 * Real.pi) ∈ Ico 0 (2 * Real.pi)
        split_ifs with h0
        · exact ⟨h0, by linarith [Real.pi_pos]⟩
        · exact ⟨by linarith, by linarith⟩
      have hz_eq : ((1 / Real.sqrt 3 : ℝ) : ℂ) * Complex.exp ((θ : ℂ) * I) = z := by
        have hexp : Complex.exp ((θ : ℂ) * I) = Complex.exp ((φ : ℂ) * I) := by
          by_cases h0 : 0 ≤ φ
          · simp [θ, h0]
          · simp only [θ, h0, ↓reduceIte, Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_ofNat]
            rw [add_mul, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
        rw [hexp, ← hz]
        exact Complex.norm_mul_exp_arg_mul_I z
      rw [← hz_eq]
      exact harcs θ hθ_mem
    have hρ₀_pos : (0 : ℝ) < (rhoOriginScaled : ℝ) / (cDen : ℝ) := by unfold rhoOriginScaled cDen; norm_num
    have hR_pos : (0 : ℝ) < (targetNum : ℝ) / (targetDen : ℝ) := by unfold targetNum targetDen; norm_num
    exact schlicht_disk_of_sphere_bounds hF hρ₀_pos hR_pos hc_lt hOrig hDist

end C57a.Bloch
