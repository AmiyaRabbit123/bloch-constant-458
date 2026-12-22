module

public import Bloch.GeometrySoundness
public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch

set_option maxHeartbeats 1000000

def InBox (F : ℂ → ℂ) (l h : Corner) : Prop :=
  qVal l.a ≤ (taylorCoeff (deriv F) 2).re ∧ (taylorCoeff (deriv F) 2).re ≤ qVal h.a ∧
  qVal l.u ≤ (taylorCoeff (deriv F) 3).re ∧ (taylorCoeff (deriv F) 3).re ≤ qVal h.u ∧
  qVal l.v ≤ (taylorCoeff (deriv F) 3).im ∧ (taylorCoeff (deriv F) 3).im ≤ qVal h.v ∧
  qVal l.x ≤ (taylorCoeff (deriv F) 4).re ∧ (taylorCoeff (deriv F) 4).re ≤ qVal h.x ∧
  qVal l.y ≤ (taylorCoeff (deriv F) 4).im ∧ (taylorCoeff (deriv F) 4).im ≤ qVal h.y

lemma split_inBox {F : ℂ → ℂ} {l h : Corner} (hmem : InBox F l h) (k : Nat) (t : Int) :
    InBox F l (h.set k t) ∨ InBox F (l.set k t) h := by
  obtain ⟨al, ah, ul, uh, vl, vh, xl, xh, yl, yh⟩ := hmem
  rcases k with _ | _ | _ | _ | k
  · rcases le_total (taylorCoeff (deriv F) 2).re (qVal t) with hs | hs
    · exact Or.inl ⟨al, hs, ul, uh, vl, vh, xl, xh, yl, yh⟩
    · exact Or.inr ⟨hs, ah, ul, uh, vl, vh, xl, xh, yl, yh⟩
  · rcases le_total (taylorCoeff (deriv F) 3).re (qVal t) with hs | hs
    · exact Or.inl ⟨al, ah, ul, hs, vl, vh, xl, xh, yl, yh⟩
    · exact Or.inr ⟨al, ah, hs, uh, vl, vh, xl, xh, yl, yh⟩
  · rcases le_total (taylorCoeff (deriv F) 3).im (qVal t) with hs | hs
    · exact Or.inl ⟨al, ah, ul, uh, vl, hs, xl, xh, yl, yh⟩
    · exact Or.inr ⟨al, ah, ul, uh, hs, vh, xl, xh, yl, yh⟩
  · rcases le_total (taylorCoeff (deriv F) 4).re (qVal t) with hs | hs
    · exact Or.inl ⟨al, ah, ul, uh, vl, vh, xl, hs, yl, yh⟩
    · exact Or.inr ⟨al, ah, ul, uh, vl, vh, hs, xh, yl, yh⟩
  · rcases le_total (taylorCoeff (deriv F) 4).im (qVal t) with hs | hs
    · exact Or.inl ⟨al, ah, ul, uh, vl, vh, xl, xh, yl, hs⟩
    · exact Or.inr ⟨al, ah, ul, uh, vl, vh, xl, xh, hs, yh⟩

lemma qDenPos : 0 < Q_NAT := by decide

lemma realMin (c l h : Int) {z : ℝ} (hl : qVal l ≤ z) (hh : z ≤ qVal h) :
    qVal (linMinQ c (ratQ l) (ratQ h)) ≤ qVal c * z :=
  linMinQ_spec c (ratQ l) (ratQ h) rfl qDenPos hl hh

lemma qPlus (a b : Int) : qVal (a+b) = qVal a + qVal b := by
  simp [qVal, add_div]

lemma qPositive {n : Int} (h : 0 < n) : 0 < qVal n :=
  div_pos (by exact_mod_cast h) Q_NAT_pos_r

lemma prune_impossible (hr : RowsOK) {F : ℂ → ℂ} (hF : InBlochClass F)
    (ha : (taylorCoeff (deriv F) 2).im = 0) (hb : ‖taylorCoeff (deriv F) 3‖ ≤ 331 / 100)
    {l h : Corner} (hmem : InBox F l h) {i : Nat} (hc : checkPrune i l h = true) : False := by
  simp only [checkPrune, Bool.and_eq_true, decide_eq_true_eq] at hc
  obtain ⟨⟨hi, hc, hs⟩, hpos⟩ := hc
  obtain ⟨al, ah, ul, uh, vl, vh, xl, xh, yl, yh⟩ := hmem
  obtain ⟨K, cd, sd, pts, ok⟩ := allMinsValid hr i hi
  obtain ⟨_, _, _, _, _, hmin⟩ := checkMinorant_sound bkTable_valid ok hF hb
  have hz : qVal 0 = 0 := by simp [qVal]
  simp only [ha, hc, hs, hz, neg_zero, Complex.mul_re, zero_mul, mul_zero, add_zero,
    sub_zero] at hmin
  have hp := qPositive hpos
  simp only [qPlus] at hp
  set m := minLookup i
  have h1 := realMin m.p2 _ _ al ah
  have h2 := realMin m.p3 _ _ ul uh
  have h3 := realMin m.q3 _ _ vl vh
  have h4 := realMin m.p4 _ _ xl xh
  have h5 := realMin m.q4 _ _ yl yh
  linarith only [hp,hmin,h1,h2,h3,h4,h5]

lemma b3_upper : (331 : ℝ) / 100 ≤ qVal b3 := by norm_num [qVal,b3,Q_NAT]

