module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box514_0 : Covered ⟨-68719476736, 42649025249, 0, -463856467968, 0⟩ ⟨-64424509440, 56865366999, 14216341749, -347892350976, 231928233984⟩ :=
  checkedPrune 49 (by decide +kernel)

theorem part514 : Covered ⟨-68719476736, 42649025249, 0, -463856467968, 0⟩ ⟨-64424509440, 56865366999, 14216341749, -347892350976, 231928233984⟩ := box514_0

end C57a.Bloch
