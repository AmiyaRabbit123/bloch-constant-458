module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box850_0 : Covered ⟨-68719476736, 56865366999, 99514392248, -463856467968, 231928233984⟩ ⟨-64424509440, 71081708748, 113730733998, -231928233984, 463856467968⟩ :=
  checkedPrune 34 (by decide +kernel)

theorem part850 : Covered ⟨-68719476736, 56865366999, 99514392248, -463856467968, 231928233984⟩ ⟨-64424509440, 71081708748, 113730733998, -231928233984, 463856467968⟩ := box850_0

end C57a.Bloch
