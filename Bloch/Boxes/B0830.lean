module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box830_0 : Covered ⟨-68719476736, 56865366999, 85298050498, -463856467968, 231928233984⟩ ⟨-64424509440, 71081708748, 99514392248, 0, 463856467968⟩ :=
  checkedPrune 71 (by decide +kernel)

theorem part830 : Covered ⟨-68719476736, 56865366999, 85298050498, -463856467968, 231928233984⟩ ⟨-64424509440, 71081708748, 99514392248, 0, 463856467968⟩ := box830_0

end C57a.Bloch
