module

public import Bloch.Harmonics
public import Bloch.GeoArith
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

@[expose] public section

namespace C57a.Bloch

open Complex Metric Set Filter Topology Real


set_option maxHeartbeats 2000000
set_option maxRecDepth 5000

lemma scaleS_bounds (num dn : Int) (hdn : 0 < dn) :
    let sc := if num ≥ 0 then (num * S_INT) / dn else -(((-num) * S_INT + dn - 1) / dn)
    (sc : ℝ) ≤ (num : ℝ) * (S_NAT : ℝ) / (dn : ℝ) ∧
    (num : ℝ) * (S_NAT : ℝ) / (dn : ℝ) < (sc : ℝ) + 1 := by
  intro sc
  have hdn_r : (0 : ℝ) < (dn : ℝ) := by exact_mod_cast hdn
  by_cases h0 : num ≥ 0
  · simp only [sc, h0, ↓reduceIte]
    have hmod_nn := Int.emod_nonneg (num * S_INT) (ne_of_gt hdn)
    have hmod_lt := Int.emod_lt_of_pos (num * S_INT) hdn
    have hed := Int.ediv_mul_add_emod (num * S_INT) dn
    have hcomm : dn * ((num * S_INT) / dn) = ((num * S_INT) / dn) * dn := mul_comm _ _
    have h1 : (((num * S_INT) / dn : Int) : ℝ) * (dn : ℝ) ≤ (num : ℝ) * (S_NAT : ℝ) := by
      rw [← S_INT_eq_S_NAT]; exact_mod_cast (show ((num * S_INT) / dn) * dn ≤ num * S_INT by linarith)
    have h2 : (num : ℝ) * (S_NAT : ℝ) < ((((num * S_INT) / dn : Int) : ℝ) + 1) * (dn : ℝ) := by
      rw [← S_INT_eq_S_NAT]; exact_mod_cast (show num * S_INT < ((num * S_INT) / dn + 1) * dn by linarith)
    exact ⟨(le_div_iff₀ hdn_r).mpr h1, (div_lt_iff₀ hdn_r).mpr h2⟩
  · simp only [sc, h0, ↓reduceIte, Int.cast_neg]
    set a := (-num) * S_INT + dn - 1
    have hmod_nn := Int.emod_nonneg a (ne_of_gt hdn)
    have hmod_lt := Int.emod_lt_of_pos a hdn
    have hed := Int.ediv_mul_add_emod a dn
    have hcomm : dn * (a / dn) = (a / dn) * dn := mul_comm _ _
    have h1 : -((a / dn : Int) : ℝ) * (dn : ℝ) ≤ (num : ℝ) * (S_NAT : ℝ) := by
      rw [← S_INT_eq_S_NAT]
      have : (-num) * S_INT ≤ (a / dn) * dn := by linarith
      have hr : (-(num : ℝ)) * (S_INT : ℝ) ≤ ((a / dn : Int) : ℝ) * (dn : ℝ) := by exact_mod_cast this
      linarith
    have h2 : (num : ℝ) * (S_NAT : ℝ) < (-((a / dn : Int) : ℝ) + 1) * (dn : ℝ) := by
      rw [← S_INT_eq_S_NAT]
      have : (a / dn) * dn < (-num) * S_INT + dn := by linarith
      have hr : ((a / dn : Int) : ℝ) * (dn : ℝ) < (-(num : ℝ)) * (S_INT : ℝ) + (dn : ℝ) := by exact_mod_cast this
      linarith
    exact ⟨(le_div_iff₀ hdn_r).mpr h1, (div_lt_iff₀ hdn_r).mpr h2⟩

private lemma scaleS_approx (num dn : Int) (hd : 0 < dn) (v : ℝ)
    (hv : (num : ℝ) / (dn : ℝ) = v) :
    let sc := if num ≥ 0 then (num * S_INT) / dn else -(((-num) * S_INT + dn - 1) / dn)
    |(sc : ℝ) / (S_NAT : ℝ) - v| ≤ 1 / (S_NAT : ℝ) := by
  intro sc
  have hS : (0 : ℝ) < (S_NAT : ℝ) := S_NAT_pos_r
  have hb := scaleS_bounds num dn hd
  have heq : (num : ℝ) * (S_NAT : ℝ) / (dn : ℝ) = v * (S_NAT : ℝ) := by rw [← hv]; ring
  rw [heq] at hb
  rw [abs_le]
  have h1 : (sc : ℝ) / (S_NAT : ℝ) ≤ v := (div_le_iff₀ hS).mpr hb.1
  have h2 : v - 1 / (S_NAT : ℝ) < (sc : ℝ) / (S_NAT : ℝ) := by
    rw [sub_lt_iff_lt_add, ← add_div, lt_div_iff₀ hS]; linarith [hb.2]
  constructor <;> linarith

