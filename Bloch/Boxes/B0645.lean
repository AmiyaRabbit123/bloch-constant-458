module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box645_0 : Covered ⟨-68719476736, 56865366999, 0, -463856467968, 0⟩ ⟨-64424509440, 71081708748, 14216341749, -347892350976, 231928233984⟩ :=
  checkedPrune 41 (by decide +kernel)

theorem part645 : Covered ⟨-68719476736, 56865366999, 0, -463856467968, 0⟩ ⟨-64424509440, 71081708748, 14216341749, -347892350976, 231928233984⟩ := box645_0

end C57a.Bloch
