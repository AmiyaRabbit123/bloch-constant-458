module

public import Bloch.DualSoundness
public import Bloch.GeoArith
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

@[expose] public section

namespace C57a.Bloch

open Complex Metric Set Filter Topology Real


set_option maxHeartbeats 2000000
set_option maxRecDepth 5000

lemma linMinQ_spec (c : Int) (xL xH : BoxRat) (hden : xL.den = xH.den) (hpos : 0 < xL.den)
    {x : ℝ} (hL : boxRatVal xL ≤ x) (hH : x ≤ boxRatVal xH) :
    qVal (linMinQ c xL xH) ≤ qVal c * x := by
  have hQ : (0 : ℝ) < (Q_NAT : ℝ) := Q_NAT_pos_r
  have hd_r : (0 : ℝ) < (xL.den : ℝ) := by exact_mod_cast hpos
  have hd_i : (0 : Int) < Int.ofNat xL.den := Int.natCast_pos.mpr hpos
  have hcx : (min (c * xL.num) (c * xH.num) : ℝ) / (xL.den : ℝ) ≤ (c : ℝ) * x := by
    by_cases hc : 0 ≤ (c : ℝ)
    · have h1 : (c : ℝ) * boxRatVal xL ≤ (c : ℝ) * x := mul_le_mul_of_nonneg_left hL hc
      have h2 : (min (c * xL.num) (c * xH.num) : ℝ) ≤ (c : ℝ) * (xL.num : ℝ) := by
        have : min (c * xL.num) (c * xH.num) ≤ c * xL.num := min_le_left _ _
        exact_mod_cast this
      have h3 : (min (c * xL.num) (c * xH.num) : ℝ) / (xL.den : ℝ) ≤ (c : ℝ) * boxRatVal xL := by
        simp only [boxRatVal]; rw [← mul_div_assoc]; exact div_le_div_of_nonneg_right h2 hd_r.le
      exact le_trans h3 h1
    · push Not at hc
      have h1 : (c : ℝ) * boxRatVal xH ≤ (c : ℝ) * x := mul_le_mul_of_nonpos_left hH hc.le
      have h2 : (min (c * xL.num) (c * xH.num) : ℝ) ≤ (c : ℝ) * (xH.num : ℝ) := by
        have : min (c * xL.num) (c * xH.num) ≤ c * xH.num := min_le_right _ _
        exact_mod_cast this
      have h3 : (min (c * xL.num) (c * xH.num) : ℝ) / (xL.den : ℝ) ≤ (c : ℝ) * boxRatVal xH := by
        simp only [boxRatVal, ← hden]; rw [← mul_div_assoc]; exact div_le_div_of_nonneg_right h2 hd_r.le
      exact le_trans h3 h1
  set mn : Int := if c * xL.num ≤ c * xH.num then c * xL.num else c * xH.num
  have hmn_eq : (mn : ℝ) = (min (c * xL.num) (c * xH.num) : ℝ) := by
    by_cases h : c * xL.num ≤ c * xH.num
    · have hm : mn = c * xL.num := by simp [mn, h]
      have hr : (c : ℝ) * (xL.num : ℝ) ≤ (c : ℝ) * (xH.num : ℝ) := by exact_mod_cast h
      rw [hm, Int.cast_mul, min_eq_left hr]
    · have hm : mn = c * xH.num := by simp [mn, h]
      have hr : (c : ℝ) * (xH.num : ℝ) ≤ (c : ℝ) * (xL.num : ℝ) := by exact_mod_cast (le_of_not_ge h)
      rw [hm, Int.cast_mul, min_eq_right hr]
  have hfloor : (linMinQ c xL xH : ℝ) ≤ (mn : ℝ) / (xL.den : ℝ) := by
    unfold linMinQ; dsimp only
    change ((if mn ≥ 0 then mn / Int.ofNat xL.den
        else -((-mn + Int.ofNat xL.den - 1) / Int.ofNat xL.den) : Int) : ℝ) ≤ (mn : ℝ) / (xL.den : ℝ)
    by_cases h0 : mn ≥ 0
    · simp only [h0, ↓reduceIte]
      have hed := Int.ediv_mul_add_emod mn (Int.ofNat xL.den)
      have hmod := Int.emod_nonneg mn (ne_of_gt hd_i)
      have hmul : ((mn / Int.ofNat xL.den : Int) : ℝ) * (xL.den : ℝ) ≤ (mn : ℝ) := by
        have h1 : (mn / Int.ofNat xL.den) * Int.ofNat xL.den ≤ mn := by
          have : Int.ofNat xL.den * (mn / Int.ofNat xL.den) = (mn / Int.ofNat xL.den) * Int.ofNat xL.den := mul_comm _ _
          linarith
        exact_mod_cast h1
      exact (le_div_iff₀ hd_r).mpr hmul
    · simp only [h0, ↓reduceIte, Int.cast_neg]
      set a := -mn + Int.ofNat xL.den - 1
      have hed := Int.ediv_mul_add_emod a (Int.ofNat xL.den)
      have hmod := Int.emod_lt_of_pos a hd_i
      have hmul : -mn ≤ (a / Int.ofNat xL.den) * Int.ofNat xL.den := by
        have : Int.ofNat xL.den * (a / Int.ofNat xL.den) = (a / Int.ofNat xL.den) * Int.ofNat xL.den := mul_comm _ _
        linarith
      have hr : -((a / Int.ofNat xL.den : Int) : ℝ) * (xL.den : ℝ) ≤ (mn : ℝ) := by
        have h1 : (-mn : ℝ) ≤ ((a / Int.ofNat xL.den : Int) : ℝ) * (xL.den : ℝ) := by exact_mod_cast hmul
        linarith
      exact (le_div_iff₀ hd_r).mpr hr
  unfold qVal
  rw [div_mul_eq_mul_div]
  exact div_le_div_of_nonneg_right (le_trans hfloor (hmn_eq ▸ hcx)) hQ.le

lemma boxMaxAbsQ_spec (xL xH : BoxRat) (hden : xL.den = xH.den) (hpos : 0 < xL.den)
    {x : ℝ} (hL : boxRatVal xL ≤ x) (hH : x ≤ boxRatVal xH) :
    |x| ≤ (boxMaxAbsQ xL xH : ℝ) / (Q_NAT : ℝ) := by
  have hQ : (0 : ℝ) < (Q_NAT : ℝ) := Q_NAT_pos_r
  have hd_r : (0 : ℝ) < (xL.den : ℝ) := by exact_mod_cast hpos
  set m := max xL.num.natAbs xH.num.natAbs
  have hmL : |(xL.num : ℝ)| ≤ (m : ℝ) := by
    rw [← natAbs_cast_real]; exact_mod_cast le_max_left xL.num.natAbs xH.num.natAbs
  have hmH : |(xH.num : ℝ)| ≤ (m : ℝ) := by
    rw [← natAbs_cast_real]; exact_mod_cast le_max_right xL.num.natAbs xH.num.natAbs
  have hx_abs : |x| ≤ (m : ℝ) / (xL.den : ℝ) := by
    rw [abs_le]
    have hL' : -(m : ℝ) / (xL.den : ℝ) ≤ boxRatVal xL := by
      simp only [boxRatVal]
      exact div_le_div_of_nonneg_right (abs_le.mp hmL).1 hd_r.le
    have hH' : boxRatVal xH ≤ (m : ℝ) / (xL.den : ℝ) := by
      simp only [boxRatVal, ← hden]
      exact div_le_div_of_nonneg_right (abs_le.mp hmH).2 hd_r.le
    have hneg : -(m : ℝ) / (xL.den : ℝ) = -((m : ℝ) / (xL.den : ℝ)) := neg_div _ _
    constructor <;> linarith
  have hceil := divCeilNat_spec (m * Q_NAT) xL.den hpos
  have hbound : (m : ℝ) / (xL.den : ℝ) ≤ (boxMaxAbsQ xL xH : ℝ) / (Q_NAT : ℝ) := by
    unfold boxMaxAbsQ
    rw [div_le_div_iff₀ hd_r hQ]
    simpa [m, Nat.cast_mul] using hceil
  exact le_trans hx_abs hbound

