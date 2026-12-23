module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch.Cache

set_option maxHeartbeats 1000000

-- Only the angular data are shared. Every box still supplies its own bounds.
structure EndData where
  a : Int
  u : Int
  v : Int
  x : Int
  y : Int
  c : Int
  s : Int
  deriving DecidableEq

def prepare (m : MinorantBound) (conj : Bool) (ux uy : Int) (den : Nat) : EndData :=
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
  let sd := if conj then -m.sd else m.sd
  let q2 := if conj then -m.q2 else m.q2
  let q3 := if conj then -m.q3 else m.q3
  let q4 := if conj then -m.q4 else m.q4
  ⟨divPow2Floor (m.p2 * c2 + q2 * s2) S_NAT,
   divPow2Floor (m.p3 * c3 + q3 * s3) S_NAT,
   divPow2Floor (-m.p3 * s3 + q3 * c3) S_NAT,
   divPow2Floor (m.p4 * c4 + q4 * s4) S_NAT,
   divPow2Floor (-m.p4 * s4 + q4 * c4) S_NAT,
   divPow2Floor (c1 * m.cd - s1 * sd) S_NAT,
   divPow2Floor (s1 * m.cd + c1 * sd) S_NAT⟩

def slack (m : MinorantBound) (b : Bool) : Bool :=
  decide (m.p2.natAbs + (if b then -m.q2 else m.q2).natAbs ≤ S_NAT) &&
  decide (m.p3.natAbs + (if b then -m.q3 else m.q3).natAbs ≤ S_NAT) &&
  decide (m.p4.natAbs + (if b then -m.q4 else m.q4).natAbs ≤ S_NAT)

def value (p : EndData) (e cx cy : Int) (l h : Corner) : Int :=
  let z := cx * p.c + cy * p.s + 3 * (cx.natAbs + cy.natAbs)
  let cost := if z ≥ 0 then (z + cDen - 1) / cDen else -((-z) / cDen)
  e + (linMinQ p.a (ratQ l.a) (ratQ h.a) - 2) +
    (linMinQ p.u (ratQ l.u) (ratQ h.u) - 7) + (linMinQ p.v (ratQ l.v) (ratQ h.v) - 7) +
    (linMinQ p.x (ratQ l.x) (ratQ h.x) - 14) + (linMinQ p.y (ratQ l.y) (ratQ h.y) - 14) - cost

theorem value_eq (m : MinorantBound) (b : Bool) (cx cy ux uy : Int) (d : Nat) (l h : Corner) :
    evalMinorantOnBox m b cx cy ux uy d (ratQ l.a) (ratQ h.a) (ratQ l.u) (ratQ h.u)
      (ratQ l.v) (ratQ h.v) (ratQ l.x) (ratQ h.x) (ratQ l.y) (ratQ h.y) =
    if !(slack m b) then -Q_INT * 100 else value (prepare m b ux uy d) m.e0 cx cy l h := rfl

structure Data where
  left : EndData
  right : EndData
  e : Int
  n2 : Nat
  n3 : Nat
  n4 : Nat
  num : Nat
  den : Nat
  deriving DecidableEq

def lookup (j w : Nat) : Option Data :=
  let k := w / 512
  let i := w % 512 / 2
  let b := w % 512 % 2 == 1
  if i ≥ nMins then none else
    let m := minLookup i
    let (x,y,d) := gridPoint tanLookup j
    let (u,v,f) := gridPoint tanLookup k
    let dd := Int.ofNat (d*f)
    let dot := x*u + y*v
    if dot ≤ 0 || dd ≤ dot then none else
      if !(slack m b) then none else
        some ⟨prepare m b x y d, prepare m b u v f, m.e0, m.p2n, m.p3n, m.p4n,
          (dd-dot).toNat, 2 * (dd+dot).toNat⟩

def test (d : Data) (cx cy : Int) (l h : Corner) (r s t c : Nat) (goal : Int) : Bool :=
  let k := c + divCeilNat (4*r*d.n2) Q_NAT + divCeilNat (9*s*d.n3) Q_NAT + divCeilNat (16*t*d.n4) Q_NAT
  let p := Int.ofNat (divCeilNat (k*d.num) d.den)
  let a := value d.left d.e cx cy l h
  let b := value d.right d.e cx cy l h
  decide ((if a ≤ b then a else b) - p ≥ goal)