private lemma linComb_qVal_err (a b x y : Int) (vx vy : ℝ)
    (hab : a.natAbs + b.natAbs ≤ S_NAT)
    (hx : |(x : ℝ) / (S_NAT : ℝ) - vx| ≤ 1 / (S_NAT : ℝ))
    (hy : |(y : ℝ) / (S_NAT : ℝ) - vy| ≤ 1 / (S_NAT : ℝ)) :
    |qVal (divPow2Floor (a * x + b * y) S_NAT) - (qVal a * vx + qVal b * vy)| ≤ 2 / (Q_NAT : ℝ) := by
  have hS : (0 : ℝ) < (S_NAT : ℝ) := S_NAT_pos_r
  have hQ : (0 : ℝ) < (Q_NAT : ℝ) := Q_NAT_pos_r
  have hSpos : 0 < S_NAT := by unfold S_NAT; decide
  have hfl := divPow2Floor_abs_err (a * x + b * y) S_NAT hSpos
  have h1 : |((a * x + b * y : Int) : ℝ) / (S_NAT : ℝ) - ((a : ℝ) * vx + (b : ℝ) * vy)| ≤ 1 := by
    have hsp : ((a * x + b * y : Int) : ℝ) / (S_NAT : ℝ) - ((a : ℝ) * vx + (b : ℝ) * vy) =
        (a : ℝ) * ((x : ℝ) / (S_NAT : ℝ) - vx) + (b : ℝ) * ((y : ℝ) / (S_NAT : ℝ) - vy) := by push_cast; ring
    rw [hsp]
    have htri := abs_add_le ((a : ℝ) * ((x : ℝ) / (S_NAT : ℝ) - vx)) ((b : ℝ) * ((y : ℝ) / (S_NAT : ℝ) - vy))
    rw [abs_mul, abs_mul] at htri
    have hab_r : |(a : ℝ)| + |(b : ℝ)| ≤ (S_NAT : ℝ) := by
      rw [← natAbs_cast_real, ← natAbs_cast_real]; exact_mod_cast hab
    calc _ ≤ |(a : ℝ)| * (1 / (S_NAT : ℝ)) + |(b : ℝ)| * (1 / (S_NAT : ℝ)) := by
          have ha := mul_le_mul_of_nonneg_left hx (abs_nonneg (a : ℝ))
          have hb := mul_le_mul_of_nonneg_left hy (abs_nonneg (b : ℝ))
          linarith
      _ = (|(a : ℝ)| + |(b : ℝ)|) / (S_NAT : ℝ) := by ring
      _ ≤ (S_NAT : ℝ) / (S_NAT : ℝ) := div_le_div_of_nonneg_right hab_r hS.le
      _ = 1 := div_self hS.ne'
  have htot : |(divPow2Floor (a * x + b * y) S_NAT : ℝ) - ((a : ℝ) * vx + (b : ℝ) * vy)| ≤ 2 := by
    have hsp : (divPow2Floor (a * x + b * y) S_NAT : ℝ) - ((a : ℝ) * vx + (b : ℝ) * vy) =
        ((divPow2Floor (a * x + b * y) S_NAT : ℝ) - ((a * x + b * y : Int) : ℝ) / (S_NAT : ℝ)) +
        (((a * x + b * y : Int) : ℝ) / (S_NAT : ℝ) - ((a : ℝ) * vx + (b : ℝ) * vy)) := by ring
    rw [hsp]
    have htri2 := abs_add_le
      ((divPow2Floor (a * x + b * y) S_NAT : ℝ) - ((a * x + b * y : Int) : ℝ) / (S_NAT : ℝ))
      (((a * x + b * y : Int) : ℝ) / (S_NAT : ℝ) - ((a : ℝ) * vx + (b : ℝ) * vy))
    linarith
  unfold qVal
  have hdiv : (divPow2Floor (a * x + b * y) S_NAT : ℝ) / (Q_NAT : ℝ) -
      ((a : ℝ) / (Q_NAT : ℝ) * vx + (b : ℝ) / (Q_NAT : ℝ) * vy) =
      ((divPow2Floor (a * x + b * y) S_NAT : ℝ) - ((a : ℝ) * vx + (b : ℝ) * vy)) / (Q_NAT : ℝ) := by ring
  rw [hdiv, abs_div, abs_of_pos hQ]
  exact div_le_div_of_nonneg_right htot hQ.le