lemma radial_impossible {F : ℂ → ℂ} (hb : ‖taylorCoeff (deriv F) 3‖ ≤ 331 / 100)
    {l h : Corner} (hmem : InBox F l h)
    (hc : 0 ≤ l.u ∧ 0 ≤ l.v ∧ b3*b3 < l.u*l.u + l.v*l.v) : False := by
  obtain ⟨_, _, ul, _, vl, _⟩ := hmem
  obtain ⟨hu, hv, hlt⟩ := hc
  have u0 : 0 ≤ qVal l.u := div_nonneg (by exact_mod_cast hu) Q_NAT_pos_r.le
  have v0 : 0 ≤ qVal l.v := div_nonneg (by exact_mod_cast hv) Q_NAT_pos_r.le
  have hsq : qVal b3 ^ 2 < qVal l.u ^ 2 + qVal l.v ^ 2 := by
    unfold qVal
    rw [div_pow, div_pow, div_pow, ← add_div, div_lt_div_iff_of_pos_right (sq_pos_of_pos Q_NAT_pos_r)]
    simp only [sq]; exact_mod_cast hlt
  have he := pow_le_pow_left₀ (norm_nonneg _) (hb.trans b3_upper) 2
  rw [Complex.sq_norm, Complex.normSq_apply] at he
  linarith only [hsq, he, pow_le_pow_left₀ u0 ul 2, pow_le_pow_left₀ v0 vl 2]

theorem checkTree_sound (hr : RowsOK) {F : ℂ → ℂ} (hF : InBlochClass F)
    (ha : (taylorCoeff (deriv F) 2).im = 0) (hb : ‖taylorCoeff (deriv F) 3‖ ≤ 331 / 100)
    (ho : ∀ z ∈ Metric.sphere (0 : ℂ) (1 / Real.sqrt 3), (rhoOriginScaled : ℝ) / (cDen : ℝ) ≤ ‖F z‖)
    (t : Tree) (l h : Corner) (ok : checkTree t l h = true) (hm : InBox F l h) :
    HasSchlichtDisk F ((targetNum : ℝ) / (targetDen : ℝ)) := by
  induction t generalizing l h with
  | split k x s r ihs ihr =>
    rw [checkTree, Bool.and_eq_true] at ok
    rcases split_inBox hm k x with hl | hr
    · exact ihs _ _ ok.1 hl
    · exact ihr _ _ ok.2 hr
  | prune code =>
    cases code with
    | zero =>
      rw [checkTree, decide_eq_true_eq] at ok
      exact (radial_impossible hb hm ok).elim
    | succ i =>
      rw [checkTree] at ok
      exact (prune_impossible hr hF ha hb hm ok).elim
  | leaf cx cy ws =>
    rw [checkTree] at ok
    obtain ⟨al, ah, ul, uh, vl, vh, xl, xh, yl, yh⟩ := hm
    exact checkLeafBox_sound bkTable_valid tan_valid (allMinsValid hr) (allFourthValid hr)
      (a2L := ratQ l.a) (a2H := ratQ h.a) (u3L := ratQ l.u) (u3H := ratQ h.u)
      (v3L := ratQ l.v) (v3H := ratQ h.v) (u4L := ratQ l.x) (u4H := ratQ h.x)
      (v4L := ratQ l.y) (v4H := ratQ h.y)
      ⟨rfl, qDenPos⟩ ⟨rfl, qDenPos⟩ ⟨rfl, qDenPos⟩ ⟨rfl, qDenPos⟩ ⟨rfl, qDenPos⟩
      ok hF ha hb ho al ah ul uh vl vh xl xh yl yh

theorem cover_root_box (ok : Checked458) {F : ℂ → ℂ} (hF : InBlochClass F)
    (ha2im : (taylorCoeff (deriv F) 2).im = 0)
    (ha3le : ‖taylorCoeff (deriv F) 3‖ ≤ 331 / 100)
    (hOrig : ∀ z ∈ Metric.sphere (0 : ℂ) (1 / Real.sqrt 3), (rhoOriginScaled : ℝ) / (cDen : ℝ) ≤ ‖F z‖)
    (ha2L : -1 ≤ (taylorCoeff (deriv F) 2).re) (ha2H : (taylorCoeff (deriv F) 2).re ≤ 0)
    (hu3L : 0 ≤ (taylorCoeff (deriv F) 3).re) (hu3H : (taylorCoeff (deriv F) 3).re ≤ 331 / 100)
    (hv3L : 0 ≤ (taylorCoeff (deriv F) 3).im) (hv3H : (taylorCoeff (deriv F) 3).im ≤ 331 / 100) :
    HasSchlichtDisk F ((targetNum : ℝ) / (targetDen : ℝ)) := by
  have hx := abs_le.mp ((Complex.abs_re_le_norm _).trans (fourth_norm hF))
  have hy := abs_le.mp ((Complex.abs_im_le_norm _).trans (fourth_norm hF))
  obtain ⟨hr, t, ht⟩ := ok
  apply checkTree_sound hr hF ha2im ha3le hOrig t rootLo rootHi ht
  have hu := hu3H.trans b3_upper
  have hv := hv3H.trans b3_upper
  norm_num [InBox, rootLo, rootHi, qVal, Q_NAT, Q_INT, b4] at hu hv ⊢
  exact ⟨ha2L, ha2H, hu3L, hu, hv3L, hv, hx.1, hx.2, hy.1, hy.2⟩

end C57a.Bloch