lemma checkTanFnAux_spec (tanFn : Nat → Nat) : ∀ n,
    checkTanFnAux tanFn n = true →
    tanFn 0 = 0 ∧ ∀ i, i < n → tanFn i < tanFn (i + 1)
  | 0, h => by
    unfold checkTanFnAux at h
    simp only [decide_eq_true_eq, beq_iff_eq] at h
    exact ⟨h, fun i hi => by omega⟩
  | n + 1, h => by
    unfold checkTanFnAux at h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    have ih := checkTanFnAux_spec tanFn n h.2
    refine ⟨ih.1, fun i hi => ?_⟩
    by_cases heq : i = n
    · subst heq; exact h.1
    · exact ih.2 i (by omega)

lemma checkTanFn_spec {tanFn : Nat → Nat} (ht : checkTanFn tanFn = true) :
    tanFn 0 = 0 ∧ tanFn 360 = 360 ∧
    (∀ i, i < 360 → tanFn i < tanFn (i + 1)) ∧
    (∀ i, i ≤ 360 → tanFn i ≤ 360) := by
  unfold checkTanFn at ht
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ht
  have haux := checkTanFnAux_spec tanFn 360 ht.2
  have hmono : ∀ i j, i ≤ j → j ≤ 360 → tanFn i ≤ tanFn j := by
    intro i j hij hj
    induction j with
    | zero => simp [Nat.le_zero.mp hij]
    | succ m ih =>
      by_cases heq : i = m + 1
      · subst heq; exact le_rfl
      · exact le_trans (ih (by omega) (by omega)) (le_of_lt (haux.2 m (by omega)))
  exact ⟨haux.1, ht.1, haux.2, fun i hi => ht.1 ▸ hmono i 360 hi le_rfl⟩

noncomputable def gridAngle (tanFn : Nat → Nat) (j : Nat) : ℝ :=
  ((j / 360 : Nat) : ℝ) * (Real.pi / 2) + 2 * Real.arctan ((tanFn (j % 360) : ℝ) / 360)

lemma gridAngle_zero {tanFn : Nat → Nat} (ht : checkTanFn tanFn = true) :
    gridAngle tanFn 0 = 0 := by
  have h0 := (checkTanFn_spec ht).1
  simp [gridAngle, h0]

lemma gridAngle_360 {tanFn : Nat → Nat} (ht : checkTanFn tanFn = true) :
    gridAngle tanFn 1440 = 2 * Real.pi := by
  have h0 := (checkTanFn_spec ht).1
  simp only [gridAngle, show (1440 : Nat) / 360 = 4 by decide, show (1440 : Nat) % 360 = 0 by decide, h0]
  norm_num; ring

lemma gridAngle_step_lt {tanFn : Nat → Nat} (ht : checkTanFn tanFn = true) (j : Nat) :
    gridAngle tanFn j < gridAngle tanFn (j + 1) := by
  obtain ⟨h0, h90, hinc, hle⟩ := checkTanFn_spec ht
  set r := j % 360
  set q := j / 360
  by_cases hr : r < 359
  · have hq1 : (j + 1) / 360 = q := by omega
    have hr1 : (j + 1) % 360 = r + 1 := by omega
    simp only [gridAngle, hq1, hr1]
    have hlt : (tanFn r : ℝ) / 360 < (tanFn (r + 1) : ℝ) / 360 := by
      have : (tanFn r : ℝ) < (tanFn (r + 1) : ℝ) := by exact_mod_cast hinc r (by omega)
      linarith
    have ha := Real.arctan_strictMono hlt
    linarith
  · have hr89 : r = 359 := by omega
    have hq1 : (j + 1) / 360 = q + 1 := by omega
    have hr1 : (j + 1) % 360 = 0 := by omega
    simp only [gridAngle, hq1, hr1, h0]
    have hlt : (tanFn 359 : ℝ) / 360 < 1 := by
      have : tanFn 359 < 360 := h90 ▸ hinc 359 (by omega)
      have hr' : (tanFn 359 : ℝ) < 360 := by exact_mod_cast this
      linarith
    have ha : Real.arctan ((tanFn 359 : ℝ) / 360) < Real.pi / 4 := by
      rw [← Real.arctan_one]; exact Real.arctan_strictMono hlt
    have hq1_r : ((q + 1 : ℕ) : ℝ) * (Real.pi / 2) = (q : ℝ) * (Real.pi / 2) + Real.pi / 2 := by
      push_cast; ring
    have hjmod : j % 360 = 359 := hr89
    simp only [hjmod, Nat.cast_zero, zero_div, Real.arctan_zero, mul_zero, add_zero]
    linarith

lemma gridAngle_mono {tanFn : Nat → Nat} (ht : checkTanFn tanFn = true) {i j : Nat}
    (hij : i ≤ j) : gridAngle tanFn i ≤ gridAngle tanFn j := by
  induction j with
  | zero => simp [Nat.le_zero.mp hij]
  | succ m ih =>
    by_cases heq : i = m + 1
    · subst heq; exact le_rfl
    · exact le_trans (ih (by omega)) (le_of_lt (gridAngle_step_lt ht m))

lemma gridAngle_strictMono {tanFn : Nat → Nat} (ht : checkTanFn tanFn = true) {i j : Nat}
    (hij : i < j) : gridAngle tanFn i < gridAngle tanFn j :=
  lt_of_lt_of_le (gridAngle_step_lt ht i) (gridAngle_mono ht (by omega))

lemma gridAngle_add_90 (tanFn : Nat → Nat) (j : Nat) :
    gridAngle tanFn (j + 360) = gridAngle tanFn j + Real.pi / 2 := by
  simp only [gridAngle, show (j + 360) / 360 = j / 360 + 1 by omega,
    show (j + 360) % 360 = j % 360 by omega, Nat.cast_add, Nat.cast_one]
  ring

