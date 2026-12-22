module

public import Bloch.Tree

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

/-- A checked subtree exists. The witness is hidden behind the theorem so
    composition never needs to unfold earlier finite computations. -/
def Covered (l h : Corner) : Prop := ∃ t : Tree, checkTree t l h = true

theorem joinChecked {l h : Corner} (k : Nat) (x : Int)
    (hl : Covered l (h.set k x)) (hr : Covered (l.set k x) h) : Covered l h := by
  obtain ⟨s, a⟩ := hl
  obtain ⟨t, b⟩ := hr
  exact ⟨.split k x s t, by rw [checkTree, a, b]; rfl⟩

theorem checkedLeaf {l h : Corner} (x y : Int) (ws : List Nat)
    (ok : checkTree (.leaf x y ws) l h = true) : Covered l h :=
  ⟨.leaf x y ws, ok⟩

theorem checkedPrune {l h : Corner} (i : Nat)
    (ok : checkTree (.prune i) l h = true) : Covered l h :=
  ⟨.prune i, ok⟩

def Checked458 := RowsOK ∧ Covered rootLo rootHi

end C57a.Bloch