private lemma cTermHi_spec (cx cy ctd std : Int) (cd sd θ : ℝ)
    (hct_err : |qVal ctd - (cd * Real.cos θ - sd * Real.sin θ)| ≤ 3 / (Q_NAT : ℝ))
    (hst_err : |qVal std - (cd * Real.sin θ + sd * Real.cos θ)| ≤ 3 / (Q_NAT : ℝ)) :
    let cTermNum := cx * ctd + cy * std + 3 * (Int.ofNat cx.natAbs + Int.ofNat cy.natAbs)
    let cTermHi : Int := if cTermNum ≥ 0 then (cTermNum + cDen - 1) / cDen else -((-cTermNum) / cDen)
    (cx : ℝ) / (cDen : ℝ) * (cd * Real.cos θ - sd * Real.sin θ) +
      (cy : ℝ) / (cDen : ℝ) * (cd * Real.sin θ + sd * Real.cos θ) ≤ qVal cTermHi := by
  intro cTermNum cTermHi
  have hQ : (0 : ℝ) < (Q_NAT : ℝ) := Q_NAT_pos_r
  have hcD : (0 : ℝ) < (cDen : ℝ) := cDen_pos_r
  have hcD_i : (0 : Int) < cDen := by unfold cDen; decide
  have hnum_ge : (cx : ℝ) * (cd * Real.cos θ - sd * Real.sin θ) +
      (cy : ℝ) * (cd * Real.sin θ + sd * Real.cos θ) ≤ (cTermNum : ℝ) / (Q_NAT : ℝ) := by
    have hx : (cx : ℝ) * ((cd * Real.cos θ - sd * Real.sin θ) - qVal ctd) ≤ |(cx : ℝ)| * (3 / (Q_NAT : ℝ)) := by
      calc _ ≤ |(cx : ℝ) * ((cd * Real.cos θ - sd * Real.sin θ) - qVal ctd)| := le_abs_self _
        _ = |(cx : ℝ)| * |qVal ctd - (cd * Real.cos θ - sd * Real.sin θ)| := by rw [abs_mul, abs_sub_comm]
        _ ≤ |(cx : ℝ)| * (3 / (Q_NAT : ℝ)) := mul_le_mul_of_nonneg_left hct_err (abs_nonneg _)
    have hy : (cy : ℝ) * ((cd * Real.sin θ + sd * Real.cos θ) - qVal std) ≤ |(cy : ℝ)| * (3 / (Q_NAT : ℝ)) := by
      calc _ ≤ |(cy : ℝ) * ((cd * Real.sin θ + sd * Real.cos θ) - qVal std)| := le_abs_self _
        _ = |(cy : ℝ)| * |qVal std - (cd * Real.sin θ + sd * Real.cos θ)| := by rw [abs_mul, abs_sub_comm]
        _ ≤ |(cy : ℝ)| * (3 / (Q_NAT : ℝ)) := mul_le_mul_of_nonneg_left hst_err (abs_nonneg _)
    have hcn : (cTermNum : ℝ) / (Q_NAT : ℝ) =
        (cx : ℝ) * qVal ctd + (cy : ℝ) * qVal std + 3 * (|(cx : ℝ)| + |(cy : ℝ)|) / (Q_NAT : ℝ) := by
      simp only [cTermNum, qVal, Int.cast_add, Int.cast_mul, Int.cast_ofNat, Int.ofNat_eq_natCast,
        Int.cast_natCast, natAbs_cast_real]; ring
    have hdist : |(cx : ℝ)| * (3 / (Q_NAT : ℝ)) + |(cy : ℝ)| * (3 / (Q_NAT : ℝ)) =
        3 * (|(cx : ℝ)| + |(cy : ℝ)|) / (Q_NAT : ℝ) := by ring
    linarith
  have hceil : (cTermNum : ℝ) / (cDen : ℝ) ≤ (cTermHi : ℝ) := by
    simp only [cTermHi]
    by_cases h0 : cTermNum ≥ 0
    · simp only [h0, ↓reduceIte]
      set a := cTermNum + cDen - 1
      have hed := Int.ediv_mul_add_emod a cDen
      have hmod := Int.emod_lt_of_pos a hcD_i
      have hcomm : cDen * (a / cDen) = (a / cDen) * cDen := mul_comm _ _
      have h1 : cTermNum ≤ (a / cDen) * cDen := by linarith
      have hr : (cTermNum : ℝ) ≤ ((a / cDen : Int) : ℝ) * (cDen : ℝ) := by exact_mod_cast h1
      exact (div_le_iff₀ hcD).mpr hr
    · simp only [h0, ↓reduceIte, Int.cast_neg]
      have hed := Int.ediv_mul_add_emod (-cTermNum) cDen
      have hmod := Int.emod_nonneg (-cTermNum) (ne_of_gt hcD_i)
      have hcomm : cDen * ((-cTermNum) / cDen) = ((-cTermNum) / cDen) * cDen := mul_comm _ _
      have h1 : ((-cTermNum) / cDen) * cDen ≤ -cTermNum := by linarith
      have hr : (((-cTermNum) / cDen : Int) : ℝ) * (cDen : ℝ) ≤ -(cTermNum : ℝ) := by exact_mod_cast h1
      rw [div_le_iff₀ hcD]; linarith
  have hdiv := div_le_div_of_nonneg_right hnum_ge hcD.le
  have hcomb : ((cTermNum : ℝ) / (Q_NAT : ℝ)) / (cDen : ℝ) = ((cTermNum : ℝ) / (cDen : ℝ)) / (Q_NAT : ℝ) := by ring
  have hq_hi : ((cTermNum : ℝ) / (cDen : ℝ)) / (Q_NAT : ℝ) ≤ qVal cTermHi :=
    div_le_div_of_nonneg_right hceil hQ.le
  have hlhs : ((cx : ℝ) * (cd * Real.cos θ - sd * Real.sin θ) +
      (cy : ℝ) * (cd * Real.sin θ + sd * Real.cos θ)) / (cDen : ℝ) =
      (cx : ℝ) / (cDen : ℝ) * (cd * Real.cos θ - sd * Real.sin θ) +
      (cy : ℝ) / (cDen : ℝ) * (cd * Real.sin θ + sd * Real.cos θ) := by ring
  linarith

