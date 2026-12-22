module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box852_0 : Covered ⟨-68719476736, 56865366999, 99514392248, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 113730733998, 463856467968, 463856467968⟩ :=
  checkedPrune 54 (by decide +kernel)

theorem part852 : Covered ⟨-68719476736, 56865366999, 99514392248, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 113730733998, 463856467968, 463856467968⟩ := box852_0

end C57a.Bloch
