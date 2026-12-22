module

public import Bloch.Arithmetic

@[expose] public section
namespace C57a.Bloch

def evalMinorantOnBox (m : MinorantBound) (conj : Bool) (cx cy : Int)
    (ux uy : Int) (den : Nat) (a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H : BoxRat) : Int :=
  let dI : Int := Int.ofNat den
  let scaleS (num : Int) (dn : Int) : Int :=
    if num ≥ 0 then (num * S_INT) / dn else -(((-num) * S_INT + dn - 1) / dn)
  let c1 := scaleS ux dI
  let s1 := scaleS uy dI
  let d2 := dI * dI
  let c2 := scaleS (ux * ux - uy * uy) d2
  let s2 := scaleS (2 * ux * uy) d2
  let d3 := d2 * dI
  let c3 := scaleS (ux * (ux * ux - 3 * uy * uy)) d3
  let s3 := scaleS (uy * (3 * ux * ux - uy * uy)) d3
  let c4 := scaleS ((ux * ux - uy * uy) * (ux * ux - uy * uy) - (2 * ux * uy) * (2 * ux * uy)) (d2 * d2)
  let s4 := scaleS (2 * (ux * ux - uy * uy) * (2 * ux * uy)) (d2 * d2)
  let cd := m.cd
  let sd := if conj then -m.sd else m.sd
  let p2 := m.p2
  let q2 := if conj then -m.q2 else m.q2
  let p3 := m.p3
  let q3 := if conj then -m.q3 else m.q3
  let p4 := m.p4
  let q4 := if conj then -m.q4 else m.q4
  let Aa2_lo := divPow2Floor (p2 * c2 + q2 * s2) S_NAT
  let Au3_lo := divPow2Floor (p3 * c3 + q3 * s3) S_NAT
  let Av3_lo := divPow2Floor (-p3 * s3 + q3 * c3) S_NAT
  let Au4_lo := divPow2Floor (p4 * c4 + q4 * s4) S_NAT
  let Av4_lo := divPow2Floor (-p4 * s4 + q4 * c4) S_NAT
  let okSlack :=
    decide (p2.natAbs + q2.natAbs ≤ S_NAT) &&
    decide (p3.natAbs + q3.natAbs ≤ S_NAT) && decide (p4.natAbs + q4.natAbs ≤ S_NAT)
  if !okSlack then -Q_INT * 100
  else
    let ctd := divPow2Floor (c1 * cd - s1 * sd) S_NAT
    let std := divPow2Floor (s1 * cd + c1 * sd) S_NAT
    let cTermNum := cx * ctd + cy * std + 3 * (cx.natAbs + cy.natAbs)
    let cTermHi : Int :=
      if cTermNum ≥ 0 then (cTermNum + cDen - 1) / cDen else -((-cTermNum) / cDen)
    let tA2 := linMinQ Aa2_lo a2L a2H - 2
    let tU3 := linMinQ Au3_lo u3L u3H - 7
    let tV3 := linMinQ Av3_lo v3L v3H - 7
    let tU4 := linMinQ Au4_lo u4L u4H - 14
    let tV4 := linMinQ Av4_lo v4L v4H - 14
    m.e0 + tA2 + tU3 + tV3 + tU4 + tV4 - cTermHi

def checkSingleArc (tanFn : Nat → Nat) (minFn : Nat → MinorantBound) (nMins : Nat)
    (cx cy : Int) (a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H : BoxRat)
    (a2MaxQ a3MaxQ a4MaxQ cNormQ : Nat) (targetHiQ : Int) (j0 j1 mc : Nat) : Bool :=
  let ri := mc / 2
  let conj := (mc % 2) == 1
  if ri ≥ nMins then false
  else
    let m := minFn ri
    let (u0x, u0y, d0) := gridPoint tanFn j0
    let (u1x, u1y, d1) := gridPoint tanFn j1
    let dd : Int := Int.ofNat (d0 * d1)
    let dot : Int := u0x * u1x + u0y * u1y
    if dot ≤ 0 || dd ≤ dot then false
    else
      let t2Num : Nat := (dd - dot).toNat
      let t2Den : Nat := (dd + dot).toNat
      let k2Q : Nat :=
        cNormQ +
        divCeilNat (4 * a2MaxQ * m.p2n) Q_NAT +
        divCeilNat (9 * a3MaxQ * m.p3n) Q_NAT + divCeilNat (16 * a4MaxQ * m.p4n) Q_NAT
      let penQ : Int := Int.ofNat (divCeilNat (k2Q * t2Num) (2 * t2Den))
      let v0 := evalMinorantOnBox m conj cx cy u0x u0y d0 a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H
      let v1 := evalMinorantOnBox m conj cx cy u1x u1y d1 a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H
      let vmin := if v0 ≤ v1 then v0 else v1
      decide (vmin - penQ ≥ targetHiQ)

def checkArcs (tanFn : Nat → Nat) (minFn : Nat → MinorantBound) (nMins : Nat)
    (cx cy : Int) (a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H : BoxRat)
    (a2MaxQ a3MaxQ a4MaxQ cNormQ : Nat) (targetHiQ : Int) : Nat → List Nat → Bool
  | j, [] => decide (j = 1440)
  | j, w :: ws =>
    let k := w / 512
    decide (j ≤ k ∧ k < j + 360) &&
    checkSingleArc tanFn minFn nMins cx cy a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H
      a2MaxQ a3MaxQ a4MaxQ cNormQ targetHiQ j k (w % 512) &&
    checkArcs tanFn minFn nMins cx cy a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H
      a2MaxQ a3MaxQ a4MaxQ cNormQ targetHiQ k ws

def checkLeafBox (tanFn : Nat → Nat) (minFn : Nat → MinorantBound) (nMins : Nat)
    (cx cy : Int) (blocks : List Nat)
    (a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H : BoxRat) : Bool :=
  if cx * cx + cy * cy ≥ rhoOriginScaled * rhoOriginScaled then false
  else
    let a2MaxQ := boxMaxAbsQ a2L a2H
    let u3MaxQ := boxMaxAbsQ u3L u3H
    let v3MaxQ := boxMaxAbsQ v3L v3H
    let a3MaxQ := normCeil (Int.ofNat u3MaxQ) (Int.ofNat v3MaxQ)
    let u4MaxQ := boxMaxAbsQ u4L u4H
    let v4MaxQ := boxMaxAbsQ v4L v4H
    let a4MaxQ := normCeil (Int.ofNat u4MaxQ) (Int.ofNat v4MaxQ)
    let cNormQ := divCeilNat (normCeil cx cy * Q_NAT) cDen.toNat
    let targetHiQ : Int := Int.ofNat (divCeilNat (targetNum.toNat * Q_NAT) targetDen.toNat)
    checkArcs tanFn minFn nMins cx cy a2L a2H u3L u3H v3L v3H u4L u4H v4L v4H
      a2MaxQ a3MaxQ a4MaxQ cNormQ targetHiQ 0 blocks

end C57a.Bloch