lemma circlePoint_cos_sin (q t : Nat) :
    let (ux, uy, den) := circlePoint q t
    let θ := (q : ℝ) * (Real.pi / 2) + 2 * Real.arctan ((t : ℝ) / 360)
    (0 : ℝ) < (den : ℝ) ∧
    (ux : ℝ) / (den : ℝ) = Real.cos θ ∧
    (uy : ℝ) / (den : ℝ) = Real.sin θ := by
  set α := Real.arctan ((t : ℝ) / 360)
  set x : ℝ := (t : ℝ) / 360
  have h1x : 0 < 1 + x ^ 2 := by positivity
  have hcos_a : Real.cos α = 1 / Real.sqrt (1 + x ^ 2) := Real.cos_arctan x
  have hsin_a : Real.sin α = x / Real.sqrt (1 + x ^ 2) := Real.sin_arctan x
  have hsq : Real.sqrt (1 + x ^ 2) ^ 2 = 1 + x ^ 2 := Real.sq_sqrt h1x.le
  have hcos2 : Real.cos (2 * α) = (1 - x ^ 2) / (1 + x ^ 2) := by
    rw [Real.cos_two_mul, hcos_a, div_pow, one_pow, hsq]; field_simp [h1x.ne']; ring
  have hsin2 : Real.sin (2 * α) = (2 * x) / (1 + x ^ 2) := by
    rw [Real.sin_two_mul, hsin_a, hcos_a]
    have hmul : Real.sqrt (1 + x ^ 2) * Real.sqrt (1 + x ^ 2) = 1 + x ^ 2 := by rw [← sq, hsq]
    rw [show 2 * (x / Real.sqrt (1 + x ^ 2)) * (1 / Real.sqrt (1 + x ^ 2)) =
        (2 * x) / (Real.sqrt (1 + x ^ 2) * Real.sqrt (1 + x ^ 2)) by ring, hmul]
  have hden_pos : (0 : ℝ) < ((129600 + t * t : Nat) : ℝ) := by positivity
  have hc0 : (((pythDen * pythDen - Int.ofNat t * Int.ofNat t : Int) : ℝ) / ((129600 + t * t : Nat) : ℝ)) = Real.cos (2 * α) := by
    rw [hcos2]; unfold pythDen; simp only [x, Int.ofNat_eq_natCast]; push_cast; field_simp [h1x.ne']; ring
  have hs0 : (((2 * pythDen * Int.ofNat t : Int) : ℝ) / ((129600 + t * t : Nat) : ℝ)) = Real.sin (2 * α) := by
    rw [hsin2]; unfold pythDen; simp only [x, Int.ofNat_eq_natCast]; push_cast; field_simp [h1x.ne']; ring
  have hq_mod : ∃ k : Nat, q = 4 * k + q % 4 := ⟨q / 4, by omega⟩
  rcases hq_mod with ⟨k, hqk⟩
  have hper : ∀ φ : ℝ,
      Real.cos ((q : ℝ) * (Real.pi / 2) + φ) = Real.cos (((q % 4 : Nat) : ℝ) * (Real.pi / 2) + φ) ∧
      Real.sin ((q : ℝ) * (Real.pi / 2) + φ) = Real.sin (((q % 4 : Nat) : ℝ) * (Real.pi / 2) + φ) := by
    intro φ
    have harg : (q : ℝ) * (Real.pi / 2) + φ = (((q % 4 : Nat) : ℝ) * (Real.pi / 2) + φ) + (k : ℕ) * (2 * Real.pi) := by
      conv_lhs => rw [hqk]
      push_cast; ring
    rw [harg]
    exact ⟨Real.cos_add_nat_mul_two_pi _ k, Real.sin_add_nat_mul_two_pi _ k⟩
  have h4 : q % 4 = 0 ∨ q % 4 = 1 ∨ q % 4 = 2 ∨ q % 4 = 3 := by omega
  unfold circlePoint
  dsimp only
  rcases h4 with hm | hm | hm | hm <;> simp only [hm]
  · refine ⟨hden_pos, ?_, ?_⟩
    · rw [(hper (2 * α)).1, hm]; simpa [zero_mul, zero_add] using hc0
    · rw [(hper (2 * α)).2, hm]; simpa [zero_mul, zero_add] using hs0
  · refine ⟨hden_pos, ?_, ?_⟩
    · rw [(hper (2 * α)).1, hm]; simp only [Nat.cast_one, one_mul, add_comm (Real.pi / 2), Real.cos_add_pi_div_two]
      rw [Int.cast_neg, neg_div, hs0]
    · rw [(hper (2 * α)).2, hm]; simp only [Nat.cast_one, one_mul, add_comm (Real.pi / 2), Real.sin_add_pi_div_two]
      exact hc0
  · refine ⟨hden_pos, ?_, ?_⟩
    · rw [(hper (2 * α)).1, hm]
      rw [show ((2 : Nat) : ℝ) * (Real.pi / 2) + 2 * α = 2 * α + Real.pi by push_cast; ring, Real.cos_add_pi]
      rw [Int.cast_neg, neg_div, hc0]
    · rw [(hper (2 * α)).2, hm]
      rw [show ((2 : Nat) : ℝ) * (Real.pi / 2) + 2 * α = 2 * α + Real.pi by push_cast; ring, Real.sin_add_pi]
      rw [Int.cast_neg, neg_div, hs0]
  · refine ⟨hden_pos, ?_, ?_⟩
    · rw [(hper (2 * α)).1, hm]
      rw [show ((3 : Nat) : ℝ) * (Real.pi / 2) + 2 * α = (2 * α + Real.pi) + Real.pi / 2 by push_cast; ring,
        Real.cos_add_pi_div_two, Real.sin_add_pi, neg_neg]
      exact hs0
    · rw [(hper (2 * α)).2, hm]
      rw [show ((3 : Nat) : ℝ) * (Real.pi / 2) + 2 * α = (2 * α + Real.pi) + Real.pi / 2 by push_cast; ring,
        Real.sin_add_pi_div_two, Real.cos_add_pi]
      rw [Int.cast_neg, neg_div, hc0]

lemma gridPoint_cos_sin {tanFn : Nat → Nat} (j : Nat) :
    let (ux, uy, den) := gridPoint tanFn j
    (0 : ℝ) < (den : ℝ) ∧
    (ux : ℝ) / (den : ℝ) = Real.cos (gridAngle tanFn j) ∧
    (uy : ℝ) / (den : ℝ) = Real.sin (gridAngle tanFn j) := by
  unfold gridPoint
  have h := circlePoint_cos_sin ((j % 1440) / 360) (tanFn ((j % 1440) % 360))
  have hmod90 : (j % 1440) % 360 = j % 360 := by omega
  have hq : ∃ k : Nat, j / 360 = 4 * k + (j % 1440) / 360 := ⟨j / 1440, by omega⟩
  rcases hq with ⟨k, hqk⟩
  have harg : gridAngle tanFn j =
      ((((j % 1440) / 360 : Nat) : ℝ) * (Real.pi / 2) + 2 * Real.arctan ((tanFn ((j % 1440) % 360) : ℝ) / 360)) +
      (k : ℕ) * (2 * Real.pi) := by
    unfold gridAngle; rw [hqk, hmod90]; push_cast; ring
  rw [harg, Real.cos_add_nat_mul_two_pi, Real.sin_add_nat_mul_two_pi]
  exact h


noncomputable def arcMinorantFn (m : MinorantBound) (conj : Bool) (cx cy : Int)
    (a2 u3 v3 u4 v4 : ℝ) (θ : ℝ) : ℝ :=
  let sd := if conj then -m.sd else m.sd
  let q2 := if conj then -m.q2 else m.q2
  let q3 := if conj then -m.q3 else m.q3
  let q4 := if conj then -m.q4 else m.q4
  qVal m.e0 +
  (qVal m.p2 * Real.cos (2 * θ) + qVal q2 * Real.sin (2 * θ)) * a2 +
  (qVal m.p3 * Real.cos (3 * θ) + qVal q3 * Real.sin (3 * θ)) * u3 +
  (-qVal m.p3 * Real.sin (3 * θ) + qVal q3 * Real.cos (3 * θ)) * v3 +
  (qVal m.p4 * Real.cos (4 * θ) + qVal q4 * Real.sin (4 * θ)) * u4 +
  (-qVal m.p4 * Real.sin (4 * θ) + qVal q4 * Real.cos (4 * θ)) * v4 -
  ((cx : ℝ) / (cDen : ℝ) * (qVal m.cd * Real.cos θ - qVal sd * Real.sin θ) +
   (cy : ℝ) / (cDen : ℝ) * (qVal m.cd * Real.sin θ + qVal sd * Real.cos θ))

lemma arcMinorantFn_le_norm {bkList : List Nat} (hbk : checkCauchyList bkList = true)
    {K : Nat} {cd sd0 : Int} {ptsBlks : List (List DualSample)} {m : MinorantBound}
    (hmin : checkMinorant bkList K cd sd0 ptsBlks m = true)
    (conj : Bool) (cx cy : Int)
    {F : ℂ → ℂ} (hF : InBlochClass F)
    (ha2im : (taylorCoeff (deriv F) 2).im = 0)
    (ha3le : ‖taylorCoeff (deriv F) 3‖ ≤ 331 / 100) (θ : ℝ) :
    let c : ℂ := ((cx : ℝ) / (cDen : ℝ)) + ((cy : ℝ) / (cDen : ℝ)) * I
    arcMinorantFn m conj cx cy (taylorCoeff (deriv F) 2).re
      (taylorCoeff (deriv F) 3).re (taylorCoeff (deriv F) 3).im
      (taylorCoeff (deriv F) 4).re (taylorCoeff (deriv F) 4).im θ ≤
      ‖F (((1 / Real.sqrt 3 : ℝ) : ℂ) * Complex.exp ((θ : ℂ) * I)) - c‖ := by
  intro c
  set uθ : ℂ := Complex.exp ((θ : ℂ) * I)
  have huθ_norm : ‖uθ‖ = 1 := Complex.norm_exp_ofReal_mul_I θ
  set dir0 : ℂ := ⟨qVal m.cd, -qVal m.sd⟩
  have hexp2 : uθ ^ 2 = (Real.cos (2 * θ) : ℂ) + (Real.sin (2 * θ) : ℂ) * I := by
    simp only [uθ, ← Complex.exp_nat_mul]
    rw [show (2 : ℕ) * ((θ : ℂ) * I) = (((2 * θ : ℝ) : ℂ) * I) by push_cast; ring]
    simpa [Complex.ofReal_cos, Complex.ofReal_sin] using Complex.exp_mul_I ((2 * θ : ℝ) : ℂ)
  have hexp3 : uθ ^ 3 = (Real.cos (3 * θ) : ℂ) + (Real.sin (3 * θ) : ℂ) * I := by
    simp only [uθ, ← Complex.exp_nat_mul]
    rw [show (3 : ℕ) * ((θ : ℂ) * I) = (((3 * θ : ℝ) : ℂ) * I) by push_cast; ring]
    simpa [Complex.ofReal_cos, Complex.ofReal_sin] using Complex.exp_mul_I ((3 * θ : ℝ) : ℂ)
  have hexp4 : uθ ^ 4 = (Real.cos (4 * θ) : ℂ) + (Real.sin (4 * θ) : ℂ) * I := by
    simp only [uθ, ← Complex.exp_nat_mul]
    rw [show (4 : ℕ) * ((θ : ℂ) * I) = (((4 * θ : ℝ) : ℂ) * I) by push_cast; ring]
    simpa [Complex.ofReal_cos, Complex.ofReal_sin] using Complex.exp_mul_I ((4 * θ : ℝ) : ℂ)
  have hexp1 : uθ = (Real.cos θ : ℂ) + (Real.sin θ : ℂ) * I := by
    simpa [Complex.ofReal_cos, Complex.ofReal_sin] using Complex.exp_mul_I (θ : ℂ)
  cases conj with
  | false =>
    obtain ⟨hG_B, _, hG_c⟩ := bloch_rotate hF θ
    set G : ℂ → ℂ := fun w => starRingEnd ℂ uθ * F (uθ * w)
    have hGa3 : ‖taylorCoeff (deriv G) 3‖ ≤ 331 / 100 := by
      rw [hG_c 3, norm_mul, norm_pow, huθ_norm, one_pow, one_mul]; exact ha3le
    obtain ⟨_, _, hdir_le, _, _, hms⟩ := checkMinorant_sound hbk hmin hG_B hGa3
    have hdir0_norm : ‖dir0‖ ≤ 1 := by
      have heq : ‖dir0‖ = ‖(⟨qVal m.cd, qVal m.sd⟩ : ℂ)‖ := by
        have hsq : ‖dir0‖ ^ 2 = ‖(⟨qVal m.cd, qVal m.sd⟩ : ℂ)‖ ^ 2 := by
          rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]; ring
        nlinarith [norm_nonneg dir0, norm_nonneg (⟨qVal m.cd, qVal m.sd⟩ : ℂ)]
      rw [heq]; exact hdir_le
    have hnorm : (dir0 * (starRingEnd ℂ uθ * (F (uθ * ((1 / Real.sqrt 3 : ℝ) : ℂ)) - c))).re ≤
        ‖F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c‖ := by
      rw [mul_comm uθ]
      calc _ ≤ ‖dir0 * (starRingEnd ℂ uθ * (F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c))‖ := Complex.re_le_norm _
        _ = ‖dir0‖ * (‖starRingEnd ℂ uθ‖ * ‖F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c‖) := by rw [norm_mul, norm_mul]
        _ ≤ 1 * (1 * ‖F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c‖) := by
            rw [Complex.norm_conj, huθ_norm]
            exact mul_le_mul_of_nonneg_right hdir0_norm (by positivity)
        _ = _ := by ring
    have hsub : (dir0 * (starRingEnd ℂ uθ * (F (uθ * ((1 / Real.sqrt 3 : ℝ) : ℂ)) - c))).re =
        (dir0 * G ((1 / Real.sqrt 3 : ℝ) : ℂ)).re - (dir0 * (starRingEnd ℂ uθ * c)).re := by
      simp only [G]; rw [← Complex.sub_re]; congr 1; ring
    have hcterm : (dir0 * (starRingEnd ℂ uθ * c)).re =
        (cx : ℝ) / (cDen : ℝ) * (qVal m.cd * Real.cos θ - qVal m.sd * Real.sin θ) +
        (cy : ℝ) / (cDen : ℝ) * (qVal m.cd * Real.sin θ + qVal m.sd * Real.cos θ) := by
      have hc_eq : c = ⟨(cx : ℝ) / (cDen : ℝ), (cy : ℝ) / (cDen : ℝ)⟩ := by apply Complex.ext <;> simp [c]
      rw [hc_eq]
      simp only [dir0, hexp1, map_add, map_mul, Complex.conj_ofReal, Complex.conj_I,
        Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
        Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.neg_re, Complex.neg_im]
      ring
    have ha2eq : qVal m.p2 * (taylorCoeff (deriv G) 2).re + qVal m.q2 * (taylorCoeff (deriv G) 2).im =
        (qVal m.p2 * Real.cos (2 * θ) + qVal m.q2 * Real.sin (2 * θ)) * (taylorCoeff (deriv F) 2).re := by
      rw [hG_c 2, hexp2]
      simp only [Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im, Complex.ofReal_re,
        Complex.ofReal_im, Complex.I_re, Complex.I_im, ha2im]
      ring
    have ha3eq : qVal m.p3 * (taylorCoeff (deriv G) 3).re + qVal m.q3 * (taylorCoeff (deriv G) 3).im =
        (qVal m.p3 * Real.cos (3 * θ) + qVal m.q3 * Real.sin (3 * θ)) * (taylorCoeff (deriv F) 3).re +
        (-qVal m.p3 * Real.sin (3 * θ) + qVal m.q3 * Real.cos (3 * θ)) * (taylorCoeff (deriv F) 3).im := by
      rw [hG_c 3, hexp3]
      simp only [Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im, Complex.ofReal_re,
        Complex.ofReal_im, Complex.I_re, Complex.I_im]
      ring
    have ha4eq : qVal m.p4 * (taylorCoeff (deriv G) 4).re + qVal m.q4 * (taylorCoeff (deriv G) 4).im =
        (qVal m.p4 * Real.cos (4 * θ) + qVal m.q4 * Real.sin (4 * θ)) * (taylorCoeff (deriv F) 4).re +
        (-qVal m.p4 * Real.sin (4 * θ) + qVal m.q4 * Real.cos (4 * θ)) * (taylorCoeff (deriv F) 4).im := by
      rw [hG_c 4, hexp4]
      simp only [Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im, Complex.ofReal_re,
        Complex.ofReal_im, Complex.I_re, Complex.I_im]
      ring
    simp only [arcMinorantFn, Bool.false_eq_true, ↓reduceIte]
    have hr0_c : ((1 / Real.sqrt 3 : ℝ) : ℂ) = (1 / Real.sqrt 3 : ℂ) := by simp
    have hms' : qVal m.e0 + (qVal m.p2 * (taylorCoeff (deriv G) 2).re + qVal m.q2 * (taylorCoeff (deriv G) 2).im) +
        (qVal m.p3 * (taylorCoeff (deriv G) 3).re + qVal m.q3 * (taylorCoeff (deriv G) 3).im) +
        (qVal m.p4 * (taylorCoeff (deriv G) 4).re + qVal m.q4 * (taylorCoeff (deriv G) 4).im) ≤
        (dir0 * G ((1 / Real.sqrt 3 : ℝ) : ℂ)).re := by
      rw [hr0_c]; exact hms
    linarith
  | true =>
    obtain ⟨hG1_B, _, hG1_c⟩ := bloch_rotate hF θ
    set G1 : ℂ → ℂ := fun w => starRingEnd ℂ uθ * F (uθ * w)
    obtain ⟨hG2_B, _, hG2_c⟩ := bloch_conjugate hG1_B
    set G2 : ℂ → ℂ := fun w => starRingEnd ℂ (G1 (starRingEnd ℂ w))
    have hG2a3 : ‖taylorCoeff (deriv G2) 3‖ ≤ 331 / 100 := by
      rw [hG2_c 3, hG1_c 3, Complex.norm_conj, norm_mul, norm_pow, huθ_norm, one_pow, one_mul]; exact ha3le
    obtain ⟨_, _, hdir_le, _, _, hms⟩ := checkMinorant_sound hbk hmin hG2_B hG2a3
    have hdir0_norm : ‖dir0‖ ≤ 1 := by
      have heq : ‖dir0‖ = ‖(⟨qVal m.cd, qVal m.sd⟩ : ℂ)‖ := by
        have hsq : ‖dir0‖ ^ 2 = ‖(⟨qVal m.cd, qVal m.sd⟩ : ℂ)‖ ^ 2 := by
          rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]; ring
        nlinarith [norm_nonneg dir0, norm_nonneg (⟨qVal m.cd, qVal m.sd⟩ : ℂ)]
      rw [heq]; exact hdir_le
    have hG2_val : G2 ((1 / Real.sqrt 3 : ℝ) : ℂ) =
        uθ * starRingEnd ℂ (F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ)) := by
      simp only [G2, G1, Complex.conj_ofReal, map_mul, starRingEnd_self_apply, mul_comm uθ]
    have hnorm : (dir0 * (uθ * starRingEnd ℂ (F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c))).re ≤
        ‖F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c‖ := by
      calc _ ≤ ‖dir0 * (uθ * starRingEnd ℂ (F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c))‖ := Complex.re_le_norm _
        _ = ‖dir0‖ * (‖uθ‖ * ‖starRingEnd ℂ (F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c)‖) := by rw [norm_mul, norm_mul]
        _ ≤ 1 * (1 * ‖F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c‖) := by
            rw [huθ_norm, Complex.norm_conj]
            exact mul_le_mul_of_nonneg_right hdir0_norm (by positivity)
        _ = _ := by ring
    have hsub : (dir0 * (uθ * starRingEnd ℂ (F (((1 / Real.sqrt 3 : ℝ) : ℂ) * uθ) - c))).re =
        (dir0 * G2 ((1 / Real.sqrt 3 : ℝ) : ℂ)).re - (dir0 * (uθ * starRingEnd ℂ c)).re := by
      rw [hG2_val, ← Complex.sub_re]; congr 1; simp only [map_sub]; ring
    have hcterm : (dir0 * (uθ * starRingEnd ℂ c)).re =
        (cx : ℝ) / (cDen : ℝ) * (qVal m.cd * Real.cos θ - qVal (-m.sd) * Real.sin θ) +
        (cy : ℝ) / (cDen : ℝ) * (qVal m.cd * Real.sin θ + qVal (-m.sd) * Real.cos θ) := by
      have hc_eq : c = ⟨(cx : ℝ) / (cDen : ℝ), (cy : ℝ) / (cDen : ℝ)⟩ := by apply Complex.ext <;> simp [c]
      rw [hc_eq]
      simp only [dir0, hexp1, qVal, Complex.conj_re, Complex.conj_im,
        Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
        Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im, Int.cast_neg]
      ring
    have ha2eq : qVal m.p2 * (taylorCoeff (deriv G2) 2).re + qVal m.q2 * (taylorCoeff (deriv G2) 2).im =
        (qVal m.p2 * Real.cos (2 * θ) + qVal (-m.q2) * Real.sin (2 * θ)) * (taylorCoeff (deriv F) 2).re := by
      rw [hG2_c 2, hG1_c 2, hexp2]
      simp only [qVal, Int.cast_neg, Complex.conj_re, Complex.conj_im, Complex.mul_re, Complex.mul_im,
        Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im, ha2im]
      ring
    have ha3eq : qVal m.p3 * (taylorCoeff (deriv G2) 3).re + qVal m.q3 * (taylorCoeff (deriv G2) 3).im =
        (qVal m.p3 * Real.cos (3 * θ) + qVal (-m.q3) * Real.sin (3 * θ)) * (taylorCoeff (deriv F) 3).re +
        (-qVal m.p3 * Real.sin (3 * θ) + qVal (-m.q3) * Real.cos (3 * θ)) * (taylorCoeff (deriv F) 3).im := by
      rw [hG2_c 3, hG1_c 3, hexp3]
      simp only [qVal, Int.cast_neg, Complex.conj_re, Complex.conj_im, Complex.mul_re, Complex.mul_im,
        Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
      ring
    have ha4eq : qVal m.p4 * (taylorCoeff (deriv G2) 4).re + qVal m.q4 * (taylorCoeff (deriv G2) 4).im =
        (qVal m.p4 * Real.cos (4 * θ) + qVal (-m.q4) * Real.sin (4 * θ)) * (taylorCoeff (deriv F) 4).re +
        (-qVal m.p4 * Real.sin (4 * θ) + qVal (-m.q4) * Real.cos (4 * θ)) * (taylorCoeff (deriv F) 4).im := by
      rw [hG2_c 4, hG1_c 4, hexp4]
      simp only [qVal, Int.cast_neg, Complex.conj_re, Complex.conj_im, Complex.mul_re, Complex.mul_im,
        Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
      ring
    simp only [arcMinorantFn, ↓reduceIte]
    have hr0_c : ((1 / Real.sqrt 3 : ℝ) : ℂ) = (1 / Real.sqrt 3 : ℂ) := by simp
    have hms' : qVal m.e0 + (qVal m.p2 * (taylorCoeff (deriv G2) 2).re + qVal m.q2 * (taylorCoeff (deriv G2) 2).im) +
        (qVal m.p3 * (taylorCoeff (deriv G2) 3).re + qVal m.q3 * (taylorCoeff (deriv G2) 3).im) +
        (qVal m.p4 * (taylorCoeff (deriv G2) 4).re + qVal m.q4 * (taylorCoeff (deriv G2) 4).im) ≤
        (dir0 * G2 ((1 / Real.sqrt 3 : ℝ) : ℂ)).re := by
      rw [hr0_c]; exact hms
    linarith

private lemma trig_ab_hasDerivAt (k A B θ : ℝ) :
    HasDerivAt (fun t : ℝ => A * Real.cos (k * t) + B * Real.sin (k * t))
      (k * (-A * Real.sin (k * θ) + B * Real.cos (k * θ))) θ := by
  have hk : HasDerivAt (fun t : ℝ => k * t) k θ := by simpa using (hasDerivAt_id θ).const_mul k
  have hc := (Real.hasDerivAt_cos (k * θ)).comp θ hk
  have hs := (Real.hasDerivAt_sin (k * θ)).comp θ hk
  have hval : A * (-Real.sin (k * θ) * k) + B * (Real.cos (k * θ) * k) =
      k * (-A * Real.sin (k * θ) + B * Real.cos (k * θ)) := by ring
  exact hval ▸ (hc.const_mul A).fun_add (hs.const_mul B)

private lemma trig_cs_abs_le (A B φ : ℝ) :
    |A * Real.cos φ + B * Real.sin φ| ≤ Real.sqrt (A ^ 2 + B ^ 2) := by
  have hsq : (A * Real.cos φ + B * Real.sin φ) ^ 2 ≤ A ^ 2 + B ^ 2 := by
    have h1 : (A * Real.cos φ + B * Real.sin φ) ^ 2 + (A * Real.sin φ - B * Real.cos φ) ^ 2 =
        (A ^ 2 + B ^ 2) * (Real.cos φ ^ 2 + Real.sin φ ^ 2) := by ring
    rw [Real.cos_sq_add_sin_sq, mul_one] at h1
    nlinarith [sq_nonneg (A * Real.sin φ - B * Real.cos φ)]
  have hrt : Real.sqrt (A ^ 2 + B ^ 2) ^ 2 = A ^ 2 + B ^ 2 := Real.sq_sqrt (by positivity)
  rw [abs_le]; constructor <;> nlinarith [Real.sqrt_nonneg (A ^ 2 + B ^ 2)]

private lemma trig_harmonic_contDiff_and_dd (e0 A1 B1 A2 B2 A3 B3 A4 B4 : ℝ) :
    let f : ℝ → ℝ := fun θ => e0 + (A2 * Real.cos (2 * θ) + B2 * Real.sin (2 * θ)) +
      (A3 * Real.cos (3 * θ) + B3 * Real.sin (3 * θ)) +
      (A4 * Real.cos (4 * θ) + B4 * Real.sin (4 * θ)) - (A1 * Real.cos θ + B1 * Real.sin θ)
    ContDiff ℝ 2 f ∧
    ∀ θ : ℝ, deriv (deriv f) θ =
      -4 * (A2 * Real.cos (2 * θ) + B2 * Real.sin (2 * θ)) +
      -9 * (A3 * Real.cos (3 * θ) + B3 * Real.sin (3 * θ)) +
      -16 * (A4 * Real.cos (4 * θ) + B4 * Real.sin (4 * θ)) +
      (A1 * Real.cos θ + B1 * Real.sin θ) := by
  intro f
  have htrig_cd : ∀ (k : ℝ), ContDiff ℝ 2 (fun θ : ℝ => Real.cos (k * θ)) ∧
      ContDiff ℝ 2 (fun θ : ℝ => Real.sin (k * θ)) := fun k =>
    ⟨Real.contDiff_cos.comp (contDiff_const.mul contDiff_id),
     Real.contDiff_sin.comp (contDiff_const.mul contDiff_id)⟩
  have hcd : ContDiff ℝ 2 f :=
    ((((contDiff_const.add ((contDiff_const.mul (htrig_cd 2).1).add (contDiff_const.mul (htrig_cd 2).2))).add
      ((contDiff_const.mul (htrig_cd 3).1).add (contDiff_const.mul (htrig_cd 3).2))).add
      ((contDiff_const.mul (htrig_cd 4).1).add (contDiff_const.mul (htrig_cd 4).2))).sub
      ((contDiff_const.mul Real.contDiff_cos).add (contDiff_const.mul Real.contDiff_sin)))
  have hd1 : ∀ θ : ℝ, deriv f θ =
      (2 * (-A2 * Real.sin (2 * θ) + B2 * Real.cos (2 * θ))) +
      (3 * (-A3 * Real.sin (3 * θ) + B3 * Real.cos (3 * θ))) +
      (4 * (-A4 * Real.sin (4 * θ) + B4 * Real.cos (4 * θ))) -
      (-A1 * Real.sin θ + B1 * Real.cos θ) := by
    intro θ
    have h1 := trig_ab_hasDerivAt 1 A1 B1 θ; simp only [one_mul] at h1
    have h2 := trig_ab_hasDerivAt 2 A2 B2 θ
    have h3 := trig_ab_hasDerivAt 3 A3 B3 θ
    have h4 := trig_ab_hasDerivAt 4 A4 B4 θ
    simpa [f, zero_add] using (((((hasDerivAt_const θ e0).fun_add h2).fun_add h3).fun_add h4).fun_sub h1).deriv
  refine ⟨hcd, fun θ => ?_⟩
  have heq : deriv f = fun t : ℝ =>
      (2 * B2 * Real.cos (2 * t) + (-2 * A2) * Real.sin (2 * t)) +
      (3 * B3 * Real.cos (3 * t) + (-3 * A3) * Real.sin (3 * t)) +
      (4 * B4 * Real.cos (4 * t) + (-4 * A4) * Real.sin (4 * t)) -
      (B1 * Real.cos (1 * t) + (-A1) * Real.sin (1 * t)) := by
    ext t; rw [hd1 t]; simp only [one_mul]; ring
  rw [heq]
  have h1 := trig_ab_hasDerivAt 1 B1 (-A1) θ
  have h2 := trig_ab_hasDerivAt 2 (2 * B2) (-2 * A2) θ
  have h3 := trig_ab_hasDerivAt 3 (3 * B3) (-3 * A3) θ
  have h4 := trig_ab_hasDerivAt 4 (4 * B4) (-4 * A4) θ
  convert (((h2.fun_add h3).fun_add h4).fun_sub h1).deriv using 1; simp only [one_mul]; ring

private lemma scaled_coeff_dd_bound (k : Nat) (p q : Int) (conj : Bool) (pn aMaxQ : Nat) (u v : ℝ)
    (hp : ‖(⟨qVal p, qVal q⟩ : ℂ)‖ ≤ (pn : ℝ) / (Q_NAT : ℝ))
    (ha : Real.sqrt (u ^ 2 + v ^ 2) ≤ (aMaxQ : ℝ) / (Q_NAT : ℝ)) :
    let q' := if conj then -q else q
    (k : ℝ) * Real.sqrt ((qVal p * u + qVal q' * v) ^ 2 + (qVal q' * u - qVal p * v) ^ 2) ≤
      (divCeilNat (k * aMaxQ * pn) Q_NAT : ℝ) / (Q_NAT : ℝ) := by
  intro q'
  have hQ : (0 : ℝ) < (Q_NAT : ℝ) := Q_NAT_pos_r
  have hq_sq : qVal q' ^ 2 = qVal q ^ 2 := by
    cases conj
    · simp [q']
    · simp [q', qVal]; ring
  have hpn : qVal p ^ 2 + qVal q' ^ 2 ≤ ((pn : ℝ) / (Q_NAT : ℝ)) ^ 2 := by
    rw [hq_sq]
    have h1 := pow_le_pow_left₀ (norm_nonneg _) hp 2
    rw [Complex.sq_norm, Complex.normSq_apply] at h1; linarith
  have hsq : (qVal p * u + qVal q' * v) ^ 2 + (qVal q' * u - qVal p * v) ^ 2 ≤
      (((aMaxQ : ℝ) / (Q_NAT : ℝ)) * ((pn : ℝ) / (Q_NAT : ℝ))) ^ 2 := by
    have h1 : (qVal p * u + qVal q' * v) ^ 2 + (qVal q' * u - qVal p * v) ^ 2 =
        (qVal p ^ 2 + qVal q' ^ 2) * (u ^ 2 + v ^ 2) := by ring
    have hau : u ^ 2 + v ^ 2 ≤ ((aMaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2 := by
      have := pow_le_pow_left₀ (Real.sqrt_nonneg _) ha 2
      rwa [Real.sq_sqrt (by positivity)] at this
    rw [h1, mul_pow, mul_comm (((aMaxQ : ℝ) / (Q_NAT : ℝ)) ^ 2)]
    exact mul_le_mul hpn hau (by positivity) (sq_nonneg _)
  have hrt : Real.sqrt ((qVal p * u + qVal q' * v) ^ 2 + (qVal q' * u - qVal p * v) ^ 2) ≤
      ((aMaxQ : ℝ) / (Q_NAT : ℝ)) * ((pn : ℝ) / (Q_NAT : ℝ)) := by
    calc _ ≤ Real.sqrt ((((aMaxQ : ℝ) / (Q_NAT : ℝ)) * ((pn : ℝ) / (Q_NAT : ℝ))) ^ 2) := Real.sqrt_le_sqrt hsq
      _ = _ := Real.sqrt_sq (by positivity)
  have hceil := divCeilNat_spec (k * aMaxQ * pn) Q_NAT (by unfold Q_NAT; decide)
  have h2 : (k : ℝ) * (((aMaxQ : ℝ) / (Q_NAT : ℝ)) * ((pn : ℝ) / (Q_NAT : ℝ))) ≤
      (divCeilNat (k * aMaxQ * pn) Q_NAT : ℝ) / (Q_NAT : ℝ) := by
    rw [show (k : ℝ) * (((aMaxQ : ℝ) / (Q_NAT : ℝ)) * ((pn : ℝ) / (Q_NAT : ℝ))) =
        ((k : ℝ) * (aMaxQ : ℝ) * (pn : ℝ)) / ((Q_NAT : ℝ) * (Q_NAT : ℝ)) by ring]
    rw [div_le_div_iff₀ (mul_pos hQ hQ) hQ]
    have hcr : (k : ℝ) * (aMaxQ : ℝ) * (pn : ℝ) ≤ (divCeilNat (k * aMaxQ * pn) Q_NAT : ℝ) * (Q_NAT : ℝ) := by
      simpa [Nat.cast_mul] using hceil
    linarith only [mul_le_mul_of_nonneg_right hcr hQ.le]
  have hmul := mul_le_mul_of_nonneg_left hrt (Nat.cast_nonneg (α := ℝ) k)
  exact le_trans hmul h2

lemma arcMinorantFn_contDiff_and_dd (m : MinorantBound) (conj : Bool) (cx cy : Int) (a2 u3 v3 u4 v4 : ℝ)
    (hdir : ‖(⟨qVal m.cd, qVal m.sd⟩ : ℂ)‖ ≤ 1)
    (hp2n : ‖(⟨qVal m.p2, qVal m.q2⟩ : ℂ)‖ ≤ (m.p2n : ℝ) / (Q_NAT : ℝ))
    (hp3n : ‖(⟨qVal m.p3, qVal m.q3⟩ : ℂ)‖ ≤ (m.p3n : ℝ) / (Q_NAT : ℝ))
    (hp4n : ‖(⟨qVal m.p4, qVal m.q4⟩ : ℂ)‖ ≤ (m.p4n : ℝ) / (Q_NAT : ℝ))
    {a2MaxQ a3MaxQ a4MaxQ cNormQ : Nat}
    (ha2b : |a2| ≤ (a2MaxQ : ℝ) / (Q_NAT : ℝ))
    (ha3b : Real.sqrt (u3 ^ 2 + v3 ^ 2) ≤ (a3MaxQ : ℝ) / (Q_NAT : ℝ))
    (ha4b : Real.sqrt (u4 ^ 2 + v4 ^ 2) ≤ (a4MaxQ : ℝ) / (Q_NAT : ℝ))
    (hcb : Real.sqrt (((cx : ℝ) / (cDen : ℝ)) ^ 2 + ((cy : ℝ) / (cDen : ℝ)) ^ 2) ≤ (cNormQ : ℝ) / (Q_NAT : ℝ)) :
    ContDiff ℝ 2 (arcMinorantFn m conj cx cy a2 u3 v3 u4 v4) ∧
    ∀ θ : ℝ, |deriv (deriv (arcMinorantFn m conj cx cy a2 u3 v3 u4 v4)) θ| ≤
      ((cNormQ + divCeilNat (4 * a2MaxQ * m.p2n) Q_NAT + divCeilNat (9 * a3MaxQ * m.p3n) Q_NAT + divCeilNat (16 * a4MaxQ * m.p4n) Q_NAT : Nat) : ℝ) /
        (Q_NAT : ℝ) := by
  set sd := if conj then -m.sd else m.sd
  set q2 := if conj then -m.q2 else m.q2
  set q3 := if conj then -m.q3 else m.q3
  set q4 := if conj then -m.q4 else m.q4
  set A1 : ℝ := (cx : ℝ) / (cDen : ℝ) * qVal m.cd + (cy : ℝ) / (cDen : ℝ) * qVal sd
  set B1 : ℝ := -(cx : ℝ) / (cDen : ℝ) * qVal sd + (cy : ℝ) / (cDen : ℝ) * qVal m.cd
  set A2 : ℝ := qVal m.p2 * a2
  set B2 : ℝ := qVal q2 * a2
  set A3 : ℝ := qVal m.p3 * u3 + qVal q3 * v3
  set A4 : ℝ := qVal m.p4 * u4 + qVal q4 * v4
  set B3 : ℝ := qVal q3 * u3 - qVal m.p3 * v3
  set B4 : ℝ := qVal q4 * u4 - qVal m.p4 * v4
  have hfn_eq : arcMinorantFn m conj cx cy a2 u3 v3 u4 v4 =
      fun θ : ℝ => qVal m.e0 + (A2 * Real.cos (2 * θ) + B2 * Real.sin (2 * θ)) +
        (A3 * Real.cos (3 * θ) + B3 * Real.sin (3 * θ)) +
        (A4 * Real.cos (4 * θ) + B4 * Real.sin (4 * θ)) -
        (A1 * Real.cos θ + B1 * Real.sin θ) := by
    ext θ; simp only [arcMinorantFn, A1, B1, A2, B2, A3, B3, A4, B4, sd, q2, q3, q4]; ring
  obtain ⟨hcd, hd2⟩ := trig_harmonic_contDiff_and_dd (qVal m.e0) A1 B1 A2 B2 A3 B3 A4 B4
  have hAB1 : Real.sqrt (A1 ^ 2 + B1 ^ 2) ≤ (cNormQ : ℝ) / (Q_NAT : ℝ) := by
    have hsq : A1 ^ 2 + B1 ^ 2 =
        (((cx : ℝ) / (cDen : ℝ)) ^ 2 + ((cy : ℝ) / (cDen : ℝ)) ^ 2) * (qVal m.cd ^ 2 + qVal sd ^ 2) := by
      simp only [A1, B1]; ring
    have hdir1 : qVal m.cd ^ 2 + qVal sd ^ 2 ≤ 1 := by
      have hsd_sq : qVal sd ^ 2 = qVal m.sd ^ 2 := by
        cases conj
        · simp [sd]
        · simp [sd, qVal]; ring
      rw [hsd_sq]
      have h1 := pow_le_pow_left₀ (norm_nonneg _) hdir 2
      rw [Complex.sq_norm, Complex.normSq_apply] at h1; linarith
    have hle : A1 ^ 2 + B1 ^ 2 ≤ ((cx : ℝ) / (cDen : ℝ)) ^ 2 + ((cy : ℝ) / (cDen : ℝ)) ^ 2 := by
      rw [hsq]; nlinarith [sq_nonneg ((cx : ℝ) / (cDen : ℝ)), sq_nonneg ((cy : ℝ) / (cDen : ℝ))]
    exact le_trans (Real.sqrt_le_sqrt hle) hcb
  have hAB2 : 4 * Real.sqrt (A2 ^ 2 + B2 ^ 2) ≤ (divCeilNat (4 * a2MaxQ * m.p2n) Q_NAT : ℝ) / (Q_NAT : ℝ) := by
    have h := scaled_coeff_dd_bound 4 m.p2 m.q2 conj m.p2n a2MaxQ a2 0 hp2n
      (by simpa [Real.sqrt_sq_eq_abs] using ha2b)
    simpa [A2, B2, q2] using h
  have hAB3 : 9 * Real.sqrt (A3 ^ 2 + B3 ^ 2) ≤ (divCeilNat (9 * a3MaxQ * m.p3n) Q_NAT : ℝ) / (Q_NAT : ℝ) := by
    have h := scaled_coeff_dd_bound 9 m.p3 m.q3 conj m.p3n a3MaxQ u3 v3 hp3n ha3b
    simpa [A3, B3, q3] using h
  have hAB4 : 16 * Real.sqrt (A4 ^ 2 + B4 ^ 2) ≤ (divCeilNat (16 * a4MaxQ * m.p4n) Q_NAT : ℝ) / (Q_NAT : ℝ) := by
    have h := scaled_coeff_dd_bound 16 m.p4 m.q4 conj m.p4n a4MaxQ u4 v4 hp4n ha4b
    simpa [A4, B4, q4] using h
  refine ⟨hfn_eq ▸ hcd, fun θ => ?_⟩
  rw [hfn_eq, hd2 θ]
  have htri : |-4 * (A2 * Real.cos (2 * θ) + B2 * Real.sin (2 * θ)) +
      -9 * (A3 * Real.cos (3 * θ) + B3 * Real.sin (3 * θ)) +
      -16 * (A4 * Real.cos (4 * θ) + B4 * Real.sin (4 * θ)) +
      (A1 * Real.cos θ + B1 * Real.sin θ)| ≤
      4 * |A2 * Real.cos (2 * θ) + B2 * Real.sin (2 * θ)| +
      9 * |A3 * Real.cos (3 * θ) + B3 * Real.sin (3 * θ)| +
      16 * |A4 * Real.cos (4 * θ) + B4 * Real.sin (4 * θ)| +
      |A1 * Real.cos θ + B1 * Real.sin θ| := by
    refine (abs_add_le _ _).trans (add_le_add_left ?_ _)
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · refine (abs_add_le _ _).trans ?_
      rw [abs_mul, abs_mul]; norm_num
    · rw [abs_mul]; norm_num
  push_cast; rw [add_div, add_div, add_div]
  linarith [trig_cs_abs_le A1 B1 θ, trig_cs_abs_le A2 B2 (2 * θ), trig_cs_abs_le A3 B3 (3 * θ),
    trig_cs_abs_le A4 B4 (4 * θ)]


end C57a.Bloch