theorem test_eq (j w : Nat) (d : Data) (ok : lookup j w = some d)
    (cx cy : Int) (l h : Corner) (r s t c : Nat) (goal : Int) :
    checkSingleArc tanLookup minLookup nMins cx cy
      (ratQ l.a) (ratQ h.a) (ratQ l.u) (ratQ h.u) (ratQ l.v) (ratQ h.v)
      (ratQ l.x) (ratQ h.x) (ratQ l.y) (ratQ h.y) r s t c goal j (w / 512) (w % 512) =
    test d cx cy l h r s t c goal := by
  unfold checkSingleArc
  unfold lookup at ok
  obtain ⟨x,y,f,hx⟩ : ∃ x y f, gridPoint tanLookup j = (x,y,f) := ⟨_,_,_,rfl⟩
  obtain ⟨u,v,g,hu⟩ : ∃ u v g, gridPoint tanLookup (w/512) = (u,v,g) := ⟨_,_,_,rfl⟩
  simp only [hx, hu, value_eq] at ok ⊢
  split at ok <;> try contradiction
  split at ok <;> try contradiction
  split at ok <;> try contradiction
  have := Option.some.inj ok
  subst d
  simp only [*, Bool.false_eq_true, ↓reduceIte, test]

structure Tile where
  j : Nat
  w : Nat
  data : Data
  span : j ≤ w / 512 ∧ w / 512 < j + 360
  ok : lookup j w = some data

def chain (cx cy : Int) (l h : Corner) (r s t c : Nat) (goal : Int) : Nat → List Tile → Bool
  | j, [] => decide (j = 1440)
  | j, a :: rest => decide (j = a.j) && test a.data cx cy l h r s t c goal &&
      chain cx cy l h r s t c goal (a.w / 512) rest

theorem chain_ok (cx cy : Int) (l h : Corner) (r s t c : Nat) (goal : Int) (j : Nat) (as : List Tile)
    (ok : chain cx cy l h r s t c goal j as = true) :
    checkArcs tanLookup minLookup nMins cx cy
      (ratQ l.a) (ratQ h.a) (ratQ l.u) (ratQ h.u) (ratQ l.v) (ratQ h.v)
      (ratQ l.x) (ratQ h.x) (ratQ l.y) (ratQ h.y) r s t c goal j (as.map Tile.w) = true := by
  induction as generalizing j with
  | nil => simpa only [chain, List.map_nil, checkArcs] using ok
  | cons a rest ih =>
    simp only [chain, Bool.and_eq_true, decide_eq_true_eq] at ok
    obtain ⟨⟨rfl, he⟩, ht⟩ := ok
    rw [List.map_cons, checkArcs, Bool.and_eq_true, Bool.and_eq_true,
      decide_eq_true_eq, test_eq _ _ _ a.ok]
    exact ⟨⟨a.span, he⟩, ih _ ht⟩

def verify (cx cy : Int) (l h : Corner) (as : List Tile) : Bool :=
  if cx * cx + cy * cy ≥ rhoOriginScaled * rhoOriginScaled then false else
  let bound (a b : Int) := boxMaxAbsQ (ratQ a) (ratQ b)
  let pair (a b u v : Int) := normCeil (Int.ofNat (bound a b)) (Int.ofNat (bound u v))
  chain cx cy l h (bound l.a h.a) (pair l.u h.u l.v h.v) (pair l.x h.x l.y h.y)
    (divCeilNat (normCeil cx cy * Q_NAT) cDen.toNat)
    (Int.ofNat (divCeilNat (targetNum.toNat * Q_NAT) targetDen.toNat)) 0 as

theorem leaf {l h : Corner} (cx cy : Int) (as : List Tile)
    (ok : verify cx cy l h as = true) : Covered l h := by
  apply checkedLeaf cx cy (as.map Tile.w)
  rw [checkTree]
  unfold checkLeafBox
  unfold verify at ok
  split at ok <;> simp only [*, ↓reduceIte] <;> try contradiction
  exact chain_ok cx cy l h _ _ _ _ _ 0 as ok

end C57a.Bloch.Cache
