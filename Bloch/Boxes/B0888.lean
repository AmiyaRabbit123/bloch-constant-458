module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box888_0 : Covered ⟨-68719476736, 99514392248, 56865366999, -463856467968, 231928233984⟩ ⟨-64424509440, 113730733998, 71081708748, 0, 463856467968⟩ :=
  checkedPrune 31 (by decide +kernel)

theorem part888 : Covered ⟨-68719476736, 99514392248, 56865366999, -463856467968, 231928233984⟩ ⟨-64424509440, 113730733998, 71081708748, 0, 463856467968⟩ := box888_0

end C57a.Bloch
