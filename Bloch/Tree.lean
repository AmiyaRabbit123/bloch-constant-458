module

public import Bloch.GeoArith
public import Bloch.Tables

@[expose] public section
namespace C57a.Bloch

structure Corner where
  a : Int
  u : Int
  v : Int
  x : Int
  y : Int

def Corner.set (b : Corner) (k : Nat) (t : Int) : Corner :=
  match k with
  | 0 => {b with a := t}
  | 1 => {b with u := t}
  | 2 => {b with v := t}
  | 3 => {b with x := t}
  | _ => {b with y := t}

def b3 : Int := 227461467997
def b4 : Int := 463856467968
def rootLo : Corner := ⟨-Q_INT, 0, 0, -b4, -b4⟩
def rootHi : Corner := ⟨0, b3, b3, b4, b4⟩
def ratQ (n : Int) : BoxRat := ⟨n,Q_NAT⟩

inductive Tree where
  | split (k : Nat) (t : Int) (left right : Tree)
  | prune (code : Nat)
  | leaf (cx cy : Int) (arcs : List Nat)

def checkPrune (i : Nat) (l h : Corner) : Bool :=
  let m := minLookup i
  decide (i < nMins ∧ m.cd = 0 ∧ m.sd = 0) &&
    decide (0 < m.e0 + linMinQ m.p2 (ratQ l.a) (ratQ h.a) +
      linMinQ m.p3 (ratQ l.u) (ratQ h.u) + linMinQ m.q3 (ratQ l.v) (ratQ h.v) +
      linMinQ m.p4 (ratQ l.x) (ratQ h.x) + linMinQ m.q4 (ratQ l.y) (ratQ h.y))

def checkTree : Tree → Corner → Corner → Bool
  | .split k t s r, l, h => checkTree s l (h.set k t) && checkTree r (l.set k t) h
  | .prune 0, l, _ => decide (0 ≤ l.u ∧ 0 ≤ l.v ∧ b3*b3 < l.u*l.u + l.v*l.v)
  | .prune (i+1), l, h => checkPrune (176+i) l h
  | .leaf cx cy ws, l, h => checkLeafBox tanLookup minLookup nMins cx cy ws
      (ratQ l.a) (ratQ h.a) (ratQ l.u) (ratQ h.u) (ratQ l.v) (ratQ h.v)
      (ratQ l.x) (ratQ h.x) (ratQ l.y) (ratQ h.y)


end C57a.Bloch