lemma evalMinorantOnBox_sound (m : MinorantBound) (conj : Bool) (cx cy ux uy : Int) (den : Nat)
    (hden_pos : 0 < den) (hdir : ‖(⟨qVal m.cd, qVal m.sd⟩ : ℂ)‖ ≤ 1) {θ : ℝ}
    (hcos : (ux : ℝ) / (den : ℝ) = Real.cos θ)
    (hsin : (uy : ℝ) / (den : ℝ) = Real.sin θ)
    {a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H : BoxRat}
    (hdA2 : a2L.den = a2H.den ∧ 0 < a2L.den)
    (hdU3 : u3L.den = u3H.den ∧ 0 < u3L.den)
    (hdV3 : v3L.den = v3H.den ∧ 0 < v3L.den)
    (hdU4 : u4L.den = u4H.den ∧ 0 < u4L.den)
    (hdV4 : v4L.den = v4H.den ∧ 0 < v4L.den)
    {a2 u3 v3 u4 v4 : ℝ}
    (ha2L : boxRatVal a2L ≤ a2) (ha2H : a2 ≤ boxRatVal a2H) (ha2_abs : |a2| ≤ 1)
    (hu3L : boxRatVal u3L ≤ u3) (hu3H : u3 ≤ boxRatVal u3H) (hu3_abs : |u3| ≤ 331 / 100)
    (hv3L : boxRatVal v3L ≤ v3) (hv3H : v3 ≤ boxRatVal v3H) (hv3_abs : |v3| ≤ 331 / 100)
    (hu4L : boxRatVal u4L ≤ u4) (hu4H : u4 ≤ boxRatVal u4H) (hu4_abs : |u4| ≤ 27 / 4)
    (hv4L : boxRatVal v4L ≤ v4) (hv4H : v4 ≤ boxRatVal v4H) (hv4_abs : |v4| ≤ 27 / 4)
    (hge : -Q_INT * 100 < evalMinorantOnBox m conj cx cy ux uy den a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H) :
    qVal (evalMinorantOnBox m conj cx cy ux uy den a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H) ≤
      arcMinorantFn m conj cx cy a2 u3 v3 u4 v4 θ := by
  unfold evalMinorantOnBox at hge ⊢
  dsimp only at hge ⊢
  set sd := if conj then -m.sd else m.sd
  set q2 := if conj then -m.q2 else m.q2
  set q3 := if conj then -m.q3 else m.q3
  set q4 := if conj then -m.q4 else m.q4
  set okSlack := decide (m.p2.natAbs + q2.natAbs ≤ S_NAT) && decide (m.p3.natAbs + q3.natAbs ≤ S_NAT) && decide (m.p4.natAbs + q4.natAbs ≤ S_NAT)
  have hslack : okSlack = true := by
    by_contra hne
    have hf : okSlack = false := by cases hc : okSlack <;> simp_all
    simp [hf] at hge
  simp only [hslack, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  simp only [okSlack, Bool.and_eq_true, decide_eq_true_eq] at hslack
  have hQ : (0 : ℝ) < (Q_NAT : ℝ) := Q_NAT_pos_r
  have hdI : (0 : Int) < Int.ofNat den := Int.natCast_pos.mpr hden_pos
  have hdI2 : (0 : Int) < Int.ofNat den * Int.ofNat den := mul_pos hdI hdI
  have hdI3 : (0 : Int) < Int.ofNat den * Int.ofNat den * Int.ofNat den := mul_pos hdI2 hdI
  have hcos2 : ((ux * ux - uy * uy : Int) : ℝ) / ((Int.ofNat den * Int.ofNat den : Int) : ℝ) = Real.cos (2 * θ) := by
    rw [Real.cos_two_mul', ← hcos, ← hsin]; simp only [Int.ofNat_eq_natCast]; push_cast; ring
  have hsin2 : ((2 * ux * uy : Int) : ℝ) / ((Int.ofNat den * Int.ofNat den : Int) : ℝ) = Real.sin (2 * θ) := by
    rw [Real.sin_two_mul, ← hcos, ← hsin]; simp only [Int.ofNat_eq_natCast]; push_cast; ring
  have hcos3 : ((ux * (ux * ux - 3 * uy * uy) : Int) : ℝ) / ((Int.ofNat den * Int.ofNat den * Int.ofNat den : Int) : ℝ) = Real.cos (3 * θ) := by
    have h3 : Real.cos (3 * θ) = Real.cos θ * (Real.cos θ ^ 2 - 3 * Real.sin θ ^ 2) := by
      rw [show 3 * θ = 2 * θ + θ by ring, Real.cos_add, Real.cos_two_mul', Real.sin_two_mul]; ring
    rw [h3, ← hcos, ← hsin]; simp only [Int.ofNat_eq_natCast]; push_cast; ring
  have hsin3 : ((uy * (3 * ux * ux - uy * uy) : Int) : ℝ) / ((Int.ofNat den * Int.ofNat den * Int.ofNat den : Int) : ℝ) = Real.sin (3 * θ) := by
    have h3 : Real.sin (3 * θ) = Real.sin θ * (3 * Real.cos θ ^ 2 - Real.sin θ ^ 2) := by
      rw [show 3 * θ = 2 * θ + θ by ring, Real.sin_add, Real.cos_two_mul', Real.sin_two_mul]; ring
    rw [h3, ← hcos, ← hsin]; simp only [Int.ofNat_eq_natCast]; push_cast; ring
  have hdI4 : (0 : Int) < (Int.ofNat den * Int.ofNat den) * (Int.ofNat den * Int.ofNat den) := mul_pos hdI2 hdI2
  have hcos4 : (((ux * ux - uy * uy) * (ux * ux - uy * uy) - (2 * ux * uy) * (2 * ux * uy)) : Int) / (((Int.ofNat den * Int.ofNat den) * (Int.ofNat den * Int.ofNat den) : Int) : ℝ) = Real.cos (4 * θ) := by
    rw [show 4 * θ = 2 * (2 * θ) by ring, Real.cos_two_mul', ← hcos2, ← hsin2]
    push_cast; ring
  have hsin4 : ((2 * (ux * ux - uy * uy) * (2 * ux * uy)) : Int) / (((Int.ofNat den * Int.ofNat den) * (Int.ofNat den * Int.ofNat den) : Int) : ℝ) = Real.sin (4 * θ) := by
    rw [show 4 * θ = 2 * (2 * θ) by ring, Real.sin_two_mul, ← hcos2, ← hsin2]
    push_cast; ring
  let scaleS : Int → Int → Int := fun num dn =>
    if num ≥ 0 then (num * S_INT) / dn else -(((-num) * S_INT + dn - 1) / dn)
  set c1 := scaleS ux (Int.ofNat den)
  set s1 := scaleS uy (Int.ofNat den)
  set c2 := scaleS (ux * ux - uy * uy) (Int.ofNat den * Int.ofNat den)
  set s2 := scaleS (2 * ux * uy) (Int.ofNat den * Int.ofNat den)
  set c3 := scaleS (ux * (ux * ux - 3 * uy * uy)) (Int.ofNat den * Int.ofNat den * Int.ofNat den)
  set s3 := scaleS (uy * (3 * ux * ux - uy * uy)) (Int.ofNat den * Int.ofNat den * Int.ofNat den)
  set c4 := scaleS ((ux * ux - uy * uy) * (ux * ux - uy * uy) - (2 * ux * uy) * (2 * ux * uy)) ((Int.ofNat den * Int.ofNat den) * (Int.ofNat den * Int.ofNat den))
  set s4 := scaleS (2 * (ux * ux - uy * uy) * (2 * ux * uy)) ((Int.ofNat den * Int.ofNat den) * (Int.ofNat den * Int.ofNat den))
  have hc1 := scaleS_approx ux (Int.ofNat den) hdI (Real.cos θ) (by simpa using hcos)
  have hs1 := scaleS_approx uy (Int.ofNat den) hdI (Real.sin θ) (by simpa using hsin)
  have hc2 := scaleS_approx _ _ hdI2 (Real.cos (2 * θ)) hcos2
  have hs2 := scaleS_approx _ _ hdI2 (Real.sin (2 * θ)) hsin2
  have hc3 := scaleS_approx _ _ hdI3 (Real.cos (3 * θ)) hcos3
  have hs3 := scaleS_approx _ _ hdI3 (Real.sin (3 * θ)) hsin3
  have hc4 := scaleS_approx _ _ hdI4 (Real.cos (4 * θ)) hcos4
  have hs4 := scaleS_approx _ _ hdI4 (Real.sin (4 * θ)) hsin4
  have hAa2 := linComb_qVal_err m.p2 q2 c2 s2 (Real.cos (2 * θ)) (Real.sin (2 * θ)) hslack.1.1 hc2 hs2
  have hAu3 := linComb_qVal_err m.p3 q3 c3 s3 (Real.cos (3 * θ)) (Real.sin (3 * θ)) hslack.1.2 hc3 hs3
  have hAv3 : |qVal (divPow2Floor (-m.p3 * s3 + q3 * c3) S_NAT) - (-qVal m.p3 * Real.sin (3 * θ) + qVal q3 * Real.cos (3 * θ))| ≤ 2 / (Q_NAT : ℝ) := by
    have h := linComb_qVal_err (-m.p3) q3 s3 c3 (Real.sin (3 * θ)) (Real.cos (3 * θ))
      (by simpa [Int.natAbs_neg] using hslack.1.2) hs3 hc3
    simpa [qVal, Int.cast_neg, neg_div] using h
  have hAu4 := linComb_qVal_err m.p4 q4 c4 s4 (Real.cos (4 * θ)) (Real.sin (4 * θ)) hslack.2 hc4 hs4
  have hAv4 : |qVal (divPow2Floor (-m.p4 * s4 + q4 * c4) S_NAT) - (-qVal m.p4 * Real.sin (4 * θ) + qVal q4 * Real.cos (4 * θ))| ≤ 2 / (Q_NAT : ℝ) := by
    have h := linComb_qVal_err (-m.p4) q4 s4 c4 (Real.sin (4 * θ)) (Real.cos (4 * θ))
      (by simpa [Int.natAbs_neg] using hslack.2) hs4 hc4
    simpa [qVal, Int.cast_neg, neg_div] using h
  set Aa2_lo := divPow2Floor (m.p2 * c2 + q2 * s2) S_NAT
  set Au3_lo := divPow2Floor (m.p3 * c3 + q3 * s3) S_NAT
  set Av3_lo := divPow2Floor (-m.p3 * s3 + q3 * c3) S_NAT
  set Au4_lo := divPow2Floor (m.p4 * c4 + q4 * s4) S_NAT
  set Av4_lo := divPow2Floor (-m.p4 * s4 + q4 * c4) S_NAT
  have htA2 : qVal (linMinQ Aa2_lo a2L a2H - 2) ≤ (qVal m.p2 * Real.cos (2 * θ) + qVal q2 * Real.sin (2 * θ)) * a2 := by
    have hl := linMinQ_spec Aa2_lo a2L a2H hdA2.1 hdA2.2 ha2L ha2H
    have hd : |(qVal Aa2_lo - (qVal m.p2 * Real.cos (2 * θ) + qVal q2 * Real.sin (2 * θ))) * a2| ≤ 2 / (Q_NAT : ℝ) := by
      rw [abs_mul]
      calc _ ≤ (2 / (Q_NAT : ℝ)) * 1 := mul_le_mul hAa2 ha2_abs (abs_nonneg _) (by positivity)
        _ = 2 / (Q_NAT : ℝ) := mul_one _
    have hqsub : qVal (linMinQ Aa2_lo a2L a2H - 2) = qVal (linMinQ Aa2_lo a2L a2H) - 2 / (Q_NAT : ℝ) := by
      unfold qVal; push_cast; ring
    rw [hqsub]; rw [abs_le] at hd; linarith
  have htU3 : qVal (linMinQ Au3_lo u3L u3H - 7) ≤ (qVal m.p3 * Real.cos (3 * θ) + qVal q3 * Real.sin (3 * θ)) * u3 := by
    have hl := linMinQ_spec Au3_lo u3L u3H hdU3.1 hdU3.2 hu3L hu3H
    have hd : |(qVal Au3_lo - (qVal m.p3 * Real.cos (3 * θ) + qVal q3 * Real.sin (3 * θ))) * u3| ≤ 7 / (Q_NAT : ℝ) := by
      rw [abs_mul]
      calc _ ≤ (2 / (Q_NAT : ℝ)) * (331 / 100) := mul_le_mul hAu3 hu3_abs (abs_nonneg _) (by positivity)
        _ ≤ 7 / (Q_NAT : ℝ) := by rw [div_mul_eq_mul_div]; exact div_le_div_of_nonneg_right (by norm_num) hQ.le
    have hqsub : qVal (linMinQ Au3_lo u3L u3H - 7) = qVal (linMinQ Au3_lo u3L u3H) - 7 / (Q_NAT : ℝ) := by
      unfold qVal; push_cast; ring
    rw [hqsub]; rw [abs_le] at hd; linarith
  have htV3 : qVal (linMinQ Av3_lo v3L v3H - 7) ≤ (-qVal m.p3 * Real.sin (3 * θ) + qVal q3 * Real.cos (3 * θ)) * v3 := by
    have hl := linMinQ_spec Av3_lo v3L v3H hdV3.1 hdV3.2 hv3L hv3H
    have hd : |(qVal Av3_lo - (-qVal m.p3 * Real.sin (3 * θ) + qVal q3 * Real.cos (3 * θ))) * v3| ≤ 7 / (Q_NAT : ℝ) := by
      rw [abs_mul]
      calc _ ≤ (2 / (Q_NAT : ℝ)) * (331 / 100) := mul_le_mul hAv3 hv3_abs (abs_nonneg _) (by positivity)
        _ ≤ 7 / (Q_NAT : ℝ) := by rw [div_mul_eq_mul_div]; exact div_le_div_of_nonneg_right (by norm_num) hQ.le
    have hqsub : qVal (linMinQ Av3_lo v3L v3H - 7) = qVal (linMinQ Av3_lo v3L v3H) - 7 / (Q_NAT : ℝ) := by
      unfold qVal; push_cast; ring
    rw [hqsub]; rw [abs_le] at hd; linarith
  have htU4 : qVal (linMinQ Au4_lo u4L u4H - 14) ≤ (qVal m.p4 * Real.cos (4 * θ) + qVal q4 * Real.sin (4 * θ)) * u4 := by
    have hl := linMinQ_spec Au4_lo u4L u4H hdU4.1 hdU4.2 hu4L hu4H
    have hd : |(qVal Au4_lo - (qVal m.p4 * Real.cos (4 * θ) + qVal q4 * Real.sin (4 * θ))) * u4| ≤ 14 / (Q_NAT : ℝ) := by
      rw [abs_mul]
      calc _ ≤ (2 / (Q_NAT : ℝ)) * (27 / 4) := mul_le_mul hAu4 hu4_abs (abs_nonneg _) (by positivity)
        _ ≤ 14 / (Q_NAT : ℝ) := by rw [div_mul_eq_mul_div]; exact div_le_div_of_nonneg_right (by norm_num) hQ.le
    have hqsub : qVal (linMinQ Au4_lo u4L u4H - 14) = qVal (linMinQ Au4_lo u4L u4H) - 14 / (Q_NAT : ℝ) := by
      unfold qVal; push_cast; ring
    rw [hqsub]; rw [abs_le] at hd; linarith
  have htV4 : qVal (linMinQ Av4_lo v4L v4H - 14) ≤ (-qVal m.p4 * Real.sin (4 * θ) + qVal q4 * Real.cos (4 * θ)) * v4 := by
    have hl := linMinQ_spec Av4_lo v4L v4H hdV4.1 hdV4.2 hv4L hv4H
    have hd : |(qVal Av4_lo - (-qVal m.p4 * Real.sin (4 * θ) + qVal q4 * Real.cos (4 * θ))) * v4| ≤ 14 / (Q_NAT : ℝ) := by
      rw [abs_mul]
      calc _ ≤ (2 / (Q_NAT : ℝ)) * (27 / 4) := mul_le_mul hAv4 hv4_abs (abs_nonneg _) (by positivity)
        _ ≤ 14 / (Q_NAT : ℝ) := by rw [div_mul_eq_mul_div]; exact div_le_div_of_nonneg_right (by norm_num) hQ.le
    have hqsub : qVal (linMinQ Av4_lo v4L v4H - 14) = qVal (linMinQ Av4_lo v4L v4H) - 14 / (Q_NAT : ℝ) := by
      unfold qVal; push_cast; ring
    rw [hqsub]; rw [abs_le] at hd; linarith
  set ctd := divPow2Floor (c1 * m.cd - s1 * sd) S_NAT
  set std := divPow2Floor (s1 * m.cd + c1 * sd) S_NAT
  set cTermNum := cx * ctd + cy * std + 3 * (Int.ofNat cx.natAbs + Int.ofNat cy.natAbs)
  set cTermHi : Int := if cTermNum ≥ 0 then (cTermNum + cDen - 1) / cDen else -((-cTermNum) / cDen)
  have hdir_abs : m.cd.natAbs + sd.natAbs ≤ S_NAT := by
    have hcd_le : |qVal m.cd| ≤ 1 := le_trans (Complex.abs_re_le_norm (⟨qVal m.cd, qVal m.sd⟩ : ℂ)) hdir
    have hsd_le : |qVal m.sd| ≤ 1 := le_trans (Complex.abs_im_le_norm (⟨qVal m.cd, qVal m.sd⟩ : ℂ)) hdir
    have hcd_r : (m.cd.natAbs : ℝ) ≤ (Q_NAT : ℝ) := by
      rw [natAbs_cast_real]; unfold qVal at hcd_le
      rw [abs_div, abs_of_pos hQ, div_le_one hQ] at hcd_le; exact hcd_le
    have hsd_r : (sd.natAbs : ℝ) ≤ (Q_NAT : ℝ) := by
      have hsd_nat : sd.natAbs = m.sd.natAbs := by cases conj <;> simp [sd]
      rw [hsd_nat, natAbs_cast_real]; unfold qVal at hsd_le
      rw [abs_div, abs_of_pos hQ, div_le_one hQ] at hsd_le; exact hsd_le
    have h2q : (2 : ℝ) * (Q_NAT : ℝ) ≤ (S_NAT : ℝ) := by unfold Q_NAT S_NAT; norm_num
    have hsum_r : ((m.cd.natAbs + sd.natAbs : Nat) : ℝ) ≤ (S_NAT : ℝ) := by push_cast; linarith
    exact_mod_cast hsum_r
  have hct_err : |qVal ctd - (qVal m.cd * Real.cos θ - qVal sd * Real.sin θ)| ≤ 3 / (Q_NAT : ℝ) := by
    have h := linComb_qVal_err m.cd (-sd) c1 s1 (Real.cos θ) (Real.sin θ)
      (by simpa [Int.natAbs_neg] using hdir_abs) hc1 hs1
    have heq : m.cd * c1 + -sd * s1 = c1 * m.cd - s1 * sd := by ring
    have heq2 : qVal m.cd * Real.cos θ + qVal (-sd) * Real.sin θ =
        qVal m.cd * Real.cos θ - qVal sd * Real.sin θ := by simp [qVal]; ring
    rw [heq, heq2] at h
    exact le_trans h (div_le_div_of_nonneg_right (by norm_num) hQ.le)
  have hst_err : |qVal std - (qVal m.cd * Real.sin θ + qVal sd * Real.cos θ)| ≤ 3 / (Q_NAT : ℝ) := by
    have h := linComb_qVal_err m.cd sd s1 c1 (Real.sin θ) (Real.cos θ) hdir_abs hs1 hc1
    have heq : m.cd * s1 + sd * c1 = s1 * m.cd + c1 * sd := by ring
    rw [heq] at h
    exact le_trans h (div_le_div_of_nonneg_right (by norm_num) hQ.le)
  have hcTerm_le := cTermHi_spec cx cy ctd std (qVal m.cd) (qVal sd) θ hct_err hst_err
  have hqsum : qVal (m.e0 + (linMinQ Aa2_lo a2L a2H - 2) + (linMinQ Au3_lo u3L u3H - 7) +
      (linMinQ Av3_lo v3L v3H - 7) + (linMinQ Au4_lo u4L u4H - 14) + (linMinQ Av4_lo v4L v4H - 14) - cTermHi) =
      qVal m.e0 + qVal (linMinQ Aa2_lo a2L a2H - 2) + qVal (linMinQ Au3_lo u3L u3H - 7) +
      qVal (linMinQ Av3_lo v3L v3H - 7) + qVal (linMinQ Au4_lo u4L u4H - 14) + qVal (linMinQ Av4_lo v4L v4H - 14) - qVal cTermHi := by
    unfold qVal; push_cast; ring
  change qVal (m.e0 + (linMinQ Aa2_lo a2L a2H - 2) + (linMinQ Au3_lo u3L u3H - 7) +
      (linMinQ Av3_lo v3L v3H - 7) + (linMinQ Au4_lo u4L u4H - 14) + (linMinQ Av4_lo v4L v4H - 14) - cTermHi) ≤ arcMinorantFn m conj cx cy a2 u3 v3 u4 v4 θ
  rw [hqsum]; unfold arcMinorantFn; dsimp only; linarith



end C57a.Bloch
